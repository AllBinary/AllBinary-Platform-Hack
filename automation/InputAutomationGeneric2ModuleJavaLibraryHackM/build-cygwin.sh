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
# Hack integration s1 (2026-12-15, the Mojo s1 / Kit / ATS run check standard):
# - a random key per build goes to jcheck.hack (via hack_wsl_check.sh), which prints "Hack static initializers key: <key>"
#   right before its final count line; the WSL half copies the run output (run.out) back next to the tree tar, and the last
#   two non-empty run lines (CR stripped) must be exactly that key line and "Hack static initializers run: N (K left an
#   exception)" with K = the "Hack static initializer X left exception E" lines printed (a fake count line printed by
#   converted code, output after the count line, exit in an initializer, a crash, an HHVM fatal, a timeout or a nonzero
#   exit fails); no retries; no sed/awk.
# - WSL runs on the remote Windows PC fudd1 (this computer's WSL is off limits): HACK_WSL_HOST (default fudd1) selects the
#   transport of the same WSL call: hack_wsl_remote.sh (HACK_WSL_REMOTE overrides) copies the WSL half and the tree tar to
#   fudd1 C:/allbinary_remote/hack/<artifactId> with scp, runs the call there through ssh + wsl.exe and copies hack_check.log and
#   run.out back, with the remote exit status (a lost connection or an unreachable host fails); HACK_WSL_HOST=local runs
#   this computer's wsl.exe as before. HACK_WSL_TIMEOUT (default 1500 s) bounds the whole call end to end.

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"
export LC_ALL=C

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

# HACK_WSL_CHECK: another WSL half (a WSL path; the probes of a new check use it), else the live one
wsl_check="${HACK_WSL_CHECK:-/mnt/g/mnt/bc/mydev/work/allbinary_src/JavaAsXmlToLanguageLibraryM/planned_language_build/hack/hack_wsl_check.sh}"
wsl="/cygdrive/c/Windows/System32/wsl.exe"
[ -x "$wsl" ] || wsl="/c/Windows/System32/wsl.exe"
distribution="${HACK_WSL_DISTRIBUTION:-Ubuntu-20.04}"
wsl_host="${HACK_WSL_HOST:-fudd1}"
wsl_remote="$(cygpath -u "${HACK_WSL_REMOTE:-G:/mnt/bc/mydev/work/allbinary_src/JavaAsXmlToLanguageLibraryM/planned_language_build/hack/hack_wsl_remote.sh}")"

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
(cd "$lib_dir" && find . -type f -name '*.hack' -printf '%P\n' | sort) > "$check_dir/tree/project.txt"
(cd "$runtime_dir" && find . -type f -name '*.hack' -printf '%P\n' | sort) > "$check_dir/tree/runtime.txt"
(cd "$check_dir/tree" && tar -cf "$check_dir/tree.tar" lib project.txt runtime.txt) || exit 1

# The artifact folder: the module folder of src/main/java
artifact="$(basename "$(dirname "$(dirname "$(dirname "$source_dir")")")")"
windows_tar="$(cygpath -m "$check_dir/tree.tar")"
tar_wsl="/mnt/$(printf '%s' "${windows_tar:0:1}" | tr 'A-Z' 'a-z')${windows_tar:2}"
# The random key of this build (jcheck.hack prints it right before its count line)
key="$(od -An -N12 -tx1 /dev/urandom | tr -d ' \n')"
if ! [[ "$key" =~ ^[0-9a-f]{24}$ ]]; then
    echo "Hack build failure: no random key" >&2
    exit 1
fi
# HACK_RUN_TIMEOUT / HACK_TYPECHECK_TIMEOUT (seconds, defaults 300 / 900 in the WSL half) reach WSL through WSLENV when set
if [ -n "${HACK_RUN_TIMEOUT:-}" ]; then
    export WSLENV="HACK_RUN_TIMEOUT/u${WSLENV:+:$WSLENV}"
fi
if [ -n "${HACK_TYPECHECK_TIMEOUT:-}" ]; then
    export WSLENV="HACK_TYPECHECK_TIMEOUT/u${WSLENV:+:$WSLENV}"
fi
: > "$check_dir/run.out"
if [ "$wsl_host" = "local" ]; then
    timeout -k 30 "${HACK_WSL_TIMEOUT:-1500}" "$wsl" -d "$distribution" -- bash "$wsl_check" "$tar_wsl" "$artifact" "$key" < /dev/null > "$check_dir/wsl.out" 2>&1
    status=$?
else
    timeout -k 30 "${HACK_WSL_TIMEOUT:-1500}" bash "$wsl_remote" "$distribution" "$wsl_check" "$tar_wsl" "$artifact" "$key" < /dev/null > "$check_dir/wsl.out" 2>&1
    status=$?
fi
tr -d '\000' < "$check_dir/wsl.out" | tr -d '\r' | grep -v -i -E 'hyper-v|mirrored|dns tunn|^wsl:|Falling back to NAT'
# The whole check output (all type errors) and the run output next to the dependency folder (target/)
cp "$check_dir/hack_check.log" "$(dirname "$dependency_lib_dir")/hack_check.log" 2>/dev/null
cp "$check_dir/run.out" "$(dirname "$dependency_lib_dir")/hack_run.out" 2>/dev/null

echo "Hack files checked: $project_count"
errors=0
if [ "$status" != "0" ]; then
    echo "Hack build failures: hack_wsl_check.sh exit $status" >&2
    errors=$((errors + 1))
else
    # The last two non-empty run lines (CR stripped) must be exactly this build's key line and
    # "Hack static initializers run: N (K left an exception)" with K = the exception reports printed
    tr -d '\r' < "$check_dir/run.out" | tr -d '\000' | grep -v -E '^[[:space:]]*$' > "$check_dir/run.lines"
    reports="$(grep -c -E '^Hack static initializer .* left exception ' "$check_dir/run.lines")"
    lines="$(wc -l < "$check_dir/run.lines")"
    last_line="$(tail -1 "$check_dir/run.lines")"
    before_last="$(tail -2 "$check_dir/run.lines" | head -1)"
    if [ "$lines" -lt 2 ]; then
        echo "Hack the run printed fewer than two lines"
        errors=$((errors + 1))
    elif ! [[ "$last_line" =~ ^Hack\ static\ initializers\ run:\ ([0-9]+)\ \(([0-9]+)\ left\ an\ exception\)$ ]]; then
        echo "Hack the last run line is not the count line: \"$last_line\""
        errors=$((errors + 1))
    elif [ "${BASH_REMATCH[2]}" != "$reports" ]; then
        echo "Hack the count line says ${BASH_REMATCH[2]} left an exception, $reports reports were printed: \"$last_line\""
        errors=$((errors + 1))
    elif [ "$before_last" != "Hack static initializers key: $key" ]; then
        echo "Hack the line before the count line is not this build's key line: \"$before_last\""
        errors=$((errors + 1))
    else
        echo "Hack run checked: ${BASH_REMATCH[1]} static initializers, $reports left an exception, key line ok"
    fi
fi
if [ "$errors" != "0" ]; then
    echo "Hack build failed: $artifact" >&2
    if [ "$fail_on_error" = "true" ]; then
        exit 1
    fi
fi
exit 0
