"""Hermetic Bazel source patching for the read-only upstream `sys/oboe` submodule."""

def _patched_source_impl(ctx):
    out = ctx.actions.declare_file(ctx.attr.out)
    ctx.actions.expand_template(
        template = ctx.file.src,
        output = out,
        substitutions = ctx.attr.substitutions,
    )
    return [DefaultInfo(files = depset([out]))]

patched_source = rule(
    implementation = _patched_source_impl,
    attrs = {
        "src": attr.label(allow_single_file = True, mandatory = True),
        "out": attr.string(mandatory = True),
        "substitutions": attr.string_dict(default = {}),
    },
)
