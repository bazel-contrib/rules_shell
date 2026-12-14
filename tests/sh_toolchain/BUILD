load("//shell/toolchains:sh_toolchain.bzl", "sh_toolchain")
load(":sh_toolchain_tests.bzl", "sh_toolchain_test_suite")

sh_toolchain_test_suite(name = "sh_toolchain_tests")

platform(
    name = "windows",
    constraint_values = ["@platforms//os:windows"],
)

filegroup(
    name = "bash",
    srcs = ["bash.exe"],
    data = ["msys-2.0.dll"],
)

sh_toolchain(
    name = "label_sh",
    launcher = "launcher.exe",
    shell = ":bash",
)

toolchain(
    name = "label_sh_toolchain",
    target_compatible_with = ["@platforms//os:windows"],
    toolchain = ":label_sh",
    toolchain_type = "//shell:toolchain_type",
)
