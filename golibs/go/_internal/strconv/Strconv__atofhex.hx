package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _atofHex(_s:go.GoString, _flt:go.Ref<go._internal.strconv.Strconv_t_floatinfo.T_floatInfo>, _mantissa:go.GoUInt64, _exp:go.GoInt, _neg:Bool, _trunc:Bool):{ var _0 : go.GoFloat64; var _1 : go.Error; } {
        var _maxExp = ((((1 : go.GoInt) << (@:checkr _flt ?? throw "null pointer dereference")._expbits : go.GoInt) + (@:checkr _flt ?? throw "null pointer dereference")._bias : go.GoInt) - (2 : go.GoInt) : go.GoInt);
        var _minExp = ((@:checkr _flt ?? throw "null pointer dereference")._bias + (1 : go.GoInt) : go.GoInt);
        _exp = (_exp + (((@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoInt)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L510"
        while (((_mantissa != (0i64 : go.GoUInt64)) && ((_mantissa >> (((@:checkr _flt ?? throw "null pointer dereference")._mantbits + (2u32 : go.GoUInt) : go.GoUInt)) : go.GoUInt64) == (0i64 : go.GoUInt64)) : Bool)) {
            _mantissa = (_mantissa << ((1i64 : go.GoUInt64)) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L512"
            _exp--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L514"
        if (_trunc) {
            _mantissa = (_mantissa | ((1i64 : go.GoUInt64)) : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L517"
        while ((_mantissa >> ((((1u32 : go.GoUInt) + (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt) + (2u32 : go.GoUInt) : go.GoUInt)) : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
            _mantissa = ((_mantissa >> (1i64 : go.GoUInt64) : go.GoUInt64) | (_mantissa & (1i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L519"
            _exp++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L525"
        while (((_mantissa > (1i64 : go.GoUInt64) : Bool) && (_exp < (_minExp - (2 : go.GoInt) : go.GoInt) : Bool) : Bool)) {
            _mantissa = ((_mantissa >> (1i64 : go.GoUInt64) : go.GoUInt64) | (_mantissa & (1i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L527"
            _exp++;
        };
        var _round = (_mantissa & (3i64 : go.GoUInt64) : go.GoUInt64);
        _mantissa = (_mantissa >> ((2i64 : go.GoUInt64)) : go.GoUInt64);
        _round = (_round | ((_mantissa & (1i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _exp = (_exp + ((2 : go.GoInt)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L535"
        if (_round == ((3i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L536"
            _mantissa++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L537"
            if (_mantissa == (((1i64 : go.GoUInt64) << (((1u32 : go.GoUInt) + (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt)) : go.GoUInt64))) {
                _mantissa = (_mantissa >> ((1i64 : go.GoUInt64)) : go.GoUInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L539"
                _exp++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L543"
        if ((_mantissa >> (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt64) == ((0i64 : go.GoUInt64))) {
            _exp = (@:checkr _flt ?? throw "null pointer dereference")._bias;
        };
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L547"
        if ((_exp > _maxExp : Bool)) {
            _mantissa = ((1i64 : go.GoUInt64) << (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt64);
            _exp = (_maxExp + (1 : go.GoInt) : go.GoInt);
            _err = go.Go.asInterface(go._internal.strconv.Strconv__rangeerror._rangeError(("ParseFloat" : go.GoString), _s?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError }));
        };
        var _bits = (_mantissa & ((((1i64 : go.GoUInt64) << (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt64) - (1i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _bits = (_bits | ((((((_exp - (@:checkr _flt ?? throw "null pointer dereference")._bias : go.GoInt)) & ((((1 : go.GoInt) << (@:checkr _flt ?? throw "null pointer dereference")._expbits : go.GoInt) - (1 : go.GoInt) : go.GoInt)) : go.GoInt) : go.GoUInt64) << (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L555"
        if (_neg) {
            _bits = (_bits | ((((1i64 : go.GoUInt64) << (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt64) << (@:checkr _flt ?? throw "null pointer dereference")._expbits : go.GoUInt64)) : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L558"
        if (_flt == ((go.Go.setRef(go._internal.strconv.Strconv__float32info._float32info, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_t_floatinfodott_floatinfo.__type__godot_internaldotstrconvdotStrconv_t_floatinfodotT_floatInfo })) : go.Ref<go._internal.strconv.Strconv_t_floatinfo.T_floatInfo>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L559"
            return { _0 : (go._internal.math.Math_float32frombits.float32frombits((_bits : go.GoUInt32)) : go.GoFloat64), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L561"
        return { _0 : go._internal.math.Math_float64frombits.float64frombits(_bits), _1 : _err };
    }
