package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:structInit @:using(go._internal.crypto.cipher.Cipher_t_ofb_static_extension.T_ofb_static_extension) @:using(go._internal.crypto.cipher.Cipher_t_ofb_static_extension.T_ofb_static_extension) class T_ofb {
    public var _b : go._internal.crypto.cipher.Cipher_block.Block = (null : go._internal.crypto.cipher.Cipher_block.Block);
    public var _cipher : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _out : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _outUsed : go.GoInt = 0;
    public function new(?_b:go._internal.crypto.cipher.Cipher_block.Block, ?_cipher:go.Slice<go.GoUInt8>, ?_out:go.Slice<go.GoUInt8>, ?_outUsed:go.GoInt) {
        if (_b != null) this._b = _b;
        if (_cipher != null) this._cipher = _cipher;
        if (_out != null) this._out = _out;
        if (_outUsed != null) this._outUsed = _outUsed;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_b", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_blockdotblock.__type__godot_internaldotcryptodotcipherdotCipher_blockdotBlock }, optional : false }, { name : "_cipher", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_out", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "_outUsed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new T_ofb(_b, _cipher, _out, _outUsed);
    }
}
