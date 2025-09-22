package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _ryuDigits(_d:go.Ref<go._internal.strconv.Strconv_t_decimalslice.T_decimalSlice>, _lower:go.GoUInt64, _central:go.GoUInt64, _upper:go.GoUInt64, _c0:Bool, _cup:Bool):Void {
        var __tmp__ = go._internal.strconv.Strconv__divmod1e9._divmod1e9(_lower), _lhi:go.GoUInt32 = __tmp__._0, _llo:go.GoUInt32 = __tmp__._1;
        var __tmp__ = go._internal.strconv.Strconv__divmod1e9._divmod1e9(_central), _chi:go.GoUInt32 = __tmp__._0, _clo:go.GoUInt32 = __tmp__._1;
        var __tmp__ = go._internal.strconv.Strconv__divmod1e9._divmod1e9(_upper), _uhi:go.GoUInt32 = __tmp__._0, _ulo:go.GoUInt32 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L371"
        if (_uhi == ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L373"
            go._internal.strconv.Strconv__ryudigits32._ryuDigits32(_d, _llo, _clo, _ulo, _c0, _cup, (8 : go.GoInt));
        } else if ((_lhi < _uhi : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L376"
            if (_llo != ((0u32 : go.GoUInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L377"
                _lhi++;
            };
            _c0 = (_c0 && (_clo == (0u32 : go.GoUInt32)) : Bool);
            _cup = (((_clo > (500000000u32 : go.GoUInt32) : Bool)) || (((_clo == (500000000u32 : go.GoUInt32)) && _cup : Bool)) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L381"
            go._internal.strconv.Strconv__ryudigits32._ryuDigits32(_d, _lhi, _chi, _uhi, _c0, _cup, (8 : go.GoInt));
            (@:checkr _d ?? throw "null pointer dereference")._dp = ((@:checkr _d ?? throw "null pointer dereference")._dp + ((9 : go.GoInt)) : go.GoInt);
        } else {
            (@:checkr _d ?? throw "null pointer dereference")._nd = (0 : go.GoInt);
            var _n = ((9u32 : go.GoUInt) : go.GoUInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L387"
            {
                var _v = (_chi : go.GoUInt32);
                while ((_v > (0u32 : go.GoUInt32) : Bool)) {
                    var __tv0 = (_v / (10u32 : go.GoUInt32) : go.GoUInt32), __tv1 = (_v % (10u32 : go.GoUInt32) : go.GoUInt32);
var _v2 = __tv1, _v1 = __tv0;
                    _v = _v1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L390"
                    _n--;
                    (@:checkr _d ?? throw "null pointer dereference")._d[(_n : go.GoInt)] = ((_v2 + (48u32 : go.GoUInt32) : go.GoUInt32) : go.GoUInt8);
                };
            };
            (@:checkr _d ?? throw "null pointer dereference")._d = ((@:checkr _d ?? throw "null pointer dereference")._d.__slice__(_n) : go.Slice<go.GoUInt8>);
            (@:checkr _d ?? throw "null pointer dereference")._nd = (((9u32 : go.GoUInt) - _n : go.GoUInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L396"
            go._internal.strconv.Strconv__ryudigits32._ryuDigits32(_d, _llo, _clo, _ulo, _c0, _cup, ((@:checkr _d ?? throw "null pointer dereference")._nd + (8 : go.GoInt) : go.GoInt));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L400"
        while ((((@:checkr _d ?? throw "null pointer dereference")._nd > (0 : go.GoInt) : Bool) && ((@:checkr _d ?? throw "null pointer dereference")._d[((@:checkr _d ?? throw "null pointer dereference")._nd - (1 : go.GoInt) : go.GoInt)] == (48 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L401"
            (@:checkr _d ?? throw "null pointer dereference")._nd--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L404"
        while ((((@:checkr _d ?? throw "null pointer dereference")._nd > (0 : go.GoInt) : Bool) && ((@:checkr _d ?? throw "null pointer dereference")._d[(0 : go.GoInt)] == (48 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L405"
            (@:checkr _d ?? throw "null pointer dereference")._nd--;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L406"
            (@:checkr _d ?? throw "null pointer dereference")._dp--;
            (@:checkr _d ?? throw "null pointer dereference")._d = ((@:checkr _d ?? throw "null pointer dereference")._d.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
    }
