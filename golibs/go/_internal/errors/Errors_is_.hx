package go._internal.errors;
import go._internal.internal.reflectlite.Reflectlite;
function is_(_err:go.Error, _target:go.Error):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L45"
        if (_target == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L46"
            return ({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == (({
                final __t__ = _target;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }));
        };
        var _isComparable = (go._internal.internal.reflectlite.Reflectlite_typeof.typeOf(({
            final __t__ = _target;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        })).comparable_() : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L50"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L51"
            if ((_isComparable && (({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == ({
                final __t__ = _target;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            })) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L52"
                return true;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L54"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.interfaceType(false, [new go._internal.internal.reflect.MethodType("is_", { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> [go._internal.internal.reflect.GoType.basic(bool_kind)] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, { get : () -> go._internal.internal.reflect.GoType.invalidType })])) : go._internal.errors.Errors_t__interface_7.T__interface_7), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go._internal.errors.Errors_t__interface_7.T__interface_7), _1 : false };
                }, _x = __tmp__._0, _ok = __tmp__._1;
                if ((_ok && _x.is_(_target) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L55"
                    return true;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L57"
            {
                final __type__ = _err;
                if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.interfaceType(false, [new go._internal.internal.reflect.MethodType("unwrap", { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, { get : () -> go._internal.internal.reflect.GoType.invalidType })]))) {
                    var _x:go._internal.errors.Errors_t__interface_6.T__interface_6 = __type__ == null ? (null : go._internal.errors.Errors_t__interface_6.T__interface_6) : cast __type__;
                    _err = _x.unwrap();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L60"
                    if (_err == null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L61"
                        return false;
                    };
                } else if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.interfaceType(false, [new go._internal.internal.reflect.MethodType("unwrap", { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError })] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, { get : () -> go._internal.internal.reflect.GoType.invalidType })]))) {
                    var _x:go._internal.errors.Errors_t__interface_8.T__interface_8 = __type__ == null ? (null : go._internal.errors.Errors_t__interface_8.T__interface_8) : cast __type__;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L64"
                    if (_x.unwrap() != null) for (__0 => _err in _x.unwrap()) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L65"
                        if (go._internal.errors.Errors_is_.is_(_err, _target)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L66"
                            return true;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L69"
                    return false;
                } else {
                    var _x:go.Error = __type__ == null ? (null : go.Error) : cast __type__;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L71"
                    return false;
                };
            };
        };
    }
