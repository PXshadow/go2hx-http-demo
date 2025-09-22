package go._internal.errors;
import go._internal.internal.reflectlite.Reflectlite;
function as(_err:go.Error, _target:go.AnyInterface):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L94"
        if (_err == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L95"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L97"
        if (({
            final value = _target;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L98"
            throw new go.AnyInterface(("errors: target cannot be nil" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _val = (go._internal.internal.reflectlite.Reflectlite_valueof.valueOf(_target)?.__copy__() : go._internal.internal.reflectlite.Reflectlite_value.Value);
        var _typ = (_val.type() : go._internal.internal.reflectlite.Reflectlite_type_.Type_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L102"
        if (((_typ.kind() != (22u32 : go._internal.internal.abi.Abi_kind.Kind)) || _val.isNil() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L103"
            throw new go.AnyInterface(("errors: target must be a non-nil pointer" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _targetType = (_typ.elem() : go._internal.internal.reflectlite.Reflectlite_type_.Type_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L106"
        if (((_targetType.kind() != (20u32 : go._internal.internal.abi.Abi_kind.Kind)) && !_targetType.implements_(go._internal.errors.Errors__errortype._errorType) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L107"
            throw new go.AnyInterface(("errors: *target must be interface or implement error" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L109"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L110"
            if (go._internal.internal.reflectlite.Reflectlite_typeof.typeOf(({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            })).assignableTo(_targetType)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L111"
                _val.elem().set(go._internal.internal.reflectlite.Reflectlite_valueof.valueOf(({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }))?.__copy__());
                //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L112"
                return true;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L114"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.interfaceType(false, [new go._internal.internal.reflect.MethodType("as", { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.interfaceType(true, [])] }, { get : () -> [go._internal.internal.reflect.GoType.basic(bool_kind)] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, { get : () -> go._internal.internal.reflect.GoType.invalidType })])) : go._internal.errors.Errors_t__interface_9.T__interface_9), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go._internal.errors.Errors_t__interface_9.T__interface_9), _1 : false };
                }, _x = __tmp__._0, _ok = __tmp__._1;
                if ((_ok && _x.as(_target) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L115"
                    return true;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L117"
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
                    //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L120"
                    if (_err == null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L121"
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
                    //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L124"
                    if (_x.unwrap() != null) for (__0 => _err in _x.unwrap()) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L125"
                        if (go._internal.errors.Errors_as.as(_err, _target)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L126"
                            return true;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L129"
                    return false;
                } else {
                    var _x:go.Error = __type__ == null ? (null : go.Error) : cast __type__;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/errors/wrap.go#L131"
                    return false;
                };
            };
        };
    }
