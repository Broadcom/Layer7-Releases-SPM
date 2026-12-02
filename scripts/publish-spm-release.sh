#!/usr/bin/env bash
set -euo pipefail

fail() {
    printf 'Error: %s\n' "$*" >&2
    exit 1
}

print_command() {
    printf '  '
    printf '%q ' "$@"
    printf '\n'
}

if [[ $# -lt 2 || $# -gt 3 || ( $# -eq 3 && $3 != --dry-run ) ]]; then
    fail "Usage: $0 <version> <assets-dir> [--dry-run]"
fi

version=$1
assets_dir=$2
mode=${3:-}
repository=Broadcom/Layer7-Releases-SPM
version_pattern='^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)$'
[[ $version =~ $version_pattern ]] || fail "Expected a release version such as 2.7.0"
[[ -d $assets_dir ]] || fail "Assets directory does not exist: $assets_dir"
assets_dir=$(cd -- "$assets_dir" && pwd -P)
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."

modules=(MASFoundation MASStorage MASProximity MASUI)
assets=()
for module in "${modules[@]}"; do
    asset="$assets_dir/$module.xcframework.zip"
    [[ -f $asset ]] || fail "Missing release asset: $asset"
    assets+=("$asset")
done

check_git_index() {
    local tracked_artifacts
    tracked_artifacts=$(git ls-files -- \
        ':(icase,glob)**/*.zip' \
        ':(icase,glob)**/*.xcframework' ':(icase,glob)**/*.xcframework/**' \
        ':(icase,glob)**/*.xcarchive' ':(icase,glob)**/*.xcarchive/**')
    [[ -z $tracked_artifacts ]] || fail "Binary artifacts are tracked or staged: $tracked_artifacts"
}
check_git_index

if [[ $mode != --dry-run ]]; then
    [[ $(git symbolic-ref --quiet --short HEAD) == main ]] || fail "Publish from main"
    git diff --cached --quiet || fail "Commit or unstage existing staged changes before publishing"
    git diff --quiet -- . ':(exclude)Package.swift' || fail "Commit tracked changes before publishing"
    origin=$(git remote get-url --push --all origin)
    case "$origin" in
        "https://github.com/$repository"|"https://github.com/$repository.git"|"git@github.com:$repository.git") ;;
        *) fail "origin must point to $repository" ;;
    esac
fi

temp_dir=$(mktemp -d "${TMPDIR:-/tmp}/layer7-spm-release.XXXXXXXX")
trap 'rm -rf -- "$temp_dir"' EXIT
sed_args=(-e "s|__VERSION__|$version|g")
for index in "${!modules[@]}"; do
    module=${modules[$index]}
    asset=${assets[$index]}
    bundle="$temp_dir/extracted/$module.xcframework"
    ditto -x -k "$asset" "$temp_dir/extracted"
    [[ -d $bundle ]] || fail "Expected $module.xcframework at the root of $asset"
    codesign --verify --deep --strict "$bundle"
    rm -rf -- "$temp_dir/extracted"
    checksum=$(swift package compute-checksum "$asset")
    [[ $checksum =~ ^[0-9a-f]{64}$ ]] || fail "Invalid SHA-256 for $asset"
    printf '%s  %s\n' "$checksum" "$module.xcframework.zip"
    sed_args+=(-e "s|__${module}_CHECKSUM__|$checksum|g")
done

rendered="$temp_dir/Package.swift"
sed "${sed_args[@]}" Package.swift.template > "$rendered"
if grep -Eq '__[[:alnum:]_]+__' "$rendered"; then
    fail "Unexpanded placeholder in the rendered manifest"
fi
swift package --package-path "$temp_dir" dump-package > /dev/null
printf 'Validated the manifest for %s.\n' "$version"

tag_ref="refs/tags/$version"
add_command=(git add -- Package.swift)
commit_command=(git commit -m "Release $version" -- Package.swift)
tag_command=(git tag "$version")
push_command=(git push --atomic origin refs/heads/main "$tag_ref")
release_command=(gh release create "$version" --repo "$repository" --verify-tag
    --title "$version" --generate-notes "${assets[@]}")

if [[ $mode != --dry-run ]] && git show-ref --verify --quiet "$tag_ref"; then
    [[ $(git rev-parse "$tag_ref^{commit}") == "$(git rev-parse HEAD)" ]] &&
        git show HEAD:Package.swift | cmp -s - "$rendered" ||
        fail "Tag $version already points to a different release commit"
fi

if ! cmp -s "$rendered" Package.swift; then
    cp "$rendered" Package.swift
fi
check_git_index

if [[ $mode == --dry-run ]]; then
    printf 'Dry run wrote Package.swift. Publication commands (commit and tag run only when needed)\n'
    print_command "${add_command[@]}"
    print_command "${commit_command[@]}"
    print_command "${tag_command[@]}"
    print_command "${push_command[@]}"
    print_command "${release_command[@]}"
    exit 0
fi

if ! git show HEAD:Package.swift 2>/dev/null | cmp -s - Package.swift; then
    "${add_command[@]}"
    check_git_index
    "${commit_command[@]}"
fi
if ! git show-ref --verify --quiet "$tag_ref"; then
    "${tag_command[@]}"
fi
"${push_command[@]}"
"${release_command[@]}"
