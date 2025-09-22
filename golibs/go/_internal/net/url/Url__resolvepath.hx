package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
function _resolvePath(_base:go.GoString, _ref:go.GoString):go.GoString {
        var _full:go.GoString = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L994"
        if (_ref == ((go.Go.str() : go.GoString))) {
            _full = _base?.__copy__();
        } else if (_ref[(0 : go.GoInt)] != ((47 : go.GoUInt8))) {
            var _i = (go._internal.strings.Strings_lastindex.lastIndex(_base?.__copy__(), ("/" : go.GoString)) : go.GoInt);
            _full = ((_base.__slice__(0, (_i + (1 : go.GoInt) : go.GoInt)) : go.GoString) + _ref?.__copy__() : go.GoString)?.__copy__();
        } else {
            _full = _ref?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1002"
        if (_full == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1003"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        var _elem:go.GoString = ("" : go.GoString), _dst:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder);
        var _first = (true : Bool);
        var _remaining = (_full?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1013"
        _dst.writeByte((47 : go.GoUInt8));
        var _found = (true : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1015"
        while (_found) {
            {
                var __tmp__ = go._internal.strings.Strings_cut.cut(_remaining?.__copy__(), ("/" : go.GoString));
                _elem = @:tmpset0 __tmp__._0?.__copy__();
                _remaining = @:tmpset0 __tmp__._1?.__copy__();
                _found = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1017"
            if (_elem == (("." : go.GoString))) {
                _first = false;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1020"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1023"
            if (_elem == ((".." : go.GoString))) {
                var _str = (((_dst.string() : go.GoString).__slice__((1 : go.GoInt)) : go.GoString)?.__copy__() : go.GoString);
                var _index = (go._internal.strings.Strings_lastindexbyte.lastIndexByte(_str?.__copy__(), (47 : go.GoUInt8)) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1028"
                _dst.reset();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1029"
                _dst.writeByte((47 : go.GoUInt8));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1030"
                if (_index == ((-1 : go.GoInt))) {
                    _first = true;
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1033"
                    _dst.writeString((_str.__slice__(0, _index) : go.GoString)?.__copy__());
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1036"
                if (!_first) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1037"
                    _dst.writeByte((47 : go.GoUInt8));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1039"
                _dst.writeString(_elem?.__copy__());
                _first = false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1044"
        if (((_elem == ("." : go.GoString)) || (_elem == (".." : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1045"
            _dst.writeByte((47 : go.GoUInt8));
        };
        var _r = ((_dst.string() : go.GoString)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1050"
        if ((((_r.length) > (1 : go.GoInt) : Bool) && (_r[(1 : go.GoInt)] == (47 : go.GoUInt8)) : Bool)) {
            _r = (_r.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1053"
        return _r?.__copy__();
    }
