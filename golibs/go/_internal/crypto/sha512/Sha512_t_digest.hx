package go._internal.crypto.sha512;
import go._internal.crypto.Crypto;
import go._internal.crypto.internal.boring.Boring;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
@:structInit @:using(go._internal.crypto.sha512.Sha512_t_digest_static_extension.T_digest_static_extension) @:using(go._internal.crypto.sha512.Sha512_t_digest_static_extension.T_digest_static_extension) class T_digest {
    public var _h : go.GoArray<go.GoUInt64> = new go.GoArray<go.GoUInt64>(8, 8).__setNumber64__();
    public var _x : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(128, 128).__setNumber32__();
    public var _nx : go.GoInt = 0;
    public var _len : go.GoUInt64 = 0;
    public var _function : go._internal.crypto.Crypto_hash.Hash = ((0 : go.GoUInt) : go._internal.crypto.Crypto_hash.Hash);
    public function new(?_h:go.GoArray<go.GoUInt64>, ?_x:go.GoArray<go.GoUInt8>, ?_nx:go.GoInt, ?_len:go.GoUInt64, ?_function:go._internal.crypto.Crypto_hash.Hash) {
        if (_h != null) this._h = _h;
        if (_x != null) this._x = _x;
        if (_nx != null) this._nx = _nx;
        if (_len != null) this._len = _len;
        if (_function != null) this._function = _function;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_h", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, 8) }, optional : false }, { name : "_x", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 128) }, optional : false }, { name : "_nx", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_len", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }, { name : "_function", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_hashdothash.__type__godot_internaldotcryptodotCrypto_hashdotHash }, optional : false }])));
    public function __copy__() {
        return new T_digest(_h, _x, _nx, _len, _function);
    }
}
