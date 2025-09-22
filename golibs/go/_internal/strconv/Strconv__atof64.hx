package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _atof64(_s:go.GoString):{ var _0 : go.GoFloat64; var _1 : go.GoInt; var _2 : go.Error; } {
        var _f = (0 : go.GoFloat64), _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L618"
        {
            var __tmp__ = go._internal.strconv.Strconv__special._special(_s?.__copy__()), _val:go.GoFloat64 = __tmp__._0, _n:go.GoInt = __tmp__._1, _ok:Bool = __tmp__._2;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L619"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : _val, _1 : _n, _2 : (null : go.Error) };
                    _f = __tmp__._0;
                    _n = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
        };
        var __tmp__ = go._internal.strconv.Strconv__readfloat._readFloat(_s?.__copy__()), _mantissa:go.GoUInt64 = __tmp__._0, _exp:go.GoInt = __tmp__._1, _neg:Bool = __tmp__._2, _trunc:Bool = __tmp__._3, _hex:Bool = __tmp__._4, _n:go.GoInt = __tmp__._5, _ok:Bool = __tmp__._6;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L623"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L624"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoFloat64), _1 : _n, _2 : go.Go.asInterface(go._internal.strconv.Strconv__syntaxerror._syntaxError(("ParseFloat" : go.GoString), _s?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
                _f = __tmp__._0;
                _n = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L627"
        if (_hex) {
            var __tmp__ = go._internal.strconv.Strconv__atofhex._atofHex((_s.__slice__(0, _n) : go.GoString)?.__copy__(), (go.Go.setRef(go._internal.strconv.Strconv__float64info._float64info, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_t_floatinfodott_floatinfo.__type__godot_internaldotstrconvdotStrconv_t_floatinfodotT_floatInfo })) : go.Ref<go._internal.strconv.Strconv_t_floatinfo.T_floatInfo>), _mantissa, _exp, _neg, _trunc), _f:go.GoFloat64 = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L629"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : _f, _1 : _n, _2 : _err };
                _f = __tmp__._0;
                _n = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L632"
        if (go._internal.strconv.Strconv__optimize._optimize) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L635"
            if (!_trunc) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L636"
                {
                    var __tmp__ = go._internal.strconv.Strconv__atof64exact._atof64exact(_mantissa, _exp, _neg), _f:go.GoFloat64 = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L637"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : _f, _1 : _n, _2 : (null : go.Error) };
                            _f = __tmp__._0;
                            _n = __tmp__._1;
                            _err = __tmp__._2;
                            __tmp__;
                        };
                    };
                };
            };
            var __tmp__ = go._internal.strconv.Strconv__eisellemire64._eiselLemire64(_mantissa, _exp, _neg), _f:go.GoFloat64 = __tmp__._0, _ok:Bool = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L641"
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L642"
                if (!_trunc) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L643"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : _f, _1 : _n, _2 : (null : go.Error) };
                        _f = __tmp__._0;
                        _n = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
                var __tmp__ = go._internal.strconv.Strconv__eisellemire64._eiselLemire64((_mantissa + (1i64 : go.GoUInt64) : go.GoUInt64), _exp, _neg), _fUp:go.GoFloat64 = __tmp__._0, _ok:Bool = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L649"
                if ((_ok && (_f == _fUp) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L650"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : _f, _1 : _n, _2 : (null : go.Error) };
                        _f = __tmp__._0;
                        _n = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
            };
        };
        var _d:go._internal.strconv.Strconv_t_decimal.T_decimal = ({} : go._internal.strconv.Strconv_t_decimal.T_decimal);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L657"
        if (!_d._set((_s.__slice__(0, _n) : go.GoString)?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L658"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoFloat64), _1 : _n, _2 : go.Go.asInterface(go._internal.strconv.Strconv__syntaxerror._syntaxError(("ParseFloat" : go.GoString), _s?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
                _f = __tmp__._0;
                _n = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        var __tmp__ = _d._floatBits((go.Go.setRef(go._internal.strconv.Strconv__float64info._float64info, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_t_floatinfodott_floatinfo.__type__godot_internaldotstrconvdotStrconv_t_floatinfodotT_floatInfo })) : go.Ref<go._internal.strconv.Strconv_t_floatinfo.T_floatInfo>)), _b:go.GoUInt64 = __tmp__._0, _ovf:Bool = __tmp__._1;
        _f = go._internal.math.Math_float64frombits.float64frombits(_b);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L662"
        if (_ovf) {
            _err = go.Go.asInterface(go._internal.strconv.Strconv__rangeerror._rangeError(("ParseFloat" : go.GoString), _s?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L665"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : _f, _1 : _n, _2 : _err };
            _f = __tmp__._0;
            _n = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
