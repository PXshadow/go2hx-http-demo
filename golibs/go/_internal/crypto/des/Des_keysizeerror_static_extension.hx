package go._internal.crypto.des;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
@:keep @:allow(go._internal.crypto.des.Des.KeySizeError_asInterface) class KeySizeError_static_extension {
    @:keep
    @:tdfield
    static public function error( _k:go._internal.crypto.des.Des_keysizeerror.KeySizeError):go.GoString {
        @:recv var _k:go._internal.crypto.des.Des_keysizeerror.KeySizeError = _k;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L20"
        return (("crypto/des: invalid key size " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa((_k : go.GoInt))?.__copy__() : go.GoString)?.__copy__();
    }
}
