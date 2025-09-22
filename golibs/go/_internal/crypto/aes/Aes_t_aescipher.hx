package go._internal.crypto.aes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
@:structInit @:using(go._internal.crypto.aes.Aes_t_aescipher_static_extension.T_aesCipher_static_extension) @:using(go._internal.crypto.aes.Aes_t_aescipher_static_extension.T_aesCipher_static_extension) class T_aesCipher {
    public var _enc : go.Slice<go.GoUInt32> = (null : go.Slice<go.GoUInt32>);
    public var _dec : go.Slice<go.GoUInt32> = (null : go.Slice<go.GoUInt32>);
    public function new(?_enc:go.Slice<go.GoUInt32>, ?_dec:go.Slice<go.GoUInt32>) {
        if (_enc != null) this._enc = _enc;
        if (_dec != null) this._dec = _dec;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_enc", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }) }, optional : false }, { name : "_dec", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }) }, optional : false }])));
    public function __copy__() {
        return new T_aesCipher(_enc, _dec);
    }
}
