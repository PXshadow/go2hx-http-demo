package _internal.golangdotorg.x.text.transform;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
@:structInit @:using(_internal.golangdotorg.x.text.transform.Transform_nopresetter_static_extension.NopResetter_static_extension) @:using(_internal.golangdotorg.x.text.transform.Transform_nopresetter_static_extension.NopResetter_static_extension) class NopResetter {
    public function new() {}
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([])));
    public function __copy__() {
        return new NopResetter();
    }
}
