const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const io: std.Io = init.io;
    // const gpa = init.gpa;

    const cwd = std.Io.Dir.cwd();

    const file = try cwd.openFile(io, "./day2/input.txt", .{});
    defer file.close(io);

    var read_buf: [1 << 12]u8 = undefined;

    var file_reader = file.reader(io, &read_buf);
    const reader = &file_reader.interface;

    var waypoints: [6]u16 = @splat(0);

    while (reader.takeByte() catch null) |byte| {
        switch (byte) {
            'r' => waypoints[0] += 1,
            'o' => waypoints[1] += 1,
            'y' => waypoints[2] += 1,
            'g' => waypoints[3] += 1,
            'b' => waypoints[4] += 1,
            'v' => waypoints[5] += 1,
            else => break,
        }

        // if (byte == 'r') {
        //     found_r = true;
        //     distance += 6;
        // }

        // if (num == last_num) distance += 6;

        // distance += num - last_num + if (last_num > num) @as(i64, 6) else @as(i64, 0);

        // last_num = num;
    }

    var distance: i64 = 0;

    distance += waypoints[0] * 6;

    var empty: u16 = 0;

    for (waypoints[1..6]) |waypoint| {
        if (waypoint != 0) {
            distance += waypoint * 6 - 1 - empty;
            empty = 0;
        } else {
            empty += 1;
        }
    }

    std.debug.print("{}\n", .{distance});
}
