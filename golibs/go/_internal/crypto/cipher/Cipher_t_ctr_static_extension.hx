package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:keep @:allow(go._internal.crypto.cipher.Cipher.T_ctr_asInterface) class T_ctr_static_extension {
    @:keep
    @:tdfield
    static public function xORKeyStream( _x:go.Ref<go._internal.crypto.cipher.Cipher_t_ctr.T_ctr>, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void {
        @:recv var _x:go.Ref<go._internal.crypto.cipher.Cipher_t_ctr.T_ctr> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L80"
        if (((_dst.length) < (_src.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L81"
            throw new go.AnyInterface(("crypto/cipher: output smaller than input" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L83"
        if (go._internal.crypto.internal.alias.Alias_inexactoverlap.inexactOverlap((_dst.__slice__(0, (_src.length)) : go.Slice<go.GoUInt8>), _src)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L84"
            throw new go.AnyInterface(("crypto/cipher: invalid buffer overlap" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L86"
        while (((_src.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L87"
            if (((@:checkr _x ?? throw "null pointer dereference")._outUsed >= (((@:checkr _x ?? throw "null pointer dereference")._out.length) - (@:checkr _x ?? throw "null pointer dereference")._b.blockSize() : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L88"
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
    static public function _refill( _x:go.Ref<go._internal.crypto.cipher.Cipher_t_ctr.T_ctr>):Void {
        @:recv var _x:go.Ref<go._internal.crypto.cipher.Cipher_t_ctr.T_ctr> = _x;
        var _remain = (((@:checkr _x ?? throw "null pointer dereference")._out.length) - (@:checkr _x ?? throw "null pointer dereference")._outUsed : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L60"
        (@:checkr _x ?? throw "null pointer dereference")._out.__copyTo__(((@:checkr _x ?? throw "null pointer dereference")._out.__slice__((@:checkr _x ?? throw "null pointer dereference")._outUsed) : go.Slice<go.GoUInt8>));
        (@:checkr _x ?? throw "null pointer dereference")._out = ((@:checkr _x ?? throw "null pointer dereference")._out.__slice__(0, (@:checkr _x ?? throw "null pointer dereference")._out.capacity) : go.Slice<go.GoUInt8>);
        var _bs = ((@:checkr _x ?? throw "null pointer dereference")._b.blockSize() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L63"
        while ((_remain <= (((@:checkr _x ?? throw "null pointer dereference")._out.length) - _bs : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L64"
            (@:checkr _x ?? throw "null pointer dereference")._b.encrypt(((@:checkr _x ?? throw "null pointer dereference")._out.__slice__(_remain) : go.Slice<go.GoUInt8>), (@:checkr _x ?? throw "null pointer dereference")._ctr);
            _remain = (_remain + (_bs) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L68"
            {
                var _i = (((@:checkr _x ?? throw "null pointer dereference")._ctr.length) - (1 : go.GoInt) : go.GoInt);
                while ((_i >= (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L69"
                    (@:checkr _x ?? throw "null pointer dereference")._ctr[(_i : go.GoInt)]++;
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L70"
                    if ((@:checkr _x ?? throw "null pointer dereference")._ctr[(_i : go.GoInt)] != ((0 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/ctr.go#L71"
                        break;
                    };
                    _i--;
                };
            };
        };
        (@:checkr _x ?? throw "null pointer dereference")._out = ((@:checkr _x ?? throw "null pointer dereference")._out.__slice__(0, _remain) : go.Slice<go.GoUInt8>);
        (@:checkr _x ?? throw "null pointer dereference")._outUsed = (0 : go.GoInt);
    }
}
