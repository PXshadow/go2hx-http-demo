package go._internal.crypto.rand;
import go._internal.syscall.js.Js;
import go._internal.io.Io;
import go._internal.errors.Errors;
import go._internal.crypto.internal.randutil.Randutil;
@:structInit @:using(go._internal.crypto.rand.Rand_t_reader_static_extension.T_reader_static_extension) @:using(go._internal.crypto.rand.Rand_t_reader_static_extension.T_reader_static_extension) class T_reader {
    public function new() {}
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([])));
    public function __copy__() {
        return new T_reader();
    }
}
