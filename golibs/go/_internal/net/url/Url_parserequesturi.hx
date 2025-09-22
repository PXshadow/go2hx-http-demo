package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function parseRequestURI(_rawURL:go.GoString):{ var _0 : go.Ref<go._internal.net.url.Url_url.URL>; var _1 : go.Error; } {
        var __tmp__ = go._internal.net.url.Url__parse._parse(_rawURL?.__copy__(), true), _url:go.Ref<go._internal.net.url.Url_url.URL> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L489"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L490"
            return { _0 : null, _1 : go.Go.asInterface((go.Go.setRef((new go._internal.net.url.Url_error.Error(("parse" : go.GoString), _rawURL?.__copy__(), _err) : go._internal.net.url.Url_error.Error), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_errordoterror.__type__godot_internaldotnetdoturldotUrl_errordotError })) : go.Ref<go._internal.net.url.Url_error.Error>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_errordoterror.__type__godot_internaldotnetdoturldotUrl_errordotError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L492"
        return { _0 : _url, _1 : (null : go.Error) };
    }
