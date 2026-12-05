const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const io: std.Io = init.io;

    const cwd = std.Io.Dir.cwd();

    const file = try cwd.openFile(io, "./day4/input.txt", .{});
    defer file.close(io);

    var read_buf: [1 << 12]u8 = undefined;

    var file_reader = file.reader(io, &read_buf);
    const reader = &file_reader.interface;

    var sum: u64 = 0;

    while (try reader.takeDelimiter('\n')) |line| {
        var padded_line: [16]u8 = @splat('?');

        @memcpy(padded_line[0..line.len], line);

        size_loop: for (1..line.len + 1) |window_size| {
            var pattern: [16]u8 = @splat('?');

            for (0..padded_line.len / window_size) |window_index| {
                const window = padded_line[window_index * window_size .. (window_index + 1) * window_size];

                for (0..window_size) |i| {
                    if (window[i] == '?') continue;

                    if (pattern[i] == '?') {
                        pattern[i] = window[i];
                        continue;
                    }

                    if (pattern[i] != window[i]) continue :size_loop;
                }
            }

            sum += window_size;
            break;
        }
    }

    std.debug.print("{}\n", .{sum});
}
