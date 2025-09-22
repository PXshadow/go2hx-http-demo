package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
@:keep @:allow(go._internal.bytes.Bytes.T_asciiSet_asInterface) class T_asciiSet_static_extension {
    @:keep
    @:tdfield
    static public function _contains( _as:go.Ref<go._internal.bytes.Bytes_t_asciiset.T_asciiSet>, _c:go.GoUInt8):Bool {
        @:recv var _as:go.Ref<go._internal.bytes.Bytes_t_asciiset.T_asciiSet> = _as;
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L928"
        return ((_as[((_c / (32 : go.GoUInt8) : go.GoUInt8) : go.GoInt)] & (((1u32 : go.GoUInt32) << ((_c % (32 : go.GoUInt8) : go.GoUInt8)) : go.GoUInt32)) : go.GoUInt32)) != ((0u32 : go.GoUInt32));
    }
}
