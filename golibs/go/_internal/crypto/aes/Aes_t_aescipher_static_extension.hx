package go._internal.crypto.aes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
@:keep @:allow(go._internal.crypto.aes.Aes.T_aesCipher_asInterface) class T_aesCipher_static_extension {
    @:keep
    @:tdfield
    static public function decrypt( _c:go.Ref<go._internal.crypto.aes.Aes_t_aescipher.T_aesCipher>, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.aes.Aes_t_aescipher.T_aesCipher> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L72"
        if (((_src.length) < (16 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L73"
            throw new go.AnyInterface(("crypto/aes: input not full block" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L75"
        if (((_dst.length) < (16 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L76"
            throw new go.AnyInterface(("crypto/aes: output not full block" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L78"
        if (go._internal.crypto.internal.alias.Alias_inexactoverlap.inexactOverlap((_dst.__slice__(0, (16 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__(0, (16 : go.GoInt)) : go.Slice<go.GoUInt8>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L79"
            throw new go.AnyInterface(("crypto/aes: invalid buffer overlap" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L81"
        go._internal.crypto.aes.Aes__decryptblockgo._decryptBlockGo((@:checkr _c ?? throw "null pointer dereference")._dec, _dst, _src);
    }
    @:keep
    @:tdfield
    static public function encrypt( _c:go.Ref<go._internal.crypto.aes.Aes_t_aescipher.T_aesCipher>, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.aes.Aes_t_aescipher.T_aesCipher> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L59"
        if (((_src.length) < (16 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L60"
            throw new go.AnyInterface(("crypto/aes: input not full block" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L62"
        if (((_dst.length) < (16 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L63"
            throw new go.AnyInterface(("crypto/aes: output not full block" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L65"
        if (go._internal.crypto.internal.alias.Alias_inexactoverlap.inexactOverlap((_dst.__slice__(0, (16 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__(0, (16 : go.GoInt)) : go.Slice<go.GoUInt8>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L66"
            throw new go.AnyInterface(("crypto/aes: invalid buffer overlap" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L68"
        go._internal.crypto.aes.Aes__encryptblockgo._encryptBlockGo((@:checkr _c ?? throw "null pointer dereference")._enc, _dst, _src);
    }
    @:keep
    @:tdfield
    static public function blockSize( _c:go.Ref<go._internal.crypto.aes.Aes_t_aescipher.T_aesCipher>):go.GoInt {
        @:recv var _c:go.Ref<go._internal.crypto.aes.Aes_t_aescipher.T_aesCipher> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/aes/cipher.go#L56"
        return (16 : go.GoInt);
    }
}
