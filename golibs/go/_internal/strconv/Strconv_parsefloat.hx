package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function parseFloat(_s:go.GoString, _bitSize:go.GoInt):{ var _0 : go.GoFloat64; var _1 : go.Error; } {
        var __tmp__ = go._internal.strconv.Strconv__parsefloatprefix._parseFloatPrefix(_s?.__copy__(), _bitSize), _f:go.GoFloat64 = __tmp__._0, _n:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L697"
        if (((_n != (_s.length)) && (((_err == null) || (({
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
            final __t__ = go._internal.strconv.Strconv_errsyntax.errSyntax;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        })) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L698"
            return { _0 : (0 : go.GoFloat64), _1 : go.Go.asInterface(go._internal.strconv.Strconv__syntaxerror._syntaxError(("ParseFloat" : go.GoString), _s?.__copy__()), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstrconvdotstrconv_numerrordotnumerror.__type__godot_internaldotstrconvdotStrconv_numerrordotNumError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L700"
        return { _0 : _f, _1 : _err };
    }
