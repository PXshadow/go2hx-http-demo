package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _convErr(_err:go.Error, _s:go.GoString):{ var _0 : go.Error; var _1 : go.Error; } {
        var _syntax = (null : go.Error), _range_ = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L12"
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
            }, _x = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                (@:checkr _x ?? throw "null pointer dereference").func = ("ParseComplex" : go.GoString);
                (@:checkr _x ?? throw "null pointer dereference").num = go._internal.strconv.Strconv__clonestring._cloneString(_s?.__copy__())?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L15"
                if (({
                    final __t__ = (@:checkr _x ?? throw "null pointer dereference").err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }) == (({
                    final __t__ = go._internal.strconv.Strconv_errrange.errRange;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L16"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Error; var _1 : go.Error; } = { _0 : (null : go.Error), _1 : go.Go.asInterface(_x, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
                        _syntax = __tmp__._0;
                        _range_ = __tmp__._1;
                        __tmp__;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoc.go#L19"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Error; var _1 : go.Error; } = { _0 : _err, _1 : (null : go.Error) };
            _syntax = __tmp__._0;
            _range_ = __tmp__._1;
            __tmp__;
        };
    }
