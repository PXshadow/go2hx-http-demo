package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _genericFtoa(_dst:go.Slice<go.GoUInt8>, _val:go.GoFloat64, _fmt:go.GoUInt8, _prec:go.GoInt, _bitSize:go.GoInt):go.Slice<go.GoUInt8> {
        var _bits:go.GoUInt64 = (0 : go.GoUInt64);
        var _flt:go.Ref<go._internal.strconv.Strconv_t_floatinfo.T_floatInfo> = (null : go.Ref<go._internal.strconv.Strconv_t_floatinfo.T_floatInfo>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L60"
        {
            final __value__ = _bitSize;
            if (__value__ == ((32 : go.GoInt))) {
                _bits = (go._internal.math.Math_float32bits.float32bits((_val : go.GoFloat32)) : go.GoUInt64);
                _flt = (go.Go.setRef(go._internal.strconv.Strconv__float32info._float32info, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_t_floatinfodott_floatinfo.__type__godot_internaldotstrconvdotStrconv_t_floatinfodotT_floatInfo })) : go.Ref<go._internal.strconv.Strconv_t_floatinfo.T_floatInfo>);
            } else if (__value__ == ((64 : go.GoInt))) {
                _bits = go._internal.math.Math_float64bits.float64bits(_val);
                _flt = (go.Go.setRef(go._internal.strconv.Strconv__float64info._float64info, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_t_floatinfodott_floatinfo.__type__godot_internaldotstrconvdotStrconv_t_floatinfodotT_floatInfo })) : go.Ref<go._internal.strconv.Strconv_t_floatinfo.T_floatInfo>);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L68"
                throw new go.AnyInterface(("strconv: illegal AppendFloat/FormatFloat bitSize" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
        };
        var _neg = ((_bits >> (((@:checkr _flt ?? throw "null pointer dereference")._expbits + (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt)) : go.GoUInt64) != ((0i64 : go.GoUInt64)) : Bool);
        var _exp = (((_bits >> (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt64) : go.GoInt) & ((((1 : go.GoInt) << (@:checkr _flt ?? throw "null pointer dereference")._expbits : go.GoInt) - (1 : go.GoInt) : go.GoInt)) : go.GoInt);
        var _mant = (_bits & ((((1i64 : go.GoUInt64) << (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt64) - (1i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L75"
        {
            final __value__ = _exp;
            if (__value__ == ((((1 : go.GoInt) << (@:checkr _flt ?? throw "null pointer dereference")._expbits : go.GoInt) - (1 : go.GoInt) : go.GoInt))) {
                var _s:go.GoString = ("" : go.GoString);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L79"
                if (_mant != ((0i64 : go.GoUInt64))) {
                    _s = ("NaN" : go.GoString);
                } else if (_neg) {
                    _s = ("-Inf" : go.GoString);
                } else {
                    _s = ("+Inf" : go.GoString);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L87"
                return (_dst.__append__(...(_s : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            } else if (__value__ == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L91"
                _exp++;
            } else {
                _mant = (_mant | (((1i64 : go.GoUInt64) << (@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoUInt64)) : go.GoUInt64);
            };
        };
        _exp = (_exp + ((@:checkr _flt ?? throw "null pointer dereference")._bias) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L100"
        if (_fmt == ((98 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L101"
            return go._internal.strconv.Strconv__fmtb._fmtB(_dst, _neg, _mant, _exp, _flt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L103"
        if (((_fmt == (120 : go.GoUInt8)) || (_fmt == (88 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L104"
            return go._internal.strconv.Strconv__fmtx._fmtX(_dst, _prec, _fmt, _neg, _mant, _exp, _flt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L107"
        if (!go._internal.strconv.Strconv__optimize._optimize) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L108"
            return go._internal.strconv.Strconv__bigftoa._bigFtoa(_dst, _prec, _fmt, _neg, _mant, _exp, _flt);
        };
        var _digs:go._internal.strconv.Strconv_t_decimalslice.T_decimalSlice = ({} : go._internal.strconv.Strconv_t_decimalslice.T_decimalSlice);
        var _ok = (false : Bool);
        var _shortest = (_prec < (0 : go.GoInt) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L115"
        if (_shortest) {
            var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(32, 32).__setNumber32__();
            _digs._d = (_buf.__slice__(0) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L119"
            go._internal.strconv.Strconv__ryuftoashortest._ryuFtoaShortest((go.Go.setRef(_digs, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_t_decimalslicedott_decimalslice.__type__godot_internaldotstrconvdotStrconv_t_decimalslicedotT_decimalSlice })) : go.Ref<go._internal.strconv.Strconv_t_decimalslice.T_decimalSlice>), _mant, (_exp - ((@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoInt) : go.GoInt), _flt);
            _ok = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L122"
            {
                final __value__ = _fmt;
                if (__value__ == ((101 : go.GoUInt8)) || __value__ == ((69 : go.GoUInt8))) {
                    _prec = go._internal.strconv.Strconv__max._max((_digs._nd - (1 : go.GoInt) : go.GoInt), (0 : go.GoInt));
                } else if (__value__ == ((102 : go.GoUInt8))) {
                    _prec = go._internal.strconv.Strconv__max._max((_digs._nd - _digs._dp : go.GoInt), (0 : go.GoInt));
                } else if (__value__ == ((103 : go.GoUInt8)) || __value__ == ((71 : go.GoUInt8))) {
                    _prec = _digs._nd;
                };
            };
        } else if (_fmt != ((102 : go.GoUInt8))) {
            var _digits = (_prec : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L133"
            {
                final __value__ = _fmt;
                if (__value__ == ((101 : go.GoUInt8)) || __value__ == ((69 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L135"
                    _digits++;
                } else if (__value__ == ((103 : go.GoUInt8)) || __value__ == ((71 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L137"
                    if (_prec == ((0 : go.GoInt))) {
                        _prec = (1 : go.GoInt);
                    };
                    _digits = _prec;
                } else {
                    _digits = (1 : go.GoInt);
                };
            };
            var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(24, 24).__setNumber32__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L146"
            if (((_bitSize == (32 : go.GoInt)) && (_digits <= (9 : go.GoInt) : Bool) : Bool)) {
                _digs._d = (_buf.__slice__(0) : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L148"
                go._internal.strconv.Strconv__ryuftoafixed32._ryuFtoaFixed32((go.Go.setRef(_digs, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_t_decimalslicedott_decimalslice.__type__godot_internaldotstrconvdotStrconv_t_decimalslicedotT_decimalSlice })) : go.Ref<go._internal.strconv.Strconv_t_decimalslice.T_decimalSlice>), (_mant : go.GoUInt32), (_exp - ((@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoInt) : go.GoInt), _digits);
                _ok = true;
            } else if ((_digits <= (18 : go.GoInt) : Bool)) {
                _digs._d = (_buf.__slice__(0) : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L152"
                go._internal.strconv.Strconv__ryuftoafixed64._ryuFtoaFixed64((go.Go.setRef(_digs, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_t_decimalslicedott_decimalslice.__type__godot_internaldotstrconvdotStrconv_t_decimalslicedotT_decimalSlice })) : go.Ref<go._internal.strconv.Strconv_t_decimalslice.T_decimalSlice>), _mant, (_exp - ((@:checkr _flt ?? throw "null pointer dereference")._mantbits : go.GoInt) : go.GoInt), _digits);
                _ok = true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L156"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L157"
            return go._internal.strconv.Strconv__bigftoa._bigFtoa(_dst, _prec, _fmt, _neg, _mant, _exp, _flt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L159"
        return go._internal.strconv.Strconv__formatdigits._formatDigits(_dst, _shortest, _neg, _digs?.__copy__(), _prec, _fmt);
    }
