package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function parse(_rawURL:go.GoString):{ var _0 : go.Ref<go._internal.net.url.Url_url.URL>; var _1 : go.Error; } {
        var __tmp__ = go._internal.strings.Strings_cut.cut(_rawURL?.__copy__(), ("#" : go.GoString)), _u:go.GoString = __tmp__._0, _frag:go.GoString = __tmp__._1, __0:Bool = __tmp__._2;
        var __tmp__ = go._internal.net.url.Url__parse._parse(_u?.__copy__(), false), _url:go.Ref<go._internal.net.url.Url_url.URL> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L470"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L471"
            return { _0 : null, _1 : go.Go.asInterface((go.Go.setRef((new go._internal.net.url.Url_error.Error(("parse" : go.GoString), _u?.__copy__(), _err) : go._internal.net.url.Url_error.Error), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_errordoterror.__type__godot_internaldotnetdoturldotUrl_errordotError })) : go.Ref<go._internal.net.url.Url_error.Error>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_errordoterror.__type__godot_internaldotnetdoturldotUrl_errordotError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L473"
        if (_frag == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L474"
            return { _0 : _url, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L476"
        {
            _err = _url._setFragment(_frag?.__copy__());
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L477"
                return { _0 : null, _1 : go.Go.asInterface((go.Go.setRef((new go._internal.net.url.Url_error.Error(("parse" : go.GoString), _rawURL?.__copy__(), _err) : go._internal.net.url.Url_error.Error), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_errordoterror.__type__godot_internaldotnetdoturldotUrl_errordotError })) : go.Ref<go._internal.net.url.Url_error.Error>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_errordoterror.__type__godot_internaldotnetdoturldotUrl_errordotError })) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L479"
        return { _0 : _url, _1 : (null : go.Error) };
    }
