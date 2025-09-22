package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _ryuDigits32(_d:go.Ref<go._internal.strconv.Strconv_t_decimalslice.T_decimalSlice>, _lower:go.GoUInt32, _central:go.GoUInt32, _upper:go.GoUInt32, _c0:Bool, _cup:Bool, _endindex:go.GoInt):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L414"
        if (_upper == ((0u32 : go.GoUInt32))) {
            (@:checkr _d ?? throw "null pointer dereference")._dp = (_endindex + (1 : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L416"
            return;
        };
        var _trimmed = (0 : go.GoInt);
        var _cNextDigit = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L422"
        while ((_upper > (0u32 : go.GoUInt32) : Bool)) {
            var _l = (((_lower + (9u32 : go.GoUInt32) : go.GoUInt32)) / (10u32 : go.GoUInt32) : go.GoUInt32);
            var __tv0 = (_central / (10u32 : go.GoUInt32) : go.GoUInt32), __tv1 = (_central % (10u32 : go.GoUInt32) : go.GoUInt32);
var _cdigit = __tv1, _c = __tv0;
            var _u = (_upper / (10u32 : go.GoUInt32) : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L431"
            if ((_l > _u : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L434"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L445"
            if (((_l == (_c + (1u32 : go.GoUInt32) : go.GoUInt32)) && (_c < _u : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L446"
                _c++;
                _cdigit = (0u32 : go.GoUInt32);
                _cup = false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L450"
            _trimmed++;
            _c0 = (_c0 && (_cNextDigit == (0 : go.GoInt)) : Bool);
            _cNextDigit = (_cdigit : go.GoInt);
            {
                final __tmp__0 = _l;
                final __tmp__1 = _c;
                final __tmp__2 = _u;
                _lower = @:binopAssign __tmp__0;
                _central = @:binopAssign __tmp__1;
                _upper = @:binopAssign __tmp__2;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L457"
        if ((_trimmed > (0 : go.GoInt) : Bool)) {
            _cup = (((_cNextDigit > (5 : go.GoInt) : Bool) || (((_cNextDigit == (5 : go.GoInt)) && !_c0 : Bool)) : Bool) || (((_cNextDigit == ((5 : go.GoInt)) && _c0 : Bool) && ((_central & (1u32 : go.GoUInt32) : go.GoUInt32) == (1u32 : go.GoUInt32)) : Bool)) : Bool);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L462"
        if (((_central < _upper : Bool) && _cup : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L463"
            _central++;
        };
        _endindex = (_endindex - (_trimmed) : go.GoInt);
        var _v = (_central : go.GoUInt32);
        var _n = (_endindex : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L469"
        while ((_n > (@:checkr _d ?? throw "null pointer dereference")._nd : Bool)) {
            var __tv0 = (_v / (100u32 : go.GoUInt32) : go.GoUInt32), __tv1 = (_v % (100u32 : go.GoUInt32) : go.GoUInt32);
var _v2 = __tv1, _v1 = __tv0;
            (@:checkr _d ?? throw "null pointer dereference")._d[(_n : go.GoInt)] = ("00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899" : go.GoString)[((((2u32 : go.GoUInt32) * _v2 : go.GoUInt32) + (1u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)];
            (@:checkr _d ?? throw "null pointer dereference")._d[(_n - (1 : go.GoInt) : go.GoInt)] = ("00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899" : go.GoString)[((((2u32 : go.GoUInt32) * _v2 : go.GoUInt32) + (0u32 : go.GoUInt32) : go.GoUInt32) : go.GoInt)];
            _n = (_n - ((2 : go.GoInt)) : go.GoInt);
            _v = _v1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L476"
        if (_n == ((@:checkr _d ?? throw "null pointer dereference")._nd)) {
            (@:checkr _d ?? throw "null pointer dereference")._d[(_n : go.GoInt)] = ((_v + (48u32 : go.GoUInt32) : go.GoUInt32) : go.GoUInt8);
        };
        (@:checkr _d ?? throw "null pointer dereference")._nd = (_endindex + (1 : go.GoInt) : go.GoInt);
        (@:checkr _d ?? throw "null pointer dereference")._dp = ((@:checkr _d ?? throw "null pointer dereference")._nd + _trimmed : go.GoInt);
    }
