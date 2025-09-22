package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _ryuFtoaFixed32(_d:go.Ref<go._internal.strconv.Strconv_t_decimalslice.T_decimalSlice>, _mant:go.GoUInt32, _exp:go.GoInt, _prec:go.GoInt):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L21"
        if ((_prec < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L22"
            throw new go.AnyInterface(("ryuFtoaFixed32 called with negative prec" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L24"
        if ((_prec > (9 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L25"
            throw new go.AnyInterface(("ryuFtoaFixed32 called with prec > 9" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L28"
        if (_mant == ((0u32 : go.GoUInt32))) {
            {
                final __tmp__0 = (0 : go.GoInt);
                final __tmp__1 = (0 : go.GoInt);
                (@:checkr _d ?? throw "null pointer dereference")._nd = @:binopAssign __tmp__0;
                (@:checkr _d ?? throw "null pointer dereference")._dp = @:binopAssign __tmp__1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L30"
            return;
        };
        var _e2 = (_exp : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L34"
        {
            var _b = (go._internal.math.bits.Bits_len32.len32(_mant) : go.GoInt);
            if ((_b < (25 : go.GoInt) : Bool)) {
                _mant = (_mant << ((((25 : go.GoInt) - _b : go.GoInt) : go.GoUInt)) : go.GoUInt32);
                _e2 = (_e2 + ((_b - (25 : go.GoInt) : go.GoInt)) : go.GoInt);
            };
        };
        var _q = ((-go._internal.strconv.Strconv__mulbylog2log10._mulByLog2Log10((_e2 + (24 : go.GoInt) : go.GoInt)) + _prec : go.GoInt) - (1 : go.GoInt) : go.GoInt);
        var _exact = ((_q <= (27 : go.GoInt) : Bool) && (_q >= (0 : go.GoInt) : Bool) : Bool);
        var __tmp__ = go._internal.strconv.Strconv__mult64bitpow10._mult64bitPow10(_mant, _e2, _q), _di:go.GoUInt32 = __tmp__._0, _dexp2:go.GoInt = __tmp__._1, _d0:Bool = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L52"
        if ((_dexp2 >= (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L53"
            throw new go.AnyInterface(("not enough significant bits after mult64bitPow10" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L59"
        if ((((_q < (0 : go.GoInt) : Bool) && (_q >= (-10 : go.GoInt) : Bool) : Bool) && go._internal.strconv.Strconv__divisiblebypower5._divisibleByPower5((_mant : go.GoUInt64), -_q) : Bool)) {
            _exact = true;
            _d0 = true;
        };
        var _extra = (-_dexp2 : go.GoUInt);
        var _extraMask = ((((1u32 : go.GoUInt32) << _extra : go.GoUInt32) - (1u32 : go.GoUInt32) : go.GoUInt32) : go.GoUInt32);
        var __tv0 = (_di >> _extra : go.GoUInt32), __tv1 = (_di & _extraMask : go.GoUInt32);
var _dfrac = __tv1, _di = __tv0;
        var _roundUp = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L69"
        if (_exact) {
            _roundUp = (((_dfrac > ((1u32 : go.GoUInt32) << ((_extra - (1u32 : go.GoUInt) : go.GoUInt)) : go.GoUInt32) : Bool) || (((_dfrac == ((1u32 : go.GoUInt32) << ((_extra - (1u32 : go.GoUInt) : go.GoUInt)) : go.GoUInt32)) && !_d0 : Bool)) : Bool) || (((_dfrac == (((1u32 : go.GoUInt32) << ((_extra - (1u32 : go.GoUInt) : go.GoUInt)) : go.GoUInt32)) && _d0 : Bool) && ((_di & (1u32 : go.GoUInt32) : go.GoUInt32) == (1u32 : go.GoUInt32)) : Bool)) : Bool);
        } else {
            _roundUp = (_dfrac >> ((_extra - (1u32 : go.GoUInt) : go.GoUInt)) : go.GoUInt32) == ((1u32 : go.GoUInt32));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L80"
        if (_dfrac != ((0u32 : go.GoUInt32))) {
            _d0 = false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L84"
        go._internal.strconv.Strconv__formatdecimal._formatDecimal(_d, (_di : go.GoUInt64), !_d0, _roundUp, _prec);
        (@:checkr _d ?? throw "null pointer dereference")._dp = ((@:checkr _d ?? throw "null pointer dereference")._dp - (_q) : go.GoInt);
    }
