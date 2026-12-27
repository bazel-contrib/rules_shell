"""Analysis tests for `sh_toolchain`."""

load("@rules_testing//lib:analysis_test.bzl", "analysis_test", "test_suite")
load("@rules_testing//lib:util.bzl", "util")
load("//shell:sh_binary.bzl", "sh_binary")

_WINDOWS_WITH_LABEL_SHELL = {
    "//command_line_option:extra_toolchains": [Label(":label_sh_toolchain")],
    "//command_line_option:platforms": [Label(":windows")],
}

def _test_windows_launcher_runs_shell_from_runfiles(name):
    util.helper_target(
        sh_binary,
        name = name + "_subject",
        srcs = ["bin.sh"],
    )
    analysis_test(
        name = name,
        impl = _test_windows_launcher_runs_shell_from_runfiles_impl,
        target = name + "_subject",
        config_settings = _WINDOWS_WITH_LABEL_SHELL,
    )

def _test_windows_launcher_runs_shell_from_runfiles_impl(env, target):
    subject = env.expect.that_target(target)
    subject.action_generating("{package}/{name}.exe").argv().contains(
        "bash_bin_path=_main/tests/sh_toolchain/bash.exe",
    )
    subject.runfiles().contains_at_least([
        "_main/tests/sh_toolchain/bash.exe",
        "_main/tests/sh_toolchain/msys-2.0.dll",
    ])

def sh_toolchain_test_suite(name):
    test_suite(
        name = name,
        tests = [
            _test_windows_launcher_runs_shell_from_runfiles,
        ],
    )
