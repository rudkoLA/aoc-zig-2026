const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const io: std.Io = init.io;

    const cwd = std.Io.Dir.cwd();

    const file = try cwd.openFile(io, "./day3/input.txt", .{});
    defer file.close(io);

    var read_buf: [1 << 12]u8 = undefined;

    var file_reader = file.reader(io, &read_buf);
    const reader = &file_reader.interface;

    const row_size = 144;

    var forest: [row_size * row_size]bool = @splat(false);

    var current_row: usize = 0;
    var current_column: usize = 0;

    while (reader.takeByte()) |byte| {
        switch (byte) {
            '\n' => {
                current_row += 1;
                current_column = 0;
            },
            '.' => current_column += 1,
            '#' => {
                forest[current_row * row_size + current_column] = true;
                current_column += 1;
            },
            else => unreachable,
        }
    } else |err| switch (err) {
        error.EndOfStream => {},
        else => return err,
    }

    var sum: u64 = 0;

    for (0..row_size) |i| {
        for (0..row_size) |j| {
            if (forest[i * row_size + j]) {
                for (j + 1..row_size) |k| {
                    for (i + 0..row_size) |l| {
                        const offset_row = k - j;
                        const offset_col = l - i;

                        var cell_i = i;
                        var cell_j = j;

                        cell_i += offset_col;
                        cell_j += offset_row;

                        if (cell_i >= row_size or cell_j >= row_size or cell_j < offset_col) continue;

                        if (!forest[cell_i * row_size + cell_j]) continue;

                        cell_i += offset_row;
                        cell_j -= offset_col;

                        if (cell_i >= row_size or cell_i < offset_col or cell_j < offset_row) continue;

                        if (!forest[cell_i * row_size + cell_j]) continue;

                        cell_i -= offset_col;
                        cell_j -= offset_row;

                        if (!forest[cell_i * row_size + cell_j]) continue;

                        sum += 1;
                    }
                }
            }
        }
    }

    std.debug.print("{}\n", .{sum});
}
