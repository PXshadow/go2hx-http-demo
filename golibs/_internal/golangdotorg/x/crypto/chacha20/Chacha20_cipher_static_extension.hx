package _internal.golangdotorg.x.crypto.chacha20;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.math.bits.Bits;
import _internal.golangdotorg.x.crypto.internal.alias.Alias;
@:keep @:allow(_internal.golangdotorg.x.crypto.chacha20.Chacha20.Cipher_asInterface) class Cipher_static_extension {
    @:keep
    @:tdfield
    static public function _xorKeyStreamBlocks( _s:go.Ref<_internal.golangdotorg.x.crypto.chacha20.Chacha20_cipher.Cipher>, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void {
        @:recv var _s:go.Ref<_internal.golangdotorg.x.crypto.chacha20.Chacha20_cipher.Cipher> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_noasm.go#L13"
        _s._xorKeyStreamBlocksGeneric(_dst, _src);
    }
    @:keep
    @:tdfield
    static public function _xorKeyStreamBlocksGeneric( _s:go.Ref<_internal.golangdotorg.x.crypto.chacha20.Chacha20_cipher.Cipher>, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void {
        @:recv var _s:go.Ref<_internal.golangdotorg.x.crypto.chacha20.Chacha20_cipher.Cipher> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L257"
        if (((_dst.length != (_src.length)) || (((_dst.length) % (64 : go.GoInt) : go.GoInt) != (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L258"
            throw new go.AnyInterface(("chacha20: internal error: wrong dst and/or src length" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _c0 = (1634760805u32 : go.GoUInt32), _c1 = (857760878u32 : go.GoUInt32), _c2 = (2036477234u32 : go.GoUInt32), _c3 = (1797285236u32 : go.GoUInt32), _c4 = (@:checkr _s ?? throw "null pointer dereference")._key[(0 : go.GoInt)], _c5 = (@:checkr _s ?? throw "null pointer dereference")._key[(1 : go.GoInt)], _c6 = (@:checkr _s ?? throw "null pointer dereference")._key[(2 : go.GoInt)], _c7 = (@:checkr _s ?? throw "null pointer dereference")._key[(3 : go.GoInt)], _c8 = (@:checkr _s ?? throw "null pointer dereference")._key[(4 : go.GoInt)], _c9 = (@:checkr _s ?? throw "null pointer dereference")._key[(5 : go.GoInt)], _c10 = (@:checkr _s ?? throw "null pointer dereference")._key[(6 : go.GoInt)], _c11 = (@:checkr _s ?? throw "null pointer dereference")._key[(7 : go.GoInt)], __1 = (@:checkr _s ?? throw "null pointer dereference")._counter, _c13 = (@:checkr _s ?? throw "null pointer dereference")._nonce[(0 : go.GoInt)], _c14 = (@:checkr _s ?? throw "null pointer dereference")._nonce[(1 : go.GoInt)], _c15 = (@:checkr _s ?? throw "null pointer dereference")._nonce[(2 : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L282"
        if (!(@:checkr _s ?? throw "null pointer dereference")._precompDone) {
            {
                var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_c1, _c5, _c9, _c13);
                (@:checkr _s ?? throw "null pointer dereference")._p1 = @:tmpset0 __tmp__._0;
                (@:checkr _s ?? throw "null pointer dereference")._p5 = @:tmpset0 __tmp__._1;
                (@:checkr _s ?? throw "null pointer dereference")._p9 = @:tmpset0 __tmp__._2;
                (@:checkr _s ?? throw "null pointer dereference")._p13 = @:tmpset0 __tmp__._3;
            };
            {
                var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_c2, _c6, _c10, _c14);
                (@:checkr _s ?? throw "null pointer dereference")._p2 = @:tmpset0 __tmp__._0;
                (@:checkr _s ?? throw "null pointer dereference")._p6 = @:tmpset0 __tmp__._1;
                (@:checkr _s ?? throw "null pointer dereference")._p10 = @:tmpset0 __tmp__._2;
                (@:checkr _s ?? throw "null pointer dereference")._p14 = @:tmpset0 __tmp__._3;
            };
            {
                var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_c3, _c7, _c11, _c15);
                (@:checkr _s ?? throw "null pointer dereference")._p3 = @:tmpset0 __tmp__._0;
                (@:checkr _s ?? throw "null pointer dereference")._p7 = @:tmpset0 __tmp__._1;
                (@:checkr _s ?? throw "null pointer dereference")._p11 = @:tmpset0 __tmp__._2;
                (@:checkr _s ?? throw "null pointer dereference")._p15 = @:tmpset0 __tmp__._3;
            };
            (@:checkr _s ?? throw "null pointer dereference")._precompDone = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L291"
        while ((((_src.length) >= (64 : go.GoInt) : Bool) && ((_dst.length) >= (64 : go.GoInt) : Bool) : Bool)) {
            var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_c0, _c4, _c8, (@:checkr _s ?? throw "null pointer dereference")._counter), _fcr0:go.GoUInt32 = __tmp__._0, _fcr4:go.GoUInt32 = __tmp__._1, _fcr8:go.GoUInt32 = __tmp__._2, _fcr12:go.GoUInt32 = __tmp__._3;
            var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_fcr0, (@:checkr _s ?? throw "null pointer dereference")._p5, (@:checkr _s ?? throw "null pointer dereference")._p10, (@:checkr _s ?? throw "null pointer dereference")._p15), _x0:go.GoUInt32 = __tmp__._0, _x5:go.GoUInt32 = __tmp__._1, _x10:go.GoUInt32 = __tmp__._2, _x15:go.GoUInt32 = __tmp__._3;
            var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound((@:checkr _s ?? throw "null pointer dereference")._p1, (@:checkr _s ?? throw "null pointer dereference")._p6, (@:checkr _s ?? throw "null pointer dereference")._p11, _fcr12), _x1:go.GoUInt32 = __tmp__._0, _x6:go.GoUInt32 = __tmp__._1, _x11:go.GoUInt32 = __tmp__._2, _x12:go.GoUInt32 = __tmp__._3;
            var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound((@:checkr _s ?? throw "null pointer dereference")._p2, (@:checkr _s ?? throw "null pointer dereference")._p7, _fcr8, (@:checkr _s ?? throw "null pointer dereference")._p13), _x2:go.GoUInt32 = __tmp__._0, _x7:go.GoUInt32 = __tmp__._1, _x8:go.GoUInt32 = __tmp__._2, _x13:go.GoUInt32 = __tmp__._3;
            var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound((@:checkr _s ?? throw "null pointer dereference")._p3, _fcr4, (@:checkr _s ?? throw "null pointer dereference")._p9, (@:checkr _s ?? throw "null pointer dereference")._p14), _x3:go.GoUInt32 = __tmp__._0, _x4:go.GoUInt32 = __tmp__._1, _x9:go.GoUInt32 = __tmp__._2, _x14:go.GoUInt32 = __tmp__._3;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L302"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (9 : go.GoInt) : Bool)) {
                    {
                        var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_x0, _x4, _x8, _x12);
                        _x0 = @:tmpset0 __tmp__._0;
                        _x4 = @:tmpset0 __tmp__._1;
                        _x8 = @:tmpset0 __tmp__._2;
                        _x12 = @:tmpset0 __tmp__._3;
                    };
{
                        var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_x1, _x5, _x9, _x13);
                        _x1 = @:tmpset0 __tmp__._0;
                        _x5 = @:tmpset0 __tmp__._1;
                        _x9 = @:tmpset0 __tmp__._2;
                        _x13 = @:tmpset0 __tmp__._3;
                    };
{
                        var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_x2, _x6, _x10, _x14);
                        _x2 = @:tmpset0 __tmp__._0;
                        _x6 = @:tmpset0 __tmp__._1;
                        _x10 = @:tmpset0 __tmp__._2;
                        _x14 = @:tmpset0 __tmp__._3;
                    };
{
                        var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_x3, _x7, _x11, _x15);
                        _x3 = @:tmpset0 __tmp__._0;
                        _x7 = @:tmpset0 __tmp__._1;
                        _x11 = @:tmpset0 __tmp__._2;
                        _x15 = @:tmpset0 __tmp__._3;
                    };
{
                        var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_x0, _x5, _x10, _x15);
                        _x0 = @:tmpset0 __tmp__._0;
                        _x5 = @:tmpset0 __tmp__._1;
                        _x10 = @:tmpset0 __tmp__._2;
                        _x15 = @:tmpset0 __tmp__._3;
                    };
{
                        var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_x1, _x6, _x11, _x12);
                        _x1 = @:tmpset0 __tmp__._0;
                        _x6 = @:tmpset0 __tmp__._1;
                        _x11 = @:tmpset0 __tmp__._2;
                        _x12 = @:tmpset0 __tmp__._3;
                    };
{
                        var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_x2, _x7, _x8, _x13);
                        _x2 = @:tmpset0 __tmp__._0;
                        _x7 = @:tmpset0 __tmp__._1;
                        _x8 = @:tmpset0 __tmp__._2;
                        _x13 = @:tmpset0 __tmp__._3;
                    };
{
                        var __tmp__ = _internal.golangdotorg.x.crypto.chacha20.Chacha20__quarterround._quarterRound(_x3, _x4, _x9, _x14);
                        _x3 = @:tmpset0 __tmp__._0;
                        _x4 = @:tmpset0 __tmp__._1;
                        _x9 = @:tmpset0 __tmp__._2;
                        _x14 = @:tmpset0 __tmp__._3;
                    };
                    _i++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L318"
            _internal.golangdotorg.x.crypto.chacha20.Chacha20__addxor._addXor((_dst.__slice__((0 : go.GoInt), (4 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__((0 : go.GoInt), (4 : go.GoInt)) : go.Slice<go.GoUInt8>), _x0, _c0);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L319"
            _internal.golangdotorg.x.crypto.chacha20.Chacha20__addxor._addXor((_dst.__slice__((4 : go.GoInt), (8 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__((4 : go.GoInt), (8 : go.GoInt)) : go.Slice<go.GoUInt8>), _x1, _c1);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L320"
            _internal.golangdotorg.x.crypto.chacha20.Chacha20__addxor._addXor((_dst.__slice__((8 : go.GoInt), (12 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__((8 : go.GoInt), (12 : go.GoInt)) : go.Slice<go.GoUInt8>), _x2, _c2);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L321"
            _internal.golangdotorg.x.crypto.chacha20.Chacha20__addxor._addXor((_dst.__slice__((12 : go.GoInt), (16 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__((12 : go.GoInt), (16 : go.GoInt)) : go.Slice<go.GoUInt8>), _x3, _c3);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L322"
            _internal.golangdotorg.x.crypto.chacha20.Chacha20__addxor._addXor((_dst.__slice__((16 : go.GoInt), (20 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__((16 : go.GoInt), (20 : go.GoInt)) : go.Slice<go.GoUInt8>), _x4, _c4);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L323"
            _internal.golangdotorg.x.crypto.chacha20.Chacha20__addxor._addXor((_dst.__slice__((20 : go.GoInt), (24 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__((20 : go.GoInt), (24 : go.GoInt)) : go.Slice<go.GoUInt8>), _x5, _c5);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L324"
            _internal.golangdotorg.x.crypto.chacha20.Chacha20__addxor._addXor((_dst.__slice__((24 : go.GoInt), (28 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__((24 : go.GoInt), (28 : go.GoInt)) : go.Slice<go.GoUInt8>), _x6, _c6);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L325"
            _internal.golangdotorg.x.crypto.chacha20.Chacha20__addxor._addXor((_dst.__slice__((28 : go.GoInt), (32 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__((28 : go.GoInt), (32 : go.GoInt)) : go.Slice<go.GoUInt8>), _x7, _c7);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L326"
            _internal.golangdotorg.x.crypto.chacha20.Chacha20__addxor._addXor((_dst.__slice__((32 : go.GoInt), (36 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__((32 : go.GoInt), (36 : go.GoInt)) : go.Slice<go.GoUInt8>), _x8, _c8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L327"
            _internal.golangdotorg.x.crypto.chacha20.Chacha20__addxor._addXor((_dst.__slice__((36 : go.GoInt), (40 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__((36 : go.GoInt), (40 : go.GoInt)) : go.Slice<go.GoUInt8>), _x9, _c9);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L328"
            _internal.golangdotorg.x.crypto.chacha20.Chacha20__addxor._addXor((_dst.__slice__((40 : go.GoInt), (44 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__((40 : go.GoInt), (44 : go.GoInt)) : go.Slice<go.GoUInt8>), _x10, _c10);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L329"
            _internal.golangdotorg.x.crypto.chacha20.Chacha20__addxor._addXor((_dst.__slice__((44 : go.GoInt), (48 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__((44 : go.GoInt), (48 : go.GoInt)) : go.Slice<go.GoUInt8>), _x11, _c11);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L330"
            _internal.golangdotorg.x.crypto.chacha20.Chacha20__addxor._addXor((_dst.__slice__((48 : go.GoInt), (52 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__((48 : go.GoInt), (52 : go.GoInt)) : go.Slice<go.GoUInt8>), _x12, (@:checkr _s ?? throw "null pointer dereference")._counter);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L331"
            _internal.golangdotorg.x.crypto.chacha20.Chacha20__addxor._addXor((_dst.__slice__((52 : go.GoInt), (56 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__((52 : go.GoInt), (56 : go.GoInt)) : go.Slice<go.GoUInt8>), _x13, _c13);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L332"
            _internal.golangdotorg.x.crypto.chacha20.Chacha20__addxor._addXor((_dst.__slice__((56 : go.GoInt), (60 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__((56 : go.GoInt), (60 : go.GoInt)) : go.Slice<go.GoUInt8>), _x14, _c14);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L333"
            _internal.golangdotorg.x.crypto.chacha20.Chacha20__addxor._addXor((_dst.__slice__((60 : go.GoInt), (64 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__((60 : go.GoInt), (64 : go.GoInt)) : go.Slice<go.GoUInt8>), _x15, _c15);
            (@:checkr _s ?? throw "null pointer dereference")._counter = ((@:checkr _s ?? throw "null pointer dereference")._counter + ((1u32 : go.GoUInt32)) : go.GoUInt32);
            {
                final __tmp__0 = (_src.__slice__((64 : go.GoInt)) : go.Slice<go.GoUInt8>);
                final __tmp__1 = (_dst.__slice__((64 : go.GoInt)) : go.Slice<go.GoUInt8>);
                _src = @:binopAssign __tmp__0;
                _dst = @:binopAssign __tmp__1;
            };
        };
    }
    @:keep
    @:tdfield
    static public function xORKeyStream( _s:go.Ref<_internal.golangdotorg.x.crypto.chacha20.Chacha20_cipher.Cipher>, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void {
        @:recv var _s:go.Ref<_internal.golangdotorg.x.crypto.chacha20.Chacha20_cipher.Cipher> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L185"
        if ((_src.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L186"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L188"
        if (((_dst.length) < (_src.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L189"
            throw new go.AnyInterface(("chacha20: output smaller than input" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        _dst = (_dst.__slice__(0, (_src.length)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L192"
        if (_internal.golangdotorg.x.crypto.internal.alias.Alias_inexactoverlap.inexactOverlap(_dst, _src)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L193"
            throw new go.AnyInterface(("chacha20: invalid buffer overlap" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L197"
        if ((@:checkr _s ?? throw "null pointer dereference")._len != ((0 : go.GoInt))) {
            var _keyStream = ((@:checkr _s ?? throw "null pointer dereference")._buf.__slice__(((64 : go.GoInt) - (@:checkr _s ?? throw "null pointer dereference")._len : go.GoInt)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L199"
            if (((_src.length) < (_keyStream.length) : Bool)) {
                _keyStream = (_keyStream.__slice__(0, (_src.length)) : go.Slice<go.GoUInt8>);
            };
            _src[((_keyStream.length) - (1 : go.GoInt) : go.GoInt)];
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L203"
            if (_keyStream != null) for (_i => _b in _keyStream) {
                _dst[(_i : go.GoInt)] = (_src[(_i : go.GoInt)] ^ _b : go.GoUInt8);
            };
            (@:checkr _s ?? throw "null pointer dereference")._len = ((@:checkr _s ?? throw "null pointer dereference")._len - ((_keyStream.length)) : go.GoInt);
            {
                final __tmp__0 = (_dst.__slice__((_keyStream.length)) : go.Slice<go.GoUInt8>);
                final __tmp__1 = (_src.__slice__((_keyStream.length)) : go.Slice<go.GoUInt8>);
                _dst = @:binopAssign __tmp__0;
                _src = @:binopAssign __tmp__1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L209"
        if ((_src.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L210"
            return;
        };
        var _numBlocks = (((((_src.length : go.GoUInt64) + (64i64 : go.GoUInt64) : go.GoUInt64) - (1i64 : go.GoUInt64) : go.GoUInt64)) / (64i64 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L217"
        if (((@:checkr _s ?? throw "null pointer dereference")._overflow || ((((@:checkr _s ?? throw "null pointer dereference")._counter : go.GoUInt64) + _numBlocks : go.GoUInt64) > (4294967296i64 : go.GoUInt64) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L218"
            throw new go.AnyInterface(("chacha20: counter overflow" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        } else if ((((@:checkr _s ?? throw "null pointer dereference")._counter : go.GoUInt64) + _numBlocks : go.GoUInt64) == ((4294967296i64 : go.GoUInt64))) {
            (@:checkr _s ?? throw "null pointer dereference")._overflow = true;
        };
        var _full = ((_src.length) - ((_src.length) % (64 : go.GoInt) : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L228"
        if ((_full > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L229"
            _s._xorKeyStreamBlocks((_dst.__slice__(0, _full) : go.Slice<go.GoUInt8>), (_src.__slice__(0, _full) : go.Slice<go.GoUInt8>));
        };
        {
            final __tmp__0 = (_dst.__slice__(_full) : go.Slice<go.GoUInt8>);
            final __tmp__1 = (_src.__slice__(_full) : go.Slice<go.GoUInt8>);
            _dst = @:binopAssign __tmp__0;
            _src = @:binopAssign __tmp__1;
        };
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L236"
        if (((((@:checkr _s ?? throw "null pointer dereference")._counter : go.GoUInt64) + (1i64 : go.GoUInt64) : go.GoUInt64) > (4294967296i64 : go.GoUInt64) : Bool)) {
            (@:checkr _s ?? throw "null pointer dereference")._buf = (new go.GoArray<go.GoUInt8>(64, 64, ...[]).__setNumber32__() : go.GoArray<go.GoUInt8>)?.__copy__();
            var _numBlocks = (((((_src.length) + (64 : go.GoInt) : go.GoInt) - (1 : go.GoInt) : go.GoInt)) / (64 : go.GoInt) : go.GoInt);
            var _buf = ((@:checkr _s ?? throw "null pointer dereference")._buf.__slice__(((64 : go.GoInt) - (_numBlocks * (64 : go.GoInt) : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L240"
            _buf.__copyTo__(_src);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L241"
            _s._xorKeyStreamBlocksGeneric(_buf, _buf);
            (@:checkr _s ?? throw "null pointer dereference")._len = ((_buf.length) - _dst.__copyTo__(_buf) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L243"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L248"
        if (((_src.length) > (0 : go.GoInt) : Bool)) {
            (@:checkr _s ?? throw "null pointer dereference")._buf = (new go.GoArray<go.GoUInt8>(64, 64, ...[]).__setNumber32__() : go.GoArray<go.GoUInt8>)?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L250"
            ((@:checkr _s ?? throw "null pointer dereference")._buf.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_src);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L251"
            _s._xorKeyStreamBlocks(((@:checkr _s ?? throw "null pointer dereference")._buf.__slice__(0) : go.Slice<go.GoUInt8>), ((@:checkr _s ?? throw "null pointer dereference")._buf.__slice__(0) : go.Slice<go.GoUInt8>));
            (@:checkr _s ?? throw "null pointer dereference")._len = ((64 : go.GoInt) - _dst.__copyTo__(((@:checkr _s ?? throw "null pointer dereference")._buf.__slice__(0) : go.Slice<go.GoUInt8>)) : go.GoInt);
        };
    }
    @:keep
    @:tdfield
    static public function setCounter( _s:go.Ref<_internal.golangdotorg.x.crypto.chacha20.Chacha20_cipher.Cipher>, _counter:go.GoUInt32):Void {
        @:recv var _s:go.Ref<_internal.golangdotorg.x.crypto.chacha20.Chacha20_cipher.Cipher> = _s;
        var _outputCounter = ((@:checkr _s ?? throw "null pointer dereference")._counter - (((@:checkr _s ?? throw "null pointer dereference")._len : go.GoUInt32) / (64u32 : go.GoUInt32) : go.GoUInt32) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L158"
        if (((@:checkr _s ?? throw "null pointer dereference")._overflow || (_counter < _outputCounter : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L159"
            throw new go.AnyInterface(("chacha20: SetCounter attempted to rollback counter" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20/chacha_generic.go#L166"
        if ((_counter < (@:checkr _s ?? throw "null pointer dereference")._counter : Bool)) {
            (@:checkr _s ?? throw "null pointer dereference")._len = ((((@:checkr _s ?? throw "null pointer dereference")._counter - _counter : go.GoUInt32) : go.GoInt) * (64 : go.GoInt) : go.GoInt);
        } else {
            (@:checkr _s ?? throw "null pointer dereference")._counter = _counter;
            (@:checkr _s ?? throw "null pointer dereference")._len = (0 : go.GoInt);
        };
    }
}
