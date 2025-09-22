package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function joinPath(_base:go.GoString, _elem:haxe.Rest<go.GoString>):{ var _0 : go.GoString; var _1 : go.Error; } {
        var _elem = new go.Slice<go.GoString>(_elem.length, 0, ..._elem);
        var _result = ("" : go.GoString), _err = (null : go.Error);
        var __tmp__ = go._internal.net.url.Url_parse.parse(_base?.__copy__()), _url:go.Ref<go._internal.net.url.Url_url.URL> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1260"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1261"
            return { _0 : _result, _1 : _err };
        };
        _result = (_url.joinPath(...(_elem : Array<go.GoString>)).string() : go.GoString)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1264"
        return { _0 : _result, _1 : _err };
    }
