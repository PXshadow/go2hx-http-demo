package go._internal.crypto.sha256;
import go._internal.crypto.Crypto;
import go._internal.crypto.internal.boring.Boring;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.crypto.sha256.Sha256_t_digest_static_extension.T_digest_static_extension) @:using(go._internal.crypto.sha256.Sha256_t_digest_static_extension.T_digest_static_extension) class T_digest {
    public var _h : go.GoArray<go.GoUInt32> = new go.GoArray<go.GoUInt32>(8, 8).__setNumber32__();
    public var _x : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(64, 64).__setNumber32__();
    public var _nx : go.GoInt = 0;
    public var _len : go.GoUInt64 = 0;
    public var _is224 : Bool = false;
    public function new(?_h:go.GoArray<go.GoUInt32>, ?_x:go.GoArray<go.GoUInt8>, ?_nx:go.GoInt, ?_len:go.GoUInt64, ?_is224:Bool) {
        if (_h != null) this._h = _h;
        if (_x != null) this._x = _x;
        if (_nx != null) this._nx = _nx;
        if (_len != null) this._len = _len;
        if (_is224 != null) this._is224 = _is224;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_h", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, 8) }, optional : false }, { name : "_x", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 64) }, optional : false }, { name : "_nx", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_len", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }, { name : "_is224", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_digest(_h, _x, _nx, _len, _is224);
    }
}
