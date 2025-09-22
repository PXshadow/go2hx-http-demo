package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function _splitHostPort(_hostPort:go.GoString):{ var _0 : go.GoString; var _1 : go.GoString; } {
        var _host = ("" : go.GoString), _port = ("" : go.GoString);
        _host = _hostPort?.__copy__();
        var _colon = (go._internal.strings.Strings_lastindexbyte.lastIndexByte(_host?.__copy__(), (58 : go.GoUInt8)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1163"
        if (((_colon != (-1 : go.GoInt)) && go._internal.net.url.Url__validoptionalport._validOptionalPort((_host.__slice__(_colon) : go.GoString)?.__copy__()) : Bool)) {
            {
                final __tmp__0 = (_host.__slice__(0, _colon) : go.GoString)?.__copy__();
                final __tmp__1 = (_host.__slice__((_colon + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
                _host = @:binopAssign __tmp__0;
                _port = @:binopAssign __tmp__1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1167"
        if ((go._internal.strings.Strings_hasprefix.hasPrefix(_host?.__copy__(), ("[" : go.GoString)) && go._internal.strings.Strings_hassuffix.hasSuffix(_host?.__copy__(), ("]" : go.GoString)) : Bool)) {
            _host = (_host.__slice__((1 : go.GoInt), ((_host.length) - (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1171"
        return { _0 : _host, _1 : _port };
    }
