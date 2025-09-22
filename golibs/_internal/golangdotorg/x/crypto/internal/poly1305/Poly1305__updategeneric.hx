package _internal.golangdotorg.x.crypto.internal.poly1305;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
function _updateGeneric(_state:go.Ref<_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_macstate.T_macState>, _msg:go.Slice<go.GoUInt8>):Void {
        var __tv0 = ((@:checkr _state ?? throw "null pointer dereference")._h[(0 : go.GoInt)] : go.GoUInt64), __tv1 = ((@:checkr _state ?? throw "null pointer dereference")._h[(1 : go.GoInt)] : go.GoUInt64), __tv2 = ((@:checkr _state ?? throw "null pointer dereference")._h[(2 : go.GoInt)] : go.GoUInt64);
var _h2 = __tv2, _h1 = __tv1, _h0 = __tv0;
        var __tv0 = ((@:checkr _state ?? throw "null pointer dereference")._r[(0 : go.GoInt)] : go.GoUInt64), __tv1 = ((@:checkr _state ?? throw "null pointer dereference")._r[(1 : go.GoInt)] : go.GoUInt64);
var _r1 = __tv1, _r0 = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L147"
        while (((_msg.length) > (0 : go.GoInt) : Bool)) {
            var _c:go.GoUInt64 = (0 : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L157"
            if (((_msg.length) >= (16 : go.GoInt) : Bool)) {
                {
                    var __tmp__ = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__bitsadd64._bitsAdd64(_h0, go._internal.encoding.binary.Binary_littleendian.littleEndian.uint64((_msg.__slice__((0 : go.GoInt), (8 : go.GoInt)) : go.Slice<go.GoUInt8>)), (0i64 : go.GoUInt64));
                    _h0 = @:tmpset0 __tmp__._0;
                    _c = @:tmpset0 __tmp__._1;
                };
                {
                    var __tmp__ = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__bitsadd64._bitsAdd64(_h1, go._internal.encoding.binary.Binary_littleendian.littleEndian.uint64((_msg.__slice__((8 : go.GoInt), (16 : go.GoInt)) : go.Slice<go.GoUInt8>)), _c);
                    _h1 = @:tmpset0 __tmp__._0;
                    _c = @:tmpset0 __tmp__._1;
                };
                _h2 = (_h2 + ((_c + (1i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
                _msg = (_msg.__slice__((16 : go.GoInt)) : go.Slice<go.GoUInt8>);
            } else {
                var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(16, 16).__setNumber32__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L165"
                (_buf.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_msg);
                _buf[(_msg.length : go.GoInt)] = (1 : go.GoUInt8);
                {
                    var __tmp__ = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__bitsadd64._bitsAdd64(_h0, go._internal.encoding.binary.Binary_littleendian.littleEndian.uint64((_buf.__slice__((0 : go.GoInt), (8 : go.GoInt)) : go.Slice<go.GoUInt8>)), (0i64 : go.GoUInt64));
                    _h0 = @:tmpset0 __tmp__._0;
                    _c = @:tmpset0 __tmp__._1;
                };
                {
                    var __tmp__ = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__bitsadd64._bitsAdd64(_h1, go._internal.encoding.binary.Binary_littleendian.littleEndian.uint64((_buf.__slice__((8 : go.GoInt), (16 : go.GoInt)) : go.Slice<go.GoUInt8>)), _c);
                    _h1 = @:tmpset0 __tmp__._0;
                    _c = @:tmpset0 __tmp__._1;
                };
                _h2 = (_h2 + (_c) : go.GoUInt64);
                _msg = (null : go.Slice<go.GoUInt8>);
            };
            var _h0r0 = (_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__mul64._mul64(_h0, _r0)?.__copy__() : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_uint128.T_uint128);
            var _h1r0 = (_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__mul64._mul64(_h1, _r0)?.__copy__() : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_uint128.T_uint128);
            var _h2r0 = (_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__mul64._mul64(_h2, _r0)?.__copy__() : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_uint128.T_uint128);
            var _h0r1 = (_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__mul64._mul64(_h0, _r1)?.__copy__() : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_uint128.T_uint128);
            var _h1r1 = (_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__mul64._mul64(_h1, _r1)?.__copy__() : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_uint128.T_uint128);
            var _h2r1 = (_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__mul64._mul64(_h2, _r1)?.__copy__() : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_uint128.T_uint128);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L209"
            if (_h2r0._hi != ((0i64 : go.GoUInt64))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L210"
                throw new go.AnyInterface(("poly1305: unexpected overflow" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L212"
            if (_h2r1._hi != ((0i64 : go.GoUInt64))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L213"
                throw new go.AnyInterface(("poly1305: unexpected overflow" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            var _m0 = (_h0r0?.__copy__() : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_uint128.T_uint128);
            var _m1 = (_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__add128._add128(_h1r0?.__copy__(), _h0r1?.__copy__())?.__copy__() : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_uint128.T_uint128);
            var _m2 = (_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__add128._add128(_h2r0?.__copy__(), _h1r1?.__copy__())?.__copy__() : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_uint128.T_uint128);
            var _m3 = (_h2r1?.__copy__() : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_uint128.T_uint128);
            var _t0 = (_m0._lo : go.GoUInt64);
            var __tmp__ = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__bitsadd64._bitsAdd64(_m1._lo, _m0._hi, (0i64 : go.GoUInt64)), _t1:go.GoUInt64 = __tmp__._0, _c:go.GoUInt64 = __tmp__._1;
            var __tmp__ = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__bitsadd64._bitsAdd64(_m2._lo, _m1._hi, _c), _t2:go.GoUInt64 = __tmp__._0, _c:go.GoUInt64 = __tmp__._1;
            var __tmp__ = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__bitsadd64._bitsAdd64(_m3._lo, _m2._hi, _c), _t3:go.GoUInt64 = __tmp__._0, __0:go.GoUInt64 = __tmp__._1;
            {
                final __tmp__0 = _t0;
                final __tmp__1 = _t1;
                final __tmp__2 = (_t2 & (3i64 : go.GoUInt64) : go.GoUInt64);
                _h0 = @:binopAssign __tmp__0;
                _h1 = @:binopAssign __tmp__1;
                _h2 = @:binopAssign __tmp__2;
            };
            var _cc = (new _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_uint128.T_uint128((_t2 & (-4i64 : go.GoUInt64) : go.GoUInt64), _t3) : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_uint128.T_uint128);
            {
                var __tmp__ = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__bitsadd64._bitsAdd64(_h0, _cc._lo, (0i64 : go.GoUInt64));
                _h0 = @:tmpset0 __tmp__._0;
                _c = @:tmpset0 __tmp__._1;
            };
            {
                var __tmp__ = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__bitsadd64._bitsAdd64(_h1, _cc._hi, _c);
                _h1 = @:tmpset0 __tmp__._0;
                _c = @:tmpset0 __tmp__._1;
            };
            _h2 = (_h2 + (_c) : go.GoUInt64);
            _cc = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__shiftrightby2._shiftRightBy2(_cc?.__copy__())?.__copy__();
            {
                var __tmp__ = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__bitsadd64._bitsAdd64(_h0, _cc._lo, (0i64 : go.GoUInt64));
                _h0 = @:tmpset0 __tmp__._0;
                _c = @:tmpset0 __tmp__._1;
            };
            {
                var __tmp__ = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__bitsadd64._bitsAdd64(_h1, _cc._hi, _c);
                _h1 = @:tmpset0 __tmp__._0;
                _c = @:tmpset0 __tmp__._1;
            };
            _h2 = (_h2 + (_c) : go.GoUInt64);
        };
        {
            final __tmp__0 = _h0;
            final __tmp__1 = _h1;
            final __tmp__2 = _h2;
            final __tmp__3 = (@:checkr _state ?? throw "null pointer dereference")._h;
            final __tmp__4 = (0 : go.GoInt);
            final __tmp__5 = (@:checkr _state ?? throw "null pointer dereference")._h;
            final __tmp__6 = (1 : go.GoInt);
            final __tmp__7 = (@:checkr _state ?? throw "null pointer dereference")._h;
            final __tmp__8 = (2 : go.GoInt);
            __tmp__3[__tmp__4] = @:binopAssign __tmp__0;
            __tmp__5[__tmp__6] = @:binopAssign __tmp__1;
            __tmp__7[__tmp__8] = @:binopAssign __tmp__2;
        };
    }
