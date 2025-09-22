package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:keep @:allow(go._internal.crypto.cipher.Cipher.T_cbcDecrypter_asInterface) class T_cbcDecrypter_static_extension {
    @:keep
    @:tdfield
    static public function setIV( _x:go.Ref<go._internal.crypto.cipher.Cipher_t_cbcdecrypter.T_cbcDecrypter>, _iv:go.Slice<go.GoUInt8>):Void {
        @:recv var _x:go.Ref<go._internal.crypto.cipher.Cipher_t_cbcdecrypter.T_cbcDecrypter> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L185"
        if ((_iv.length) != (((@:checkr _x ?? throw "null pointer dereference")._iv.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L186"
            throw new go.AnyInterface(("cipher: incorrect length IV" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L188"
        (@:checkr _x ?? throw "null pointer dereference")._iv.__copyTo__(_iv);
    }
    @:keep
    @:tdfield
    static public function cryptBlocks( _x:go.Ref<go._internal.crypto.cipher.Cipher_t_cbcdecrypter.T_cbcDecrypter>, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void {
        @:recv var _x:go.Ref<go._internal.crypto.cipher.Cipher_t_cbcdecrypter.T_cbcDecrypter> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L144"
        if (((_src.length) % (@:checkr _x ?? throw "null pointer dereference")._blockSize : go.GoInt) != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L145"
            throw new go.AnyInterface(("crypto/cipher: input not full blocks" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L147"
        if (((_dst.length) < (_src.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L148"
            throw new go.AnyInterface(("crypto/cipher: output smaller than input" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L150"
        if (go._internal.crypto.internal.alias.Alias_inexactoverlap.inexactOverlap((_dst.__slice__(0, (_src.length)) : go.Slice<go.GoUInt8>), _src)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L151"
            throw new go.AnyInterface(("crypto/cipher: invalid buffer overlap" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L153"
        if ((_src.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L154"
            return;
        };
        var _end = (_src.length : go.GoInt);
        var _start = (_end - (@:checkr _x ?? throw "null pointer dereference")._blockSize : go.GoInt);
        var _prev = (_start - (@:checkr _x ?? throw "null pointer dereference")._blockSize : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L164"
        (@:checkr _x ?? throw "null pointer dereference")._tmp.__copyTo__((_src.__slice__(_start, _end) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L167"
        while ((_start > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L168"
            (@:checkr _x ?? throw "null pointer dereference")._b.decrypt((_dst.__slice__(_start, _end) : go.Slice<go.GoUInt8>), (_src.__slice__(_start, _end) : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L169"
            go._internal.crypto.subtle.Subtle_xorbytes.xORBytes((_dst.__slice__(_start, _end) : go.Slice<go.GoUInt8>), (_dst.__slice__(_start, _end) : go.Slice<go.GoUInt8>), (_src.__slice__(_prev, _start) : go.Slice<go.GoUInt8>));
            _end = _start;
            _start = _prev;
            _prev = (_prev - ((@:checkr _x ?? throw "null pointer dereference")._blockSize) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L177"
        (@:checkr _x ?? throw "null pointer dereference")._b.decrypt((_dst.__slice__(_start, _end) : go.Slice<go.GoUInt8>), (_src.__slice__(_start, _end) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L178"
        go._internal.crypto.subtle.Subtle_xorbytes.xORBytes((_dst.__slice__(_start, _end) : go.Slice<go.GoUInt8>), (_dst.__slice__(_start, _end) : go.Slice<go.GoUInt8>), (@:checkr _x ?? throw "null pointer dereference")._iv);
        {
            final __tmp__0 = (@:checkr _x ?? throw "null pointer dereference")._tmp;
            final __tmp__1 = (@:checkr _x ?? throw "null pointer dereference")._iv;
            (@:checkr _x ?? throw "null pointer dereference")._iv = @:binopAssign __tmp__0;
            (@:checkr _x ?? throw "null pointer dereference")._tmp = @:binopAssign __tmp__1;
        };
    }
    @:keep
    @:tdfield
    static public function blockSize( _x:go.Ref<go._internal.crypto.cipher.Cipher_t_cbcdecrypter.T_cbcDecrypter>):go.GoInt {
        @:recv var _x:go.Ref<go._internal.crypto.cipher.Cipher_t_cbcdecrypter.T_cbcDecrypter> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cbc.go#L141"
        return (@:checkr _x ?? throw "null pointer dereference")._blockSize;
    }
}
