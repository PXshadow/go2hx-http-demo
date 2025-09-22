package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
function _fastrand64():go.GoUInt64 {
        return haxe.Int64.make(std.Std.random(1) > 0 ? -std.Std.random(2147483647) - 1 : std.Std.random(2147483647), std.Std.random(1) > 0 ? -std.Std.random(2147483647) - 1 : std.Std.random(2147483647));
    }
