package _internal.golangdotorg.x.crypto.internal.poly1305;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
function _finalize(_out:go.Ref<go.GoArray<go.GoUInt8>>, _h:go.Ref<go.GoArray<go.GoUInt64>>, _s:go.Ref<go.GoArray<go.GoUInt64>>):Void {
        var __tv0 = (_h[(0 : go.GoInt)] : go.GoUInt64), __tv1 = (_h[(1 : go.GoInt)] : go.GoUInt64), __tv2 = (_h[(2 : go.GoInt)] : go.GoUInt64);
var _h2 = __tv2, _h1 = __tv1, _h0 = __tv0;
        var __tmp__ = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__bitssub64._bitsSub64(_h0, (-5i64 : go.GoUInt64), (0i64 : go.GoUInt64)), _hMinusP0:go.GoUInt64 = __tmp__._0, _b:go.GoUInt64 = __tmp__._1;
        var __tmp__ = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__bitssub64._bitsSub64(_h1, (-1i64 : go.GoUInt64), _b), _hMinusP1:go.GoUInt64 = __tmp__._0, _b:go.GoUInt64 = __tmp__._1;
        {
            var __tmp__ = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__bitssub64._bitsSub64(_h2, (3i64 : go.GoUInt64), _b);
            _b = @:tmpset0 __tmp__._1;
        };
        _h0 = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__select64._select64(_b, _h0, _hMinusP0);
        _h1 = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__select64._select64(_b, _h1, _hMinusP1);
        var __tmp__ = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__bitsadd64._bitsAdd64(_h0, _s[(0 : go.GoInt)], (0i64 : go.GoUInt64)), _h0:go.GoUInt64 = __tmp__._0, _c:go.GoUInt64 = __tmp__._1;
        {
            var __tmp__ = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__bitsadd64._bitsAdd64(_h1, _s[(1 : go.GoInt)], _c);
            _h1 = @:tmpset0 __tmp__._0;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L307"
        go._internal.encoding.binary.Binary_littleendian.littleEndian.putUint64((_out.__slice__((0 : go.GoInt), (8 : go.GoInt)) : go.Slice<go.GoUInt8>), _h0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L308"
        go._internal.encoding.binary.Binary_littleendian.littleEndian.putUint64((_out.__slice__((8 : go.GoInt), (16 : go.GoInt)) : go.Slice<go.GoUInt8>), _h1);
    }
