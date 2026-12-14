# Copyright 2018 The Bazel Authors. All rights reserved.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#    http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
"""Define a toolchain rule for the shell."""

visibility("public")

def _sh_toolchain_impl(ctx):
    """sh_toolchain rule implementation."""
    shell = ctx.file.shell
    shell_runfiles = None
    if shell:
        shell_runfiles = ctx.runfiles([shell]).merge(ctx.attr.shell[DefaultInfo].default_runfiles)
    return [
        platform_common.ToolchainInfo(
            path = ctx.attr.path,
            launcher = ctx.executable.launcher,
            shell = shell,
            shell_runfiles = shell_runfiles,
        ),
    ]

sh_toolchain = rule(
    doc = "A runtime toolchain for shell targets.",
    attrs = {
        "launcher": attr.label(
            doc = "The generic launcher binary to use to run sh_binary/sh_test targets (only used when targeting Windows).",
            cfg = "target",
            allow_single_file = True,
            executable = True,
        ),
        "launcher_maker": attr.label(
            doc = "No-op.",
            cfg = "exec",
            allow_single_file = True,
            executable = True,
        ),
        "path": attr.string(
            doc = """Absolute path to the shell interpreter. Used in the shebang of the
`use_bash_launcher` launcher, and by the Windows launcher unless 'shell' is set.""",
        ),
        "shell": attr.label(
            doc = """The shell interpreter as a file target. When set, its runfiles are added to
sh_binary and sh_test targets built for Windows, and their launcher runs it from runfiles
instead of from 'path'.""",
            cfg = "target",
            allow_single_file = True,
        ),
    },
    implementation = _sh_toolchain_impl,
)
