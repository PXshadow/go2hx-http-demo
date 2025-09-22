package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:keep @:allow(go._internal.crypto.cipher.Cipher.T_cfb_asInterface) class T_cfb_static_extension {
    @:keep
    @:tdfield
    static public function xORKeyStream( _x:go.Ref<go._internal.crypto.cipher.Cipher_t_cfb.T_cfb>, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void {
        @:recv var _x:go.Ref<go._internal.crypto.cipher.Cipher_t_cfb.T_cfb> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cfb.go#L24"
        if (((_dst.length) < (_src.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cfb.go#L25"
            throw new go.AnyInterface(("crypto/cipher: output smaller than input" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cfb.go#L27"
        if (go._internal.crypto.internal.alias.Alias_inexactoverlap.inexactOverlap((_dst.__slice__(0, (_src.length)) : go.Slice<go.GoUInt8>), _src)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cfb.go#L28"
            throw new go.AnyInterface(("crypto/cipher: invalid buffer overlap" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cfb.go#L30"
        while (((_src.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cfb.go#L31"
            if ((@:checkr _x ?? throw "null pointer dereference")._outUsed == (((@:checkr _x ?? throw "null pointer dereference")._out.length))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cfb.go#L32"
                (@:checkr _x ?? throw "null pointer dereference")._b.encrypt((@:checkr _x ?? throw "null pointer dereference")._out, (@:checkr _x ?? throw "null pointer dereference")._next);
                (@:checkr _x ?? throw "null pointer dereference")._outUsed = (0 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cfb.go#L36"
            if ((@:checkr _x ?? throw "null pointer dereference")._decrypt) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cfb.go#L41"
                ((@:checkr _x ?? throw "null pointer dereference")._next.__slice__((@:checkr _x ?? throw "null pointer dereference")._outUsed) : go.Slice<go.GoUInt8>).__copyTo__(_src);
            };
            var _n = (go._internal.crypto.subtle.Subtle_xorbytes.xORBytes(_dst, _src, ((@:checkr _x ?? throw "null pointer dereference")._out.__slice__((@:checkr _x ?? throw "null pointer dereference")._outUsed) : go.Slice<go.GoUInt8>)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cfb.go#L44"
            if (!(@:checkr _x ?? throw "null pointer dereference")._decrypt) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/cfb.go#L45"
                ((@:checkr _x ?? throw "null pointer dereference")._next.__slice__((@:checkr _x ?? throw "null pointer dereference")._outUsed) : go.Slice<go.GoUInt8>).__copyTo__(_dst);
            };
            _dst = (_dst.__slice__(_n) : go.Slice<go.GoUInt8>);
            _src = (_src.__slice__(_n) : go.Slice<go.GoUInt8>);
            (@:checkr _x ?? throw "null pointer dereference")._outUsed = ((@:checkr _x ?? throw "null pointer dereference")._outUsed + (_n) : go.GoInt);
        };
    }
}
