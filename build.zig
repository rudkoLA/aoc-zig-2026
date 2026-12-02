const std = @import("std");

pub fn build(b: *std.Build) void {
    // $ls root_id 3
    // ^ needed for zigscient (day2 part2)
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const check = b.step("check", "Check all days");

    const days: usize = 2;

    for (1..days + 1) |day| {
        for (1..3) |part| {
            const run_str = b.fmt("day{}.{}", .{ day, part });

            const exe = b.addExecutable(.{
                .name = run_str,
                .root_module = b.createModule(.{
                    .root_source_file = b.path(b.fmt("day{}/part{}.zig", .{ day, part })),

                    .target = target,
                    .optimize = optimize,
                }),
            });

            check.dependOn(&exe.step);

            b.installArtifact(exe);

            const run_step = b.step(run_str, b.fmt("Run day{} part {}", .{ day, part }));

            const run_cmd = b.addRunArtifact(exe);

            run_step.dependOn(&run_cmd.step);

            run_cmd.step.dependOn(b.getInstallStep());
        }
    }
}
