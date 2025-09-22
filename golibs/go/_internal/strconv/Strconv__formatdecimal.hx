package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _formatDecimal(_d:go.Ref<go._internal.strconv.Strconv_t_decimalslice.T_decimalSlice>, _m:go.GoUInt64, _trunc:Bool, _roundUp:Bool, _prec:go.GoInt):Void {
        var _max = (go._internal.strconv.Strconv__uint64pow10._uint64pow10[(_prec : go.GoInt)] : go.GoUInt64);
        var _trimmed = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L170"
        while ((_m >= _max : Bool)) {
            var __tv0 = (_m / (10i64 : go.GoUInt64) : go.GoUInt64), __tv1 = (_m % (10i64 : go.GoUInt64) : go.GoUInt64);
var _b = __tv1, _a = __tv0;
            _m = _a;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L173"
            _trimmed++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L174"
            if ((_b > (5i64 : go.GoUInt64) : Bool)) {
                _roundUp = true;
            } else if ((_b < (5i64 : go.GoUInt64) : Bool)) {
                _roundUp = false;
            } else {
                _roundUp = (_trunc || ((_m & (1i64 : go.GoUInt64) : go.GoUInt64) == (1i64 : go.GoUInt64)) : Bool);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L183"
            if (_b != ((0i64 : go.GoUInt64))) {
                _trunc = true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L187"
        if (_roundUp) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L188"
            _m++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L190"
        if ((_m >= _max : Bool)) {
            _m = (_m / ((10i64 : go.GoUInt64)) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L193"
            _trimmed++;
        };
        var _n = (_prec : go.GoUInt);
        (@:checkr _d ?? throw "null pointer dereference")._nd = _prec;
        var _v = (_m : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L199"
        while ((_v >= (100i64 : go.GoUInt64) : Bool)) {
            var _v1:go.GoUInt64 = (0 : go.GoUInt64), _v2:go.GoUInt64 = (0 : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L201"
            if ((_v >> (32i64 : go.GoUInt64) : go.GoUInt64) == ((0i64 : go.GoUInt64))) {
                {
                    final __tmp__0 = (((_v : go.GoUInt32) / (100u32 : go.GoUInt32) : go.GoUInt32) : go.GoUInt64);
                    final __tmp__1 = (((_v : go.GoUInt32) % (100u32 : go.GoUInt32) : go.GoUInt32) : go.GoUInt64);
                    _v1 = @:binopAssign __tmp__0;
                    _v2 = @:binopAssign __tmp__1;
                };
            } else {
                {
                    final __tmp__0 = (_v / (100i64 : go.GoUInt64) : go.GoUInt64);
                    final __tmp__1 = (_v % (100i64 : go.GoUInt64) : go.GoUInt64);
                    _v1 = @:binopAssign __tmp__0;
                    _v2 = @:binopAssign __tmp__1;
                };
            };
            _n = (_n - ((2u32 : go.GoUInt)) : go.GoUInt);
            (@:checkr _d ?? throw "null pointer dereference")._d[((_n + (1u32 : go.GoUInt) : go.GoUInt) : go.GoInt)] = ("00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899" : go.GoString)[((((2i64 : go.GoUInt64) * _v2 : go.GoUInt64) + (1i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt)];
            (@:checkr _d ?? throw "null pointer dereference")._d[((_n + (0u32 : go.GoUInt) : go.GoUInt) : go.GoInt)] = ("00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899" : go.GoString)[((((2i64 : go.GoUInt64) * _v2 : go.GoUInt64) + (0i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt)];
            _v = _v1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L211"
        if ((_v > (0i64 : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L212"
            _n--;
            (@:checkr _d ?? throw "null pointer dereference")._d[(_n : go.GoInt)] = ("00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899" : go.GoString)[((((2i64 : go.GoUInt64) * _v : go.GoUInt64) + (1i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt)];
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L215"
        if ((_v >= (10i64 : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L216"
            _n--;
            (@:checkr _d ?? throw "null pointer dereference")._d[(_n : go.GoInt)] = ("00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899" : go.GoString)[(((2i64 : go.GoUInt64) * _v : go.GoUInt64) : go.GoInt)];
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L219"
        while ((@:checkr _d ?? throw "null pointer dereference")._d[((@:checkr _d ?? throw "null pointer dereference")._nd - (1 : go.GoInt) : go.GoInt)] == ((48 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L220"
            (@:checkr _d ?? throw "null pointer dereference")._nd--;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L221"
            _trimmed++;
        };
        (@:checkr _d ?? throw "null pointer dereference")._dp = ((@:checkr _d ?? throw "null pointer dereference")._nd + _trimmed : go.GoInt);
    }
