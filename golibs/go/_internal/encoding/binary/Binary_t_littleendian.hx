package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
@:structInit @:using(go._internal.encoding.binary.Binary_t_littleendian_static_extension.T_littleEndian_static_extension) @:using(go._internal.encoding.binary.Binary_t_littleendian_static_extension.T_littleEndian_static_extension) class T_littleEndian {
    public function new() {}
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([])));
    public function __copy__() {
        return new T_littleEndian();
    }
}
