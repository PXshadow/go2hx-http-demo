package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function parseInt(_s:go.GoString, _base:go.GoInt, _bitSize:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        var _i = (0 : go.GoInt64), _err = (null : go.Error);
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L205"
        if (_s == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L206"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : (0i64 : go.GoInt64), _1 : go.Go.asInterface(go._internal.strconv.Strconv__syntaxerror._syntaxError(("ParseInt" : go.GoString), _s?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
                _i = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _s0 = (_s?.__copy__() : go.GoString);
        var _neg = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L212"
        if (_s[(0 : go.GoInt)] == ((43 : go.GoUInt8))) {
            _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        } else if (_s[(0 : go.GoInt)] == ((45 : go.GoUInt8))) {
            _neg = true;
            _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        };
        var _un:go.GoUInt64 = (0 : go.GoUInt64);
        {
            var __tmp__ = go._internal.strconv.Strconv_parseuint.parseUint(_s?.__copy__(), _base, _bitSize);
            _un = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L222"
        if (((_err != null) && (({
            final __t__ = (@:checkr (go.Go.typeAssert(({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) : go.Ref<go._internal.strconv.Strconv_numerror.NumError>) ?? throw "null pointer dereference").err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) != ({
            final __t__ = go._internal.strconv.Strconv_errrange.errRange;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        })) : Bool)) {
            (@:checkr (go.Go.typeAssert(({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) : go.Ref<go._internal.strconv.Strconv_numerror.NumError>) ?? throw "null pointer dereference").func = ("ParseInt" : go.GoString);
            (@:checkr (go.Go.typeAssert(({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) : go.Ref<go._internal.strconv.Strconv_numerror.NumError>) ?? throw "null pointer dereference").num = go._internal.strconv.Strconv__clonestring._cloneString(_s0?.__copy__())?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L225"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : (0i64 : go.GoInt64), _1 : _err };
                _i = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L228"
        if (_bitSize == ((0 : go.GoInt))) {
            _bitSize = (32 : go.GoInt);
        };
        var _cutoff = (((1i64 : go.GoUInt64) << ((_bitSize - (1 : go.GoInt) : go.GoInt) : go.GoUInt) : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L233"
        if ((!_neg && (_un >= _cutoff : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L234"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : ((_cutoff - (1i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt64), _1 : go.Go.asInterface(go._internal.strconv.Strconv__rangeerror._rangeError(("ParseInt" : go.GoString), _s0?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
                _i = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L236"
        if ((_neg && (_un > _cutoff : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L237"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : -(_cutoff : go.GoInt64), _1 : go.Go.asInterface(go._internal.strconv.Strconv__rangeerror._rangeError(("ParseInt" : go.GoString), _s0?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
                _i = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _n = (_un : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L240"
        if (_neg) {
            _n = -_n;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L243"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
            _i = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
