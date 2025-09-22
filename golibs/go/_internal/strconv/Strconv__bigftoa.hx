package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _bigFtoa(_dst:go.Slice<go.GoUInt8>, _prec:go.GoInt, _fmt:go.GoUInt8, _neg:Bool, _mant:go.GoUInt64, _exp:go.GoInt, _flt:go.Ref<go._internal.strconv.Strconv_t_floatinfo.T_floatInfo>):go.Slice<go.GoUInt8> {
        var _d = (go.Go.setRef(({} : go._internal.strconv.Strconv_t_decimal.T_decimal), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_t_decimaldott_decimal.__type__godot_internaldotstrconvdotStrconv_t_decimaldotT_decimal })) : go.Ref<go._internal.strconv.Strconv_t_decimal.T_decimal>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L165"
        _d.assign(_mant);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L166"
        _d.shift((_exp - ((@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoInt) : go.GoInt));
        var _digs:go._internal.strconv.Strconv_t_decimalslice.T_decimalSlice = ({} : go._internal.strconv.Strconv_t_decimalslice.T_decimalSlice);
        var _shortest = (_prec < (0 : go.GoInt) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L169"
        if (_shortest) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L170"
            go._internal.strconv.Strconv__roundshortest._roundShortest(_d, _mant, _exp, _flt);
            _digs = ({ _d : ((@:checkr _d ?? throw "null pointer dereference")._d.__slice__(0) : go.Slice<go.GoUInt8>), _nd : (@:checkr _d ?? throw "null pointer dereference")._nd, _dp : (@:checkr _d ?? throw "null pointer dereference")._dp } : go._internal.strconv.Strconv_t_decimalslice.T_decimalSlice);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L173"
            {
                final __value__ = _fmt;
                if (__value__ == ((101 : go.GoUInt8)) || __value__ == ((69 : go.GoUInt8))) {
                    _prec = (_digs._nd - (1 : go.GoInt) : go.GoInt);
                } else if (__value__ == ((102 : go.GoUInt8))) {
                    _prec = go._internal.strconv.Strconv__max._max((_digs._nd - _digs._dp : go.GoInt), (0 : go.GoInt));
                } else if (__value__ == ((103 : go.GoUInt8)) || __value__ == ((71 : go.GoUInt8))) {
                    _prec = _digs._nd;
                };
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L183"
            {
                final __value__ = _fmt;
                if (__value__ == ((101 : go.GoUInt8)) || __value__ == ((69 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L185"
                    _d.round((_prec + (1 : go.GoInt) : go.GoInt));
                } else if (__value__ == ((102 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L187"
                    _d.round(((@:checkr _d ?? throw "null pointer dereference")._dp + _prec : go.GoInt));
                } else if (__value__ == ((103 : go.GoUInt8)) || __value__ == ((71 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L189"
                    if (_prec == ((0 : go.GoInt))) {
                        _prec = (1 : go.GoInt);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L192"
                    _d.round(_prec);
                };
            };
            _digs = ({ _d : ((@:checkr _d ?? throw "null pointer dereference")._d.__slice__(0) : go.Slice<go.GoUInt8>), _nd : (@:checkr _d ?? throw "null pointer dereference")._nd, _dp : (@:checkr _d ?? throw "null pointer dereference")._dp } : go._internal.strconv.Strconv_t_decimalslice.T_decimalSlice);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L196"
        return go._internal.strconv.Strconv__formatdigits._formatDigits(_dst, _shortest, _neg, _digs?.__copy__(), _prec, _fmt);
    }
