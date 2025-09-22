package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function _escape(_s:go.GoString, _mode:go._internal.net.url.Url_t_encoding.T_encoding):go.GoString {
        var __tv0 = (0 : go.GoInt), __tv1 = (0 : go.GoInt);
var _hexCount = __tv1, _spaceCount = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L287"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L289"
                if (go._internal.net.url.Url__shouldescape._shouldEscape(_c, _mode)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L290"
                    if (((_c == (32 : go.GoUInt8)) && (_mode == (6 : go._internal.net.url.Url_t_encoding.T_encoding)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L291"
                        _spaceCount++;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L293"
                        _hexCount++;
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L298"
        if (((_spaceCount == (0 : go.GoInt)) && (_hexCount == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L299"
            return _s?.__copy__();
        };
        var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(64, 64).__setNumber32__();
        var _t:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        var _required = ((_s.length) + ((2 : go.GoInt) * _hexCount : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L306"
        if ((_required <= (_buf.length) : Bool)) {
            _t = (_buf.__slice__(0, _required) : go.Slice<go.GoUInt8>);
        } else {
            _t = (new go.Slice<go.GoUInt8>((_required : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L312"
        if (_hexCount == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L313"
            _t.__copyTo__(_s);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L314"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (_s.length) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L315"
                    if (_s[(_i : go.GoInt)] == ((32 : go.GoUInt8))) {
                        _t[(_i : go.GoInt)] = (43 : go.GoUInt8);
                    };
                    _i++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L319"
            return (_t : go.GoString)?.__copy__();
        };
        var _j = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L323"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L324"
                {
                    var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
                    if (((_c == (32 : go.GoUInt8)) && (_mode == (6 : go._internal.net.url.Url_t_encoding.T_encoding)) : Bool)) {
                        _t[(_j : go.GoInt)] = (43 : go.GoUInt8);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L327"
                        _j++;
                    } else if (go._internal.net.url.Url__shouldescape._shouldEscape(_c, _mode)) {
                        _t[(_j : go.GoInt)] = (37 : go.GoUInt8);
                        _t[(_j + (1 : go.GoInt) : go.GoInt)] = ("0123456789ABCDEF" : go.GoString)[((_c >> (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)];
                        _t[(_j + (2 : go.GoInt) : go.GoInt)] = ("0123456789ABCDEF" : go.GoString)[((_c & (15 : go.GoUInt8) : go.GoUInt8) : go.GoInt)];
                        _j = (_j + ((3 : go.GoInt)) : go.GoInt);
                    } else {
                        _t[(_j : go.GoInt)] = _s[(_i : go.GoInt)];
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L335"
                        _j++;
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L338"
        return (_t : go.GoString)?.__copy__();
    }
