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

    var last_num: i64 = 1;

    var distance: i64 = 0;

    while (reader.takeByte() catch null) |byte| {
        const num: i64 = switch (byte) {
            'r' => 1,
            'o' => 2,
            'y' => 3,
            'g' => 4,
            'b' => 5,
            'v' => 6,
            else => break,
        };

        if (num == last_num) distance += 6;

        distance += num - last_num + if (last_num > num) @as(i64, 6) else @as(i64, 0);

        last_num = num;
    }

    std.debug.print("{}\n", .{distance});
}
