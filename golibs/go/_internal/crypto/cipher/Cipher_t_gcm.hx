package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:structInit @:using(go._internal.crypto.cipher.Cipher_t_gcm_static_extension.T_gcm_static_extension) @:using(go._internal.crypto.cipher.Cipher_t_gcm_static_extension.T_gcm_static_extension) class T_gcm {
    public var _cipher : go._internal.crypto.cipher.Cipher_block.Block = (null : go._internal.crypto.cipher.Cipher_block.Block);
    public var _nonceSize : go.GoInt = 0;
    public var _tagSize : go.GoInt = 0;
    public var _productTable : go.GoArray<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement> = new go.GoArray<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>(16, 16, ...[for (i in 0 ... (16 > 16 ? 16 : 16 : go.GoInt).toBasic()) ({} : go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement)]);
    public function new(?_cipher:go._internal.crypto.cipher.Cipher_block.Block, ?_nonceSize:go.GoInt, ?_tagSize:go.GoInt, ?_productTable:go.GoArray<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>) {
        if (_cipher != null) this._cipher = _cipher;
        if (_nonceSize != null) this._nonceSize = _nonceSize;
        if (_tagSize != null) this._tagSize = _tagSize;
        if (_productTable != null) this._productTable = _productTable;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_cipher", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_blockdotblock.__type__godot_internaldotcryptodotcipherdotCipher_blockdotBlock }, optional : false }, { name : "_nonceSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_tagSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_productTable", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcipherdotcipher_t_gcmfieldelementdott_gcmfieldelement.__type__godot_internaldotcryptodotcipherdotCipher_t_gcmfieldelementdotT_gcmFieldElement }, 16) }, optional : false }])));
    public function __copy__() {
        return new T_gcm(_cipher, _nonceSize, _tagSize, _productTable);
    }
}
