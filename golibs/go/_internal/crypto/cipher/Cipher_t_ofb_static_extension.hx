package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:keep @:allow(go._internal.crypto.cipher.Cipher.T_ofb_asInterface) class T_ofb_static_extension {
    @:keep
    @:tdfield
    static public function xORKeyStream( _x:go.Ref<go._internal.crypto.cipher.Cipher_t_ofb.T_ofb>, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void {
        @:recv var _x:go.Ref<go._internal.crypto.cipher.Cipher_t_ofb.T_ofb> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ofb.go#L62"
        if (((_dst.length) < (_src.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ofb.go#L63"
            throw new go.AnyInterface(("crypto/cipher: output smaller than input" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ofb.go#L65"
        if (go._internal.crypto.internal.alias.Alias_inexactoverlap.inexactOverlap((_dst.__slice__(0, (_src.length)) : go.Slice<go.GoUInt8>), _src)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ofb.go#L66"
            throw new go.AnyInterface(("crypto/cipher: invalid buffer overlap" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ofb.go#L68"
        while (((_src.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ofb.go#L69"
            if (((@:checkr _x ?? throw "null pointer dereference")._outUsed >= (((@:checkr _x ?? throw "null pointer dereference")._out.length) - (@:checkr _x ?? throw "null pointer dereference")._b.blockSize() : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ofb.go#L70"
                _x._refill();
            };
            var _n = (go._internal.crypto.subtle.Subtle_xorbytes.xORBytes(_dst, _src, ((@:checkr _x ?? throw "null pointer dereference")._out.__slice__((@:checkr _x ?? throw "null pointer dereference")._outUsed) : go.Slice<go.GoUInt8>)) : go.GoInt);
            _dst = (_dst.__slice__(_n) : go.Slice<go.GoUInt8>);
            _src = (_src.__slice__(_n) : go.Slice<go.GoUInt8>);
            (@:checkr _x ?? throw "null pointer dereference")._outUsed = ((@:checkr _x ?? throw "null pointer dereference")._outUsed + (_n) : go.GoInt);
        };
    }
    @:keep
    @:tdfield
    static public function _refill( _x:go.Ref<go._internal.crypto.cipher.Cipher_t_ofb.T_ofb>):Void {
        @:recv var _x:go.Ref<go._internal.crypto.cipher.Cipher_t_ofb.T_ofb> = _x;
        var _bs = ((@:checkr _x ?? throw "null pointer dereference")._b.blockSize() : go.GoInt);
        var _remain = (((@:checkr _x ?? throw "null pointer dereference")._out.length) - (@:checkr _x ?? throw "null pointer dereference")._outUsed : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ofb.go#L47"
        if ((_remain > (@:checkr _x ?? throw "null pointer dereference")._outUsed : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ofb.go#L48"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ofb.go#L50"
        (@:checkr _x ?? throw "null pointer dereference")._out.__copyTo__(((@:checkr _x ?? throw "null pointer dereference")._out.__slice__((@:checkr _x ?? throw "null pointer dereference")._outUsed) : go.Slice<go.GoUInt8>));
        (@:checkr _x ?? throw "null pointer dereference")._out = ((@:checkr _x ?? throw "null pointer dereference")._out.__slice__(0, (@:checkr _x ?? throw "null pointer dereference")._out.capacity) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ofb.go#L52"
        while ((_remain < (((@:checkr _x ?? throw "null pointer dereference")._out.length) - _bs : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ofb.go#L53"
            (@:checkr _x ?? throw "null pointer dereference")._b.encrypt((@:checkr _x ?? throw "null pointer dereference")._cipher, (@:checkr _x ?? throw "null pointer dereference")._cipher);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ofb.go#L54"
            ((@:checkr _x ?? throw "null pointer dereference")._out.__slice__(_remain) : go.Slice<go.GoUInt8>).__copyTo__((@:checkr _x ?? throw "null pointer dereference")._cipher);
            _remain = (_remain + (_bs) : go.GoInt);
        };
        (@:checkr _x ?? throw "null pointer dereference")._out = ((@:checkr _x ?? throw "null pointer dereference")._out.__slice__(0, _remain) : go.Slice<go.GoUInt8>);
        (@:checkr _x ?? throw "null pointer dereference")._outUsed = (0 : go.GoInt);
    }
}
