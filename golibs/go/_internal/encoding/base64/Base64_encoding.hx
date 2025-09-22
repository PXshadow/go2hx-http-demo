package go._internal.encoding.base64;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
@:structInit @:using(go._internal.encoding.base64.Base64_encoding_static_extension.Encoding_static_extension) @:using(go._internal.encoding.base64.Base64_encoding_static_extension.Encoding_static_extension) class Encoding {
    public var _encode : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(64, 64).__setNumber32__();
    public var _decodeMap : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(256, 256).__setNumber32__();
    public var _padChar : go.GoInt32 = 0;
    public var _strict : Bool = false;
    public function new(?_encode:go.GoArray<go.GoUInt8>, ?_decodeMap:go.GoArray<go.GoUInt8>, ?_padChar:go.GoInt32, ?_strict:Bool) {
        if (_encode != null) this._encode = _encode;
        if (_decodeMap != null) this._decodeMap = _decodeMap;
        if (_padChar != null) this._padChar = _padChar;
        if (_strict != null) this._strict = _strict;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_encode", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 64) }, optional : false }, { name : "_decodeMap", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 256) }, optional : false }, { name : "_padChar", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, optional : false }, { name : "_strict", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new Encoding(_encode, _decodeMap, _padChar, _strict);
    }
}
