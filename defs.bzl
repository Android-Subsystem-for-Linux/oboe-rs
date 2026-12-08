"""Bazel macro building the `oboe` Rust crate against native `//sys:liboboe.so`."""

load("@rules_rust//rust:defs.bzl", "rust_library")

def oboe_rust_library(name, num_traits, num_derive, visibility = None, **kwargs):
    rust_library(
        name = name,
        srcs = [Label("//:srcs")],
        compile_data = [Label("//:README.md")],
        crate_name = "oboe",
        crate_root = Label("//:src/lib.rs"),
        edition = "2021",
        proc_macro_deps = [num_derive],
        rustc_flags = ["--cap-lints=allow"],
        target_compatible_with = ["@platforms//os:android"],
        visibility = visibility,
        deps = [
            Label("//sys:oboe_sys"),
            num_traits,
        ],
        **kwargs
    )
