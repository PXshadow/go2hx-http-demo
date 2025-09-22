package _internal.golangdotorg.x.crypto.internal.poly1305;
import go._internal.math.bits.Bits;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
function _add128(_a:_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_uint128.T_uint128, _b:_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_uint128.T_uint128):_internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_uint128.T_uint128 {
        var __tmp__ = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__bitsadd64._bitsAdd64(_a._lo, _b._lo, (0i64 : go.GoUInt64)), _lo:go.GoUInt64 = __tmp__._0, _c:go.GoUInt64 = __tmp__._1;
        var __tmp__ = _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305__bitsadd64._bitsAdd64(_a._hi, _b._hi, _c), _hi:go.GoUInt64 = __tmp__._0, _c:go.GoUInt64 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L124"
        if (_c != ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L125"
            throw new go.AnyInterface(("poly1305: unexpected overflow" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/internal/poly1305/sum_generic.go#L127"
        return (new _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_uint128.T_uint128(_lo, _hi) : _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305_t_uint128.T_uint128);
    }
