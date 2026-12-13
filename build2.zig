const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const exe_module = b.addModule("bar", .{
        .root_source_file = b.path("src/main.zig"),
        .target = target,
        .optimize = optimize,
    });

    const exe = b.addExecutable(.{
        .name = "bar",
        .root_module = exe_module,
        .use_llvm = false,
        .use_lld = false,
    });
    exe.incremental = true;
    b.installArtifact(exe);

    const exe_check = b.addExecutable(.{
        .name = "bar",
        .root_module = exe_module,
    });
    exe_check.incremental = true;
    const check = b.step("check", "Check for program compilation");
    check.dependOn(&exe_check.step);
}
