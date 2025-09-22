package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:keep @:allow(go._internal.crypto.cipher.Cipher.T_cbcEncrypter_asInterface) class T_cbcEncrypter_static_extension {
    @:keep
    @:tdfield
    static public function setIV( _x:go.Ref<go._internal.crypto.cipher.Cipher_t_cbcencrypter.T_cbcEncrypter>, _iv:go.Slice<go.GoUInt8>):Void {
        @:recv var _x:go.Ref<go._internal.crypto.cipher.Cipher_t_cbcencrypter.T_cbcEncrypter> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L101"
        if ((_iv.length) != (((@:checkr _x ?? throw "null pointer dereference")._iv.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L102"
            throw new go.AnyInterface(("cipher: incorrect length IV" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L104"
        (@:checkr _x ?? throw "null pointer dereference")._iv.__copyTo__(_iv);
    }
    @:keep
    @:tdfield
    static public function cryptBlocks( _x:go.Ref<go._internal.crypto.cipher.Cipher_t_cbcencrypter.T_cbcEncrypter>, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void {
        @:recv var _x:go.Ref<go._internal.crypto.cipher.Cipher_t_cbcencrypter.T_cbcEncrypter> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L73"
        if (((_src.length) % (@:checkr _x ?? throw "null pointer dereference")._blockSize : go.GoInt) != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L74"
            throw new go.AnyInterface(("crypto/cipher: input not full blocks" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L76"
        if (((_dst.length) < (_src.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L77"
            throw new go.AnyInterface(("crypto/cipher: output smaller than input" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L79"
        if (go._internal.crypto.internal.alias.Alias_inexactoverlap.inexactOverlap((_dst.__slice__(0, (_src.length)) : go.Slice<go.GoUInt8>), _src)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L80"
            throw new go.AnyInterface(("crypto/cipher: invalid buffer overlap" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _iv = (@:checkr _x ?? throw "null pointer dereference")._iv;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L85"
        while (((_src.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L87"
            go._internal.crypto.subtle.Subtle_xorbytes.xORBytes((_dst.__slice__(0, (@:checkr _x ?? throw "null pointer dereference")._blockSize) : go.Slice<go.GoUInt8>), (_src.__slice__(0, (@:checkr _x ?? throw "null pointer dereference")._blockSize) : go.Slice<go.GoUInt8>), _iv);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L88"
            (@:checkr _x ?? throw "null pointer dereference")._b.encrypt((_dst.__slice__(0, (@:checkr _x ?? throw "null pointer dereference")._blockSize) : go.Slice<go.GoUInt8>), (_dst.__slice__(0, (@:checkr _x ?? throw "null pointer dereference")._blockSize) : go.Slice<go.GoUInt8>));
            _iv = (_dst.__slice__(0, (@:checkr _x ?? throw "null pointer dereference")._blockSize) : go.Slice<go.GoUInt8>);
            _src = (_src.__slice__((@:checkr _x ?? throw "null pointer dereference")._blockSize) : go.Slice<go.GoUInt8>);
            _dst = (_dst.__slice__((@:checkr _x ?? throw "null pointer dereference")._blockSize) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L97"
        (@:checkr _x ?? throw "null pointer dereference")._iv.__copyTo__(_iv);
    }
    @:keep
    @:tdfield
    static public function blockSize( _x:go.Ref<go._internal.crypto.cipher.Cipher_t_cbcencrypter.T_cbcEncrypter>):go.GoInt {
        @:recv var _x:go.Ref<go._internal.crypto.cipher.Cipher_t_cbcencrypter.T_cbcEncrypter> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L70"
        return (@:checkr _x ?? throw "null pointer dereference")._blockSize;
    }
}
