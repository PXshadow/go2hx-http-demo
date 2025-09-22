package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _roundShortest(_d:go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal>, _mant:go.GoUInt64, _exp:go.GoInt, _flt:go.Ref<go._internal.strconv.Strconv_t_floatinfo.T_floatInfo>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L238"
        if (_mant == ((0i64 : go.GoUInt64))) {
            (@:checkr _d ?? throw "null pointer dereference")._nd = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L240"
            return;
        };
        var _minexp = ((@:checkr _flt ?? throw "null pointer dereference")._bias + (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L258"
        if (((_exp > _minexp : Bool) && (((332 : go.GoInt) * (((@:checkr _d ?? throw "null pointer dereference")._dp - (@:checkr _d ?? throw "null pointer dereference")._nd : go.GoInt)) : go.GoInt) >= ((100 : go.GoInt) * ((_exp - ((@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoInt) : go.GoInt)) : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L260"
            return;
        };
        var _upper = (go.Go.setRef(({} : go._internal.strconv.Strconv_t_decimal.T_decimal), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_t_decimaldott_decimal.__type__godot_internaldotstrconvdotStrconv_t_decimaldotT_decimal })) : go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L267"
        _upper.assign(((_mant * (2i64 : go.GoUInt64) : go.GoUInt64) + (1i64 : go.GoUInt64) : go.GoUInt64));
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L268"
        _upper.shift(((_exp - ((@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoInt) : go.GoInt) - (1 : go.GoInt) : go.GoInt));
        var _mantlo:go.GoUInt64 = (0 : go.GoUInt64);
        var _explo:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L278"
        if (((_mant > ((1i64 : go.GoUInt64) << (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt64) : Bool) || (_exp == _minexp) : Bool)) {
            _mantlo = (_mant - (1i64 : go.GoUInt64) : go.GoUInt64);
            _explo = _exp;
        } else {
            _mantlo = ((_mant * (2i64 : go.GoUInt64) : go.GoUInt64) - (1i64 : go.GoUInt64) : go.GoUInt64);
            _explo = (_exp - (1 : go.GoInt) : go.GoInt);
        };
        var _lower = (go.Go.setRef(({} : go._internal.strconv.Strconv_t_decimal.T_decimal), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_t_decimaldott_decimal.__type__godot_internaldotstrconvdotStrconv_t_decimaldotT_decimal })) : go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L286"
        _lower.assign(((_mantlo * (2i64 : go.GoUInt64) : go.GoUInt64) + (1i64 : go.GoUInt64) : go.GoUInt64));
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L287"
        _lower.shift(((_explo - ((@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoInt) : go.GoInt) - (1 : go.GoInt) : go.GoInt));
        var _inclusive = ((_mant % (2i64 : go.GoUInt64) : go.GoUInt64) == ((0i64 : go.GoUInt64)) : Bool);
        var _upperdelta:go.GoUInt8 = (0 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L309"
        {
            var _ui = (0 : go.GoInt);
            while (true) {
                var _mi = ((_ui - (@:checkr _upper ?? throw "null pointer dereference")._dp : go.GoInt) + (@:checkr _d ?? throw "null pointer dereference")._dp : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L314"
                if ((_mi >= (@:checkr _d ?? throw "null pointer dereference")._nd : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L315"
                    break;
                };
var _li = ((_ui - (@:checkr _upper ?? throw "null pointer dereference")._dp : go.GoInt) + (@:checkr _lower ?? throw "null pointer dereference")._dp : go.GoInt);
var _l = ((48 : go.GoUInt8) : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L319"
                if (((_li >= (0 : go.GoInt) : Bool) && (_li < (@:checkr _lower ?? throw "null pointer dereference")._nd : Bool) : Bool)) {
                    _l = (@:checkr _lower ?? throw "null pointer dereference")._d[(_li : go.GoInt)];
                };
var _m = ((48 : go.GoUInt8) : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L323"
                if ((_mi >= (0 : go.GoInt) : Bool)) {
                    _m = (@:checkr _d ?? throw "null pointer dereference")._d[(_mi : go.GoInt)];
                };
var _u = ((48 : go.GoUInt8) : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L327"
                if ((_ui < (@:checkr _upper ?? throw "null pointer dereference")._nd : Bool)) {
                    _u = (@:checkr _upper ?? throw "null pointer dereference")._d[(_ui : go.GoInt)];
                };
var _okdown = ((_l != _m) || (_inclusive && (_li + (1 : go.GoInt) : go.GoInt) == ((@:checkr _lower ?? throw "null pointer dereference")._nd) : Bool) : Bool);
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L336"
                if (((_upperdelta == (0 : go.GoUInt8)) && ((_m + (1 : go.GoUInt8) : go.GoUInt8) < _u : Bool) : Bool)) {
                    _upperdelta = (2 : go.GoUInt8);
                } else if (((_upperdelta == (0 : go.GoUInt8)) && (_m != _u) : Bool)) {
                    _upperdelta = (1 : go.GoUInt8);
                } else if (((_upperdelta == (1 : go.GoUInt8)) && (((_m != (57 : go.GoUInt8)) || (_u != (48 : go.GoUInt8)) : Bool)) : Bool)) {
                    _upperdelta = (2 : go.GoUInt8);
                };
var _okup = ((_upperdelta > (0 : go.GoUInt8) : Bool) && (((_inclusive || (_upperdelta > (1 : go.GoUInt8) : Bool) : Bool) || ((_ui + (1 : go.GoInt) : go.GoInt) < (@:checkr _upper ?? throw "null pointer dereference")._nd : Bool) : Bool)) : Bool);
//"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L359"
                if ((_okdown && _okup : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L361"
                    _d.round((_mi + (1 : go.GoInt) : go.GoInt));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L362"
                    return;
                } else if (_okdown) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L364"
                    _d.roundDown((_mi + (1 : go.GoInt) : go.GoInt));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L365"
                    return;
                } else if (_okup) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L367"
                    _d.roundUp((_mi + (1 : go.GoInt) : go.GoInt));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L368"
                    return;
                };
                _ui++;
            };
        };
    }
