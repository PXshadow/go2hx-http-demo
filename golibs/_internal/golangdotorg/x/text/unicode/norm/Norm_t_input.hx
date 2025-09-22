package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
@:structInit @:using(_internal.golangdotorg.x.text.unicode.norm.Norm_t_input_static_extension.T_input_static_extension) @:using(_internal.golangdotorg.x.text.unicode.norm.Norm_t_input_static_extension.T_input_static_extension) class T_input {
    public var _str : go.GoString = "";
    public var _bytes : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?_str:go.GoString, ?_bytes:go.Slice<go.GoUInt8>) {
        if (_str != null) this._str = _str;
        if (_bytes != null) this._bytes = _bytes;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_str", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_bytes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new T_input(_str, _bytes);
    }
}
