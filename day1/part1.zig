const std = @import("std");

var counts_map: std.AutoHashMapUnmanaged(u16, u16) = .empty;

fn lessThanFn(idk: void, a: u16, b: u16) bool {
    _ = idk;
    return counts_map.get(a).? > counts_map.get(b).?;
}

pub fn main(init: std.process.Init) !void {
    const io: std.Io = init.io;
    const gpa = init.gpa;

    const cwd = std.Io.Dir.cwd();

    const file = try cwd.openFile(io, "./day1/input.txt", .{});
    defer file.close(io);

    var read_buf: [1 << 12]u8 = undefined;

    var file_reader = file.reader(io, &read_buf);
    const reader = &file_reader.interface;

    defer counts_map.deinit(gpa);

    while (try reader.takeDelimiter('\n')) |line| {
        const num = try std.fmt.parseInt(u16, line, 10);

        const entry = try counts_map.getOrPut(gpa, num);

        if (entry.found_existing) {
            entry.value_ptr.* += 1;
        } else {
            entry.value_ptr.* = 1;
        }
    }

    var key_itr = counts_map.keyIterator();

    var key_arr: std.ArrayList(u16) = .empty;
    defer key_arr.deinit(gpa);

    while (key_itr.next()) |value| {
        try key_arr.append(gpa, value.*);
    }

    std.sort.insertion(
        u16,
        key_arr.items,
        {},
        lessThanFn
    );

    const num1: u32 = key_arr.items[0];
    const num2: u32 = key_arr.items[1];
    const num3: u32 = key_arr.items[2];

    std.debug.print("{}\n", .{num1 * num2 * num3});
}
