package go._internal.crypto.rc4;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
@:keep @:allow(go._internal.crypto.rc4.Rc4.Cipher_asInterface) class Cipher_static_extension {
    @:keep
    @:tdfield
    static public function xORKeyStream( _c:go.Ref<go._internal.crypto.rc4.Rc4_cipher.Cipher>, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.rc4.Rc4_cipher.Cipher> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rc4/rc4.go#L62"
        if ((_src.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rc4/rc4.go#L63"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rc4/rc4.go#L65"
        if (go._internal.crypto.internal.alias.Alias_inexactoverlap.inexactOverlap((_dst.__slice__(0, (_src.length)) : go.Slice<go.GoUInt8>), _src)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rc4/rc4.go#L66"
            throw new go.AnyInterface(("crypto/rc4: invalid buffer overlap" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var __tv0 = ((@:checkr _c ?? throw "null pointer dereference")._i : go.GoUInt8), __tv1 = ((@:checkr _c ?? throw "null pointer dereference")._j : go.GoUInt8);
var _j = __tv1, _i = __tv0;
        _dst[((_src.length) - (1 : go.GoInt) : go.GoInt)];
        _dst = (_dst.__slice__(0, (_src.length)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rc4/rc4.go#L71"
        if (_src != null) for (_k => _v in _src) {
            _i = (_i + ((1 : go.GoUInt8)) : go.GoUInt8);
            var _x = ((@:checkr _c ?? throw "null pointer dereference")._s[(_i : go.GoInt)] : go.GoUInt32);
            _j = (_j + ((_x : go.GoUInt8)) : go.GoUInt8);
            var _y = ((@:checkr _c ?? throw "null pointer dereference")._s[(_j : go.GoInt)] : go.GoUInt32);
            {
                final __tmp__0 = _y;
                final __tmp__1 = _x;
                final __tmp__2 = (@:checkr _c ?? throw "null pointer dereference")._s;
                final __tmp__3 = (_i : go.GoInt);
                final __tmp__4 = (@:checkr _c ?? throw "null pointer dereference")._s;
                final __tmp__5 = (_j : go.GoInt);
                __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
                __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
            };
            _dst[(_k : go.GoInt)] = (_v ^ ((@:checkr _c ?? throw "null pointer dereference")._s[(((_x + _y : go.GoUInt32) : go.GoUInt8) : go.GoInt)] : go.GoUInt8) : go.GoUInt8);
        };
        {
            final __tmp__0 = _i;
            final __tmp__1 = _j;
            (@:checkr _c ?? throw "null pointer dereference")._i = @:binopAssign __tmp__0;
            (@:checkr _c ?? throw "null pointer dereference")._j = @:binopAssign __tmp__1;
        };
    }
    @:keep
    @:tdfield
    static public function reset( _c:go.Ref<go._internal.crypto.rc4.Rc4_cipher.Cipher>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.rc4.Rc4_cipher.Cipher> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rc4/rc4.go#L53"
        for (_i => _ in (@:checkr _c ?? throw "null pointer dereference")._s.__copy__()) {
            (@:checkr _c ?? throw "null pointer dereference")._s[(_i : go.GoInt)] = (0u32 : go.GoUInt32);
        };
        {
            final __tmp__0 = (0 : go.GoUInt8);
            final __tmp__1 = (0 : go.GoUInt8);
            (@:checkr _c ?? throw "null pointer dereference")._i = @:binopAssign __tmp__0;
            (@:checkr _c ?? throw "null pointer dereference")._j = @:binopAssign __tmp__1;
        };
    }
}
