#!/usr/bin/env bash

# Builds a Hack source tree from the generated Hack files (one .hack file per Java file) and checks it in WSL
# Ubuntu-20.04 (HHVM 4.172 has packages only for Ubuntu focal) with hack_wsl_check.sh: hh_client type checks the whole
# tree in strict mode (an undefined class, function, method, property or static, a wrong argument count, a type error,
# a wrong override or an undefined variable in a file of the project or of the runtime fails it), then hhvm runs
# jcheck/jcheck.hack of the runtime, which loads every project file through the runtime autoloader and runs its Java
# static initializers.
# Same arguments as the PHP build (the Hack poms are copies of the PHP poms):
#   build-cygwin.sh sourceDir libDir dependencyLibDir hhvm failOnError dependencyDir... runtimeDir
# The dependency directories are the source directories of the dependency closure (farthest first), the unpacked
# META-INF/hack/lib of the dependency jars, and the runtime J2SEForHackLibraryHackM last (later copies win). hhvm is the
# hhvm path inside WSL (hack.executable; hack_wsl_check.sh runs hhvm and hh_client from the PATH of WSL). The tree is
# made in a short folder under TMPDIR and sent to WSL as one tar (reading many files from /mnt/g in WSL is slow).

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

if [ "$#" -eq 9 ] && [ "${6:-}" = "/usr/bin/hhvm" ]; then
    # The arguments of a pom PlannedLanguagePomBuildUpdater wrote (a jar project the PHP poms built as plain Java, such
    # as a resource project): source output objects dependencies runtime compiler flags artifactId failOnError. The
    # dependency closure is the unpacked META-INF/hack/lib of the dependency jars.
    source_dir="$(cygpath -u "$1")"
    lib_dir="$(cygpath -u "$2")/lib"
    dependency_lib_dir="$(cygpath -u "$3")/deplib"
    hhvm="$6"
    fail_on_error="$9"
    set -- "$4/lib" "$5"
else
    source_dir="$(cygpath -u "$1")"
    lib_dir="$(cygpath -u "$2")"
    dependency_lib_dir="$(cygpath -u "$3")"
    hhvm="$4"
    fail_on_error="$5"
    shift 5
fi

wsl_check="/mnt/g/mnt/bc/mydev/work/allbinary_src/JavaAsXmlToLanguageLibraryM/planned_language_build/hack/hack_wsl_check.sh"
wsl="/cygdrive/c/Windows/System32/wsl.exe"
[ -x "$wsl" ] || wsl="/c/Windows/System32/wsl.exe"
distribution="${HACK_WSL_DISTRIBUTION:-Ubuntu-20.04}"

rm -rf "$lib_dir" "$dependency_lib_dir"
mkdir -p "$lib_dir" "$dependency_lib_dir"

copy_sources() {
    local input_dir="$1"
    local output_dir="$2"
    # Stream the tree once. Forking mkdir and cp for each file takes minutes on Windows.
    (cd "$input_dir" && find . -type f -name '*.hack' -print0 | tar --null -T - -cf -) | tar -xf - -C "$output_dir"
}

runtime_dir=
for dependency_dir in "$@"; do
    dependency_dir="$(cygpath -u "$dependency_dir")"
    if [ -d "$dependency_dir" ]; then
        copy_sources "$dependency_dir" "$dependency_lib_dir"
        [ -f "$dependency_dir/jcheck/jcheck.hack" ] && runtime_dir="$dependency_dir"
    else
        echo "Warning: Hack dependency source directory does not exist: $dependency_dir" >&2
    fi
done

if [ -d "$source_dir" ]; then
    copy_sources "$source_dir" "$lib_dir"
fi

project_count="$(find "$lib_dir" -type f -name '*.hack' | wc -l)"
if [ "$project_count" -eq 0 ]; then
    echo "Hack files checked: 0 (no converted code)"
    exit 0
fi
if [ -z "$runtime_dir" ]; then
    echo "Hack build failure: the runtime (jcheck/jcheck.hack) was not given (hack.runtime.directory)" >&2
    exit 1
fi

check_parent="${TMPDIR:-/tmp}"
check_dir="$(mktemp -d "$check_parent/hk.XXXXXXXX")" || exit 1
cleanup_check_dir() {
    if [[ -n "$check_dir" && "$check_dir" == "$check_parent"/hk.* ]]; then
        rm -rf -- "$check_dir"
    fi
}
trap cleanup_check_dir EXIT
mkdir -p "$check_dir/tree/lib"
copy_sources "$dependency_lib_dir" "$check_dir/tree/lib"
copy_sources "$lib_dir" "$check_dir/tree/lib"
(cd "$lib_dir" && find . -type f -name '*.hack' | sed 's|^\./||' | sort) > "$check_dir/tree/project.txt"
(cd "$runtime_dir" && find . -type f -name '*.hack' | sed 's|^\./||' | sort) > "$check_dir/tree/runtime.txt"
(cd "$check_dir/tree" && tar -cf "$check_dir/tree.tar" lib project.txt runtime.txt) || exit 1

# The artifact folder: the module folder of src/main/java
artifact="$(basename "$(dirname "$(dirname "$(dirname "$source_dir")")")")"
tar_wsl="/mnt/$(cygpath -m "$check_dir/tree.tar" | sed 's|^\([A-Za-z]\):|\L\1|')"
timeout 900 "$wsl" -d "$distribution" -- bash "$wsl_check" "$tar_wsl" "$artifact" < /dev/null
status=$?
# The whole check output (all type errors) next to the dependency folder (target/)
cp "$check_dir/hack_check.log" "$(dirname "$dependency_lib_dir")/hack_check.log" 2>/dev/null

echo "Hack files checked: $project_count"
if [ "$status" -ne 0 ]; then
    echo "Hack build failures: hack_wsl_check.sh exit $status" >&2
    if [ "$fail_on_error" = "true" ]; then
        exit 1
    fi
fi
exit 0
