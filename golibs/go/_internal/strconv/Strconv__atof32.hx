package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _atof32(_s:go.GoString):{ var _0 : go.GoFloat32; var _1 : go.GoInt; var _2 : go.Error; } {
        var _f = (0 : go.GoFloat32), _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L567"
        {
            var __tmp__ = go._internal.strconv.Strconv__special._special(_s?.__copy__()), _val:go.GoFloat64 = __tmp__._0, _n:go.GoInt = __tmp__._1, _ok:Bool = __tmp__._2;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L568"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat32; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (_val : go.GoFloat32), _1 : _n, _2 : (null : go.Error) };
                    _f = __tmp__._0;
                    _n = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
        };
        var __tmp__ = go._internal.strconv.Strconv__readfloat._readFloat(_s?.__copy__()), _mantissa:go.GoUInt64 = __tmp__._0, _exp:go.GoInt = __tmp__._1, _neg:Bool = __tmp__._2, _trunc:Bool = __tmp__._3, _hex:Bool = __tmp__._4, _n:go.GoInt = __tmp__._5, _ok:Bool = __tmp__._6;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L572"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L573"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat32; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoFloat64), _1 : _n, _2 : go.Go.asInterface(go._internal.strconv.Strconv__syntaxerror._syntaxError(("ParseFloat" : go.GoString), _s?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
                _f = __tmp__._0;
                _n = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L576"
        if (_hex) {
            var __tmp__ = go._internal.strconv.Strconv__atofhex._atofHex((_s.__slice__(0, _n) : go.GoString)?.__copy__(), (go.Go.setRef(go._internal.strconv.Strconv__float32info._float32info, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_t_floatinfodott_floatinfo.__type__godot_internaldotstrconvdotStrconv_t_floatinfodotT_floatInfo })) : go.Ref<go._internal.strconv.Strconv_t_floatinfo.T_floatInfo>), _mantissa, _exp, _neg, _trunc), _f:go.GoFloat64 = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L578"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat32; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (_f : go.GoFloat32), _1 : _n, _2 : _err };
                _f = __tmp__._0;
                _n = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L581"
        if (go._internal.strconv.Strconv__optimize._optimize) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L584"
            if (!_trunc) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L585"
                {
                    var __tmp__ = go._internal.strconv.Strconv__atof32exact._atof32exact(_mantissa, _exp, _neg), _f:go.GoFloat32 = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L586"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat32; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : _f, _1 : _n, _2 : (null : go.Error) };
                            _f = __tmp__._0;
                            _n = __tmp__._1;
                            _err = __tmp__._2;
                            __tmp__;
                        };
                    };
                };
            };
            var __tmp__ = go._internal.strconv.Strconv__eisellemire32._eiselLemire32(_mantissa, _exp, _neg), _f:go.GoFloat32 = __tmp__._0, _ok:Bool = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L590"
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L591"
                if (!_trunc) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L592"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat32; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : _f, _1 : _n, _2 : (null : go.Error) };
                        _f = __tmp__._0;
                        _n = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
                var __tmp__ = go._internal.strconv.Strconv__eisellemire32._eiselLemire32((_mantissa + (1i64 : go.GoUInt64) : go.GoUInt64), _exp, _neg), _fUp:go.GoFloat32 = __tmp__._0, _ok:Bool = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L598"
                if ((_ok && (_f == _fUp) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L599"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat32; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : _f, _1 : _n, _2 : (null : go.Error) };
                        _f = __tmp__._0;
                        _n = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
            };
        };
        var _d:go._internal.strconv.Strconv_t_decimal.T_decimal = ({} : go._internal.strconv.Strconv_t_decimal.T_decimal);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L606"
        if (!_d._set((_s.__slice__(0, _n) : go.GoString)?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L607"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat32; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoFloat64), _1 : _n, _2 : go.Go.asInterface(go._internal.strconv.Strconv__syntaxerror._syntaxError(("ParseFloat" : go.GoString), _s?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
                _f = __tmp__._0;
                _n = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        var __tmp__ = _d._floatBits((go.Go.setRef(go._internal.strconv.Strconv__float32info._float32info, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_t_floatinfodott_floatinfo.__type__godot_internaldotstrconvdotStrconv_t_floatinfodotT_floatInfo })) : go.Ref<go._internal.strconv.Strconv_t_floatinfo.T_floatInfo>)), _b:go.GoUInt64 = __tmp__._0, _ovf:Bool = __tmp__._1;
        _f = go._internal.math.Math_float32frombits.float32frombits((_b : go.GoUInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L611"
        if (_ovf) {
            _err = go.Go.asInterface(go._internal.strconv.Strconv__rangeerror._rangeError(("ParseFloat" : go.GoString), _s?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L614"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat32; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : _f, _1 : _n, _2 : _err };
            _f = __tmp__._0;
            _n = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
