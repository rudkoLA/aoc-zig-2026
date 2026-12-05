const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const io: std.Io = init.io;

    const cwd = std.Io.Dir.cwd();

    const file = try cwd.openFile(io, "./day4/input.txt", .{});
    defer file.close(io);

    var read_buf: [1 << 12]u8 = undefined;

    var file_reader = file.reader(io, &read_buf);
    const reader = &file_reader.interface;

    var barcode: [2 << 15]u8 = @splat('?');

    var barcode_length: usize = 0;

    while (try reader.takeDelimiter('\n')) |line| {
        @memcpy(barcode[barcode_length .. barcode_length + line.len], line);

        barcode_length += line.len;
    }

    const pattern_length = size_loop: for (1..barcode.len + 1) |window_size| {
        var pattern: [2 << 10]u8 = @splat('?');

        for (0..barcode.len / window_size) |window_index| {
            const window = barcode[window_index * window_size .. (window_index + 1) * window_size];

            for (0..window_size) |i| {
                if (window[i] == '?') continue;

                if (pattern[i] == '?') {
                    pattern[i] = window[i];
                    continue;
                }

                if (pattern[i] != window[i]) continue :size_loop;
            }
        }

        break window_size;
    } else unreachable;

    std.debug.print("{}\n", .{pattern_length});
}
