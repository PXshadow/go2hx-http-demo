package go._internal.crypto.rc4;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
@:keep @:allow(go._internal.crypto.rc4.Rc4.KeySizeError_asInterface) class KeySizeError_static_extension {
    @:keep
    @:tdfield
    static public function error( _k:go._internal.crypto.rc4.Rc4_keysizeerror.KeySizeError):go.GoString {
        @:recv var _k:go._internal.crypto.rc4.Rc4_keysizeerror.KeySizeError = _k;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rc4/rc4.go#L26"
        return (("crypto/rc4: invalid key size " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa((_k : go.GoInt))?.__copy__() : go.GoString)?.__copy__();
    }
}
