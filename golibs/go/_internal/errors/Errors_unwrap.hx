package go._internal.errors;
import go._internal.internal.reflectlite.Reflectlite;
function unwrap(_err:go.Error):go.Error {
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.interfaceType(false, [new go._internal.internal.reflect.MethodType("unwrap", { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, { get : () -> go._internal.internal.reflect.GoType.invalidType })])) : go._internal.errors.Errors_t__interface_6.T__interface_6), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.errors.Errors_t__interface_6.T__interface_6), _1 : false };
        }, _u = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L21"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L22"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L24"
        return _u.unwrap();
    }
