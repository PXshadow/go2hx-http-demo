package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.net.url.Url.Error_asInterface) class Error_static_extension {
    @:keep
    @:tdfield
    static public function temporary( _e:go.Ref<go._internal.net.url.Url_error.Error>):Bool {
        @:recv var _e:go.Ref<go._internal.net.url.Url_error.Error> = _e;
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = (@:checkr _e ?? throw "null pointer dereference").err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.interfaceType(false, [new go._internal.internal.reflect.MethodType("temporary", { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [go._internal.internal.reflect.GoType.basic(bool_kind)] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, { get : () -> go._internal.internal.reflect.GoType.invalidType })])) : go._internal.net.url.Url_t__interface_11.T__interface_11), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.net.url.Url_t__interface_11.T__interface_11), _1 : false };
        }, _t = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L43"
        return (_ok && _t.temporary() : Bool);
    }
    @:keep
    @:tdfield
    static public function timeout( _e:go.Ref<go._internal.net.url.Url_error.Error>):Bool {
        @:recv var _e:go.Ref<go._internal.net.url.Url_error.Error> = _e;
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = (@:checkr _e ?? throw "null pointer dereference").err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.interfaceType(false, [new go._internal.internal.reflect.MethodType("timeout", { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [go._internal.internal.reflect.GoType.basic(bool_kind)] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, { get : () -> go._internal.internal.reflect.GoType.invalidType })])) : go._internal.net.url.Url_t__interface_10.T__interface_10), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.net.url.Url_t__interface_10.T__interface_10), _1 : false };
        }, _t = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L36"
        return (_ok && _t.timeout() : Bool);
    }
    @:keep
    @:tdfield
    static public function error( _e:go.Ref<go._internal.net.url.Url_error.Error>):go.GoString {
        @:recv var _e:go.Ref<go._internal.net.url.Url_error.Error> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L30"
        return go._internal.fmt.Fmt_sprintf.sprintf(("%s %q: %s" : go.GoString), new go.AnyInterface((@:checkr _e ?? throw "null pointer dereference").op, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface((@:checkr _e ?? throw "null pointer dereference").uRL, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), ({
            final __t__ = (@:checkr _e ?? throw "null pointer dereference").err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function unwrap( _e:go.Ref<go._internal.net.url.Url_error.Error>):go.Error {
        @:recv var _e:go.Ref<go._internal.net.url.Url_error.Error> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L29"
        return (@:checkr _e ?? throw "null pointer dereference").err;
    }
}
