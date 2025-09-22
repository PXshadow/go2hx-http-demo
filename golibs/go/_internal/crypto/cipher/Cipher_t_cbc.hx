package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:structInit @:using(go._internal.crypto.cipher.Cipher_t_cbc_static_extension.T_cbc_static_extension) @:using(go._internal.crypto.cipher.Cipher_t_cbc_static_extension.T_cbc_static_extension) class T_cbc {
    public var _b : go._internal.crypto.cipher.Cipher_block.Block = (null : go._internal.crypto.cipher.Cipher_block.Block);
    public var _blockSize : go.GoInt = 0;
    public var _iv : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _tmp : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?_b:go._internal.crypto.cipher.Cipher_block.Block, ?_blockSize:go.GoInt, ?_iv:go.Slice<go.GoUInt8>, ?_tmp:go.Slice<go.GoUInt8>) {
        if (_b != null) this._b = _b;
        if (_blockSize != null) this._blockSize = _blockSize;
        if (_iv != null) this._iv = _iv;
        if (_tmp != null) this._tmp = _tmp;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_b", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_blockdotblock.__type__godot_internaldotcryptodotcipherdotCipher_blockdotBlock }, optional : false }, { name : "_blockSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_iv", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_tmp", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new T_cbc(_b, _blockSize, _iv, _tmp);
    }
}
