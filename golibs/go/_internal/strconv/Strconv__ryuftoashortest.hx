package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _ryuFtoaShortest(_d:go.Ref<go._internal.strconv.Strconv_t_decimalslice.T_decimalSlice>, _mant:go.GoUInt64, _exp:go.GoInt, _flt:go.Ref<go._internal.strconv.Strconv_t_floatinfo.T_floatInfo>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L228"
        if (_mant == ((0i64 : go.GoUInt64))) {
            {
                final __tmp__0 = (0 : go.GoInt);
                final __tmp__1 = (0 : go.GoInt);
                (@:checkr _d ?? throw "null pointer dereference")._nd = @:binopAssign __tmp__0;
                (@:checkr _d ?? throw "null pointer dereference")._dp = @:binopAssign __tmp__1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L230"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L234"
        if (((_exp <= (0 : go.GoInt) : Bool) && (go._internal.math.bits.Bits_trailingzeros64.trailingZeros64(_mant) >= -_exp : Bool) : Bool)) {
            _mant = (_mant >> ((-_exp : go.GoUInt)) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L236"
            go._internal.strconv.Strconv__ryudigits._ryuDigits(_d, _mant, _mant, _mant, true, false);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L237"
            return;
        };
        var __tmp__ = go._internal.strconv.Strconv__computebounds._computeBounds(_mant, _exp, _flt), _ml:go.GoUInt64 = __tmp__._0, _mc:go.GoUInt64 = __tmp__._1, _mu:go.GoUInt64 = __tmp__._2, _e2:go.GoInt = __tmp__._3;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L240"
        if (_e2 == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L241"
            go._internal.strconv.Strconv__ryudigits._ryuDigits(_d, _ml, _mc, _mu, true, false);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L242"
            return;
        };
        var _q = (go._internal.strconv.Strconv__mulbylog2log10._mulByLog2Log10(-_e2) + (1 : go.GoInt) : go.GoInt);
        var _dl:go.GoUInt64 = (0 : go.GoUInt64), _dc:go.GoUInt64 = (0 : go.GoUInt64), _du:go.GoUInt64 = (0 : go.GoUInt64);
        var _dl0:Bool = false, _dc0:Bool = false, _du0:Bool = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L251"
        if (_flt == ((go.Go.setRef(go._internal.strconv.Strconv__float32info._float32info, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_t_floatinfodott_floatinfo.__type__godot_internaldotstrconvdotStrconv_t_floatinfodotT_floatInfo })) : go.Ref<go._internal.strconv.Strconv_t_floatinfo.T_floatInfo>))) {
            var _dl32:go.GoUInt32 = (0 : go.GoUInt32), _dc32:go.GoUInt32 = (0 : go.GoUInt32), _du32:go.GoUInt32 = (0 : go.GoUInt32);
            {
                var __tmp__ = go._internal.strconv.Strconv__mult64bitpow10._mult64bitPow10((_ml : go.GoUInt32), _e2, _q);
                _dl32 = @:tmpset0 __tmp__._0;
                _dl0 = @:tmpset0 __tmp__._2;
            };
            {
                var __tmp__ = go._internal.strconv.Strconv__mult64bitpow10._mult64bitPow10((_mc : go.GoUInt32), _e2, _q);
                _dc32 = @:tmpset0 __tmp__._0;
                _dc0 = @:tmpset0 __tmp__._2;
            };
            {
                var __tmp__ = go._internal.strconv.Strconv__mult64bitpow10._mult64bitPow10((_mu : go.GoUInt32), _e2, _q);
                _du32 = @:tmpset0 __tmp__._0;
                _e2 = @:tmpset0 __tmp__._1;
                _du0 = @:tmpset0 __tmp__._2;
            };
            {
                final __tmp__0 = (_dl32 : go.GoUInt64);
                final __tmp__1 = (_dc32 : go.GoUInt64);
                final __tmp__2 = (_du32 : go.GoUInt64);
                _dl = @:binopAssign __tmp__0;
                _dc = @:binopAssign __tmp__1;
                _du = @:binopAssign __tmp__2;
            };
        } else {
            {
                var __tmp__ = go._internal.strconv.Strconv__mult128bitpow10._mult128bitPow10(_ml, _e2, _q);
                _dl = @:tmpset0 __tmp__._0;
                _dl0 = @:tmpset0 __tmp__._2;
            };
            {
                var __tmp__ = go._internal.strconv.Strconv__mult128bitpow10._mult128bitPow10(_mc, _e2, _q);
                _dc = @:tmpset0 __tmp__._0;
                _dc0 = @:tmpset0 __tmp__._2;
            };
            {
                var __tmp__ = go._internal.strconv.Strconv__mult128bitpow10._mult128bitPow10(_mu, _e2, _q);
                _du = @:tmpset0 __tmp__._0;
                _e2 = @:tmpset0 __tmp__._1;
                _du0 = @:tmpset0 __tmp__._2;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L262"
        if ((_e2 >= (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L263"
            throw new go.AnyInterface(("not enough significant bits after mult128bitPow10" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L266"
        if ((_q > (55 : go.GoInt) : Bool)) {
            {
                final __tmp__0 = false;
                final __tmp__1 = false;
                final __tmp__2 = false;
                _dl0 = @:binopAssign __tmp__0;
                _dc0 = @:binopAssign __tmp__1;
                _du0 = @:binopAssign __tmp__2;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L270"
        if (((_q < (0 : go.GoInt) : Bool) && (_q >= (-24 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L273"
            if (go._internal.strconv.Strconv__divisiblebypower5._divisibleByPower5(_ml, -_q)) {
                _dl0 = true;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L276"
            if (go._internal.strconv.Strconv__divisiblebypower5._divisibleByPower5(_mc, -_q)) {
                _dc0 = true;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L279"
            if (go._internal.strconv.Strconv__divisiblebypower5._divisibleByPower5(_mu, -_q)) {
                _du0 = true;
            };
        };
        var _extra = (-_e2 : go.GoUInt);
        var _extraMask = ((((1i64 : go.GoUInt64) << _extra : go.GoUInt64) - (1i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var __tv0 = (_dl >> _extra : go.GoUInt64), __tv1 = (_dl & _extraMask : go.GoUInt64);
var _fracl = __tv1, _dl = __tv0;
        var __tv0 = (_dc >> _extra : go.GoUInt64), __tv1 = (_dc & _extraMask : go.GoUInt64);
var _fracc = __tv1, _dc = __tv0;
        var __tv0 = (_du >> _extra : go.GoUInt64), __tv1 = (_du & _extraMask : go.GoUInt64);
var _fracu = __tv1, _du = __tv0;
        var _uok = (!_du0 || (_fracu > (0i64 : go.GoUInt64) : Bool) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L296"
        if ((_du0 && (_fracu == (0i64 : go.GoUInt64)) : Bool)) {
            _uok = (_mant & (1i64 : go.GoUInt64) : go.GoUInt64) == ((0i64 : go.GoUInt64));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L299"
        if (!_uok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L300"
            _du--;
        };
        var _cup = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L305"
        if (_dc0) {
            _cup = ((_fracc > ((1i64 : go.GoUInt64) << ((_extra - (1u32 : go.GoUInt) : go.GoUInt)) : go.GoUInt64) : Bool) || (((_fracc == ((1i64 : go.GoUInt64) << ((_extra - (1u32 : go.GoUInt) : go.GoUInt)) : go.GoUInt64)) && ((_dc & (1i64 : go.GoUInt64) : go.GoUInt64) == (1i64 : go.GoUInt64)) : Bool)) : Bool);
        } else {
            _cup = (_fracc >> ((_extra - (1u32 : go.GoUInt) : go.GoUInt)) : go.GoUInt64) == ((1i64 : go.GoUInt64));
        };
        var _lok = ((_dl0 && _fracl == ((0i64 : go.GoUInt64)) : Bool) && ((_mant & (1i64 : go.GoUInt64) : go.GoUInt64) == (0i64 : go.GoUInt64)) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L319"
        if (!_lok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L320"
            _dl++;
        };
        var _c0 = (_dc0 && (_fracc == (0i64 : go.GoUInt64)) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L325"
        go._internal.strconv.Strconv__ryudigits._ryuDigits(_d, _dl, _dc, _du, _c0, _cup);
        (@:checkr _d ?? throw "null pointer dereference")._dp = ((@:checkr _d ?? throw "null pointer dereference")._dp - (_q) : go.GoInt);
    }
