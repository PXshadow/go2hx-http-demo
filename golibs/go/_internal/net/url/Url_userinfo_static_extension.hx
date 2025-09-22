package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.net.url.Url.Userinfo_asInterface) class Userinfo_static_extension {
    @:keep
    @:tdfield
    static public function string( _u:go.Ref<go._internal.net.url.Url_userinfo.Userinfo>):go.GoString {
        @:recv var _u:go.Ref<go._internal.net.url.Url_userinfo.Userinfo> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L423"
        if (({
            final value = _u;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L424"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        var _s = (go._internal.net.url.Url__escape._escape((@:checkr _u ?? throw "null pointer dereference")._username?.__copy__(), (5 : go._internal.net.url.Url_t_encoding.T_encoding))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L427"
        if ((@:checkr _u ?? throw "null pointer dereference")._passwordSet) {
            _s = (_s + (((":" : go.GoString) + go._internal.net.url.Url__escape._escape((@:checkr _u ?? throw "null pointer dereference")._password?.__copy__(), (5 : go._internal.net.url.Url_t_encoding.T_encoding))?.__copy__() : go.GoString))?.__copy__() : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L430"
        return _s?.__copy__();
    }
    @:keep
    @:tdfield
    static public function password( _u:go.Ref<go._internal.net.url.Url_userinfo.Userinfo>):{ var _0 : go.GoString; var _1 : Bool; } {
        @:recv var _u:go.Ref<go._internal.net.url.Url_userinfo.Userinfo> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L414"
        if (({
            final value = _u;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L415"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : false };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L417"
        return { _0 : (@:checkr _u ?? throw "null pointer dereference")._password?.__copy__(), _1 : (@:checkr _u ?? throw "null pointer dereference")._passwordSet };
    }
    @:keep
    @:tdfield
    static public function username( _u:go.Ref<go._internal.net.url.Url_userinfo.Userinfo>):go.GoString {
        @:recv var _u:go.Ref<go._internal.net.url.Url_userinfo.Userinfo> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L406"
        if (({
            final value = _u;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L407"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L409"
        return (@:checkr _u ?? throw "null pointer dereference")._username?.__copy__();
    }
}
