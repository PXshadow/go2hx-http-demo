package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function atoi(_s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        {};
        var _sLen = (_s.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L251"
        if (((true && ((((0 : go.GoInt) < _sLen : Bool) && (_sLen < (10 : go.GoInt) : Bool) : Bool)) : Bool) || (false && ((((0 : go.GoInt) < _sLen : Bool) && (_sLen < (19 : go.GoInt) : Bool) : Bool)) : Bool) : Bool)) {
            var _s0 = (_s?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L255"
            if (((_s[(0 : go.GoInt)] == (45 : go.GoUInt8)) || (_s[(0 : go.GoInt)] == (43 : go.GoUInt8)) : Bool)) {
                _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L257"
                if (((_s.length) < (1 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L258"
                    return { _0 : (0 : go.GoInt), _1 : go.Go.asInterface(go._internal.strconv.Strconv__syntaxerror._syntaxError(("Atoi" : go.GoString), _s0?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
                };
            };
            var _n = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L263"
            if ((_s : go.Slice<go.GoUInt8>) != null) for (__0 => _ch in (_s : go.Slice<go.GoUInt8>)) {
                _ch = (_ch - ((48 : go.GoUInt8)) : go.GoUInt8);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L265"
                if ((_ch > (9 : go.GoUInt8) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L266"
                    return { _0 : (0 : go.GoInt), _1 : go.Go.asInterface(go._internal.strconv.Strconv__syntaxerror._syntaxError(("Atoi" : go.GoString), _s0?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
                };
                _n = ((_n * (10 : go.GoInt) : go.GoInt) + (_ch : go.GoInt) : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L270"
            if (_s0[(0 : go.GoInt)] == ((45 : go.GoUInt8))) {
                _n = -_n;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L273"
            return { _0 : _n, _1 : (null : go.Error) };
        };
        var __tmp__ = go._internal.strconv.Strconv_parseint.parseInt(_s?.__copy__(), (10 : go.GoInt), (0 : go.GoInt)), _i64:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L278"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) : go.Ref<go._internal.strconv.Strconv_numerror.NumError>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.strconv.Strconv_numerror.NumError>), _1 : false };
            }, _nerr = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                (@:checkr _nerr ?? throw "null pointer dereference").func = ("Atoi" : go.GoString);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L281"
        return { _0 : (_i64 : go.GoInt), _1 : _err };
    }
