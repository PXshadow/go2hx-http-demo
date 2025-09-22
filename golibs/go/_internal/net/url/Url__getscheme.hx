package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function _getScheme(_rawURL:go.GoString):{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } {
        var _scheme = ("" : go.GoString), _path = ("" : go.GoString), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L437"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_rawURL.length) : Bool)) {
                var _c = (_rawURL[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L439"
                if (((((97 : go.GoUInt8) <= _c : Bool) && (_c <= (122 : go.GoUInt8) : Bool) : Bool) || (((65 : go.GoUInt8) <= _c : Bool) && (_c <= (90 : go.GoUInt8) : Bool) : Bool) : Bool)) {} else if (((((((48 : go.GoUInt8) <= _c : Bool) && (_c <= (57 : go.GoUInt8) : Bool) : Bool) || _c == ((43 : go.GoUInt8)) : Bool) || _c == ((45 : go.GoUInt8)) : Bool) || (_c == (46 : go.GoUInt8)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L443"
                    if (_i == ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L444"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString).__copy__(), _1 : _rawURL.__copy__(), _2 : (null : go.Error) };
                            _scheme = __tmp__._0;
                            _path = __tmp__._1;
                            _err = __tmp__._2;
                            __tmp__;
                        };
                    };
                } else if (_c == ((58 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L447"
                    if (_i == ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L448"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString).__copy__(), _1 : (go.Go.str() : go.GoString).__copy__(), _2 : go._internal.errors.Errors_new_.new_(("missing protocol scheme" : go.GoString)) };
                            _scheme = __tmp__._0;
                            _path = __tmp__._1;
                            _err = __tmp__._2;
                            __tmp__;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L450"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } = { _0 : (_rawURL.__slice__(0, _i) : go.GoString).__copy__(), _1 : (_rawURL.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString).__copy__(), _2 : (null : go.Error) };
                        _scheme = __tmp__._0;
                        _path = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L454"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString).__copy__(), _1 : _rawURL.__copy__(), _2 : (null : go.Error) };
                        _scheme = __tmp__._0;
                        _path = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L457"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : go.Error; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : _rawURL?.__copy__(), _2 : (null : go.Error) };
            _scheme = __tmp__._0;
            _path = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
