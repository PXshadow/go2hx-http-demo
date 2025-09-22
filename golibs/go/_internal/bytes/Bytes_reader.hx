package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
@:structInit @:using(go._internal.bytes.Bytes_reader_static_extension.Reader_static_extension) @:using(go._internal.bytes.Bytes_reader_static_extension.Reader_static_extension) class Reader {
    public var _s : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _i : go.GoInt64 = 0;
    public var _prevRune : go.GoInt = 0;
    public function new(?_s:go.Slice<go.GoUInt8>, ?_i:go.GoInt64, ?_prevRune:go.GoInt) {
        if (_s != null) this._s = _s;
        if (_i != null) this._i = _i;
        if (_prevRune != null) this._prevRune = _prevRune;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_s", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_i", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "_prevRune", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new Reader(_s, _i, _prevRune);
    }
}
