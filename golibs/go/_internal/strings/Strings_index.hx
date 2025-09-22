package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function index(_s:go.GoString, _substr:go.GoString):go.GoInt {
        var _n = (_substr.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1196"
        if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1198"
            return (0 : go.GoInt);
        } else if (_n == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1200"
            return go._internal.strings.Strings_indexbyte.indexByte(_s?.__copy__(), _substr[(0 : go.GoInt)]);
        } else if (_n == ((_s.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1202"
            if (_substr == (_s)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1203"
                return (0 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1205"
            return (-1 : go.GoInt);
        } else if ((_n > (_s.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1207"
            return (-1 : go.GoInt);
        } else if ((_n <= go._internal.internal.bytealg.Bytealg_maxlen.maxLen : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1210"
            if (((_s.length) <= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1211"
                return go._internal.internal.bytealg.Bytealg_indexstring.indexString(_s?.__copy__(), _substr?.__copy__());
            };
            var _c0 = (_substr[(0 : go.GoInt)] : go.GoUInt8);
            var _c1 = (_substr[(1 : go.GoInt)] : go.GoUInt8);
            var _i = (0 : go.GoInt);
            var _t = (((_s.length) - _n : go.GoInt) + (1 : go.GoInt) : go.GoInt);
            var _fails = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1218"
            while ((_i < _t : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1219"
                if (_s[(_i : go.GoInt)] != (_c0)) {
                    var _o = (go._internal.strings.Strings_indexbyte.indexByte((_s.__slice__((_i + (1 : go.GoInt) : go.GoInt), _t) : go.GoString)?.__copy__(), _c0) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1223"
                    if ((_o < (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1224"
                        return (-1 : go.GoInt);
                    };
                    _i = (_i + ((_o + (1 : go.GoInt) : go.GoInt)) : go.GoInt);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1228"
                if (((_s[(_i + (1 : go.GoInt) : go.GoInt)] == _c1) && ((_s.__slice__(_i, (_i + _n : go.GoInt)) : go.GoString) == _substr) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1229"
                    return _i;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1231"
                _fails++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1232"
                _i++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1234"
                if ((_fails > go._internal.internal.bytealg.Bytealg_cutover.cutover(_i) : Bool)) {
                    var _r = (go._internal.internal.bytealg.Bytealg_indexstring.indexString((_s.__slice__(_i) : go.GoString)?.__copy__(), _substr?.__copy__()) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1236"
                    if ((_r >= (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1237"
                        return (_r + _i : go.GoInt);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1239"
                    return (-1 : go.GoInt);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1242"
            return (-1 : go.GoInt);
        };
        var _c0 = (_substr[(0 : go.GoInt)] : go.GoUInt8);
        var _c1 = (_substr[(1 : go.GoInt)] : go.GoUInt8);
        var _i = (0 : go.GoInt);
        var _t = (((_s.length) - _n : go.GoInt) + (1 : go.GoInt) : go.GoInt);
        var _fails = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1249"
        while ((_i < _t : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1250"
            if (_s[(_i : go.GoInt)] != (_c0)) {
                var _o = (go._internal.strings.Strings_indexbyte.indexByte((_s.__slice__((_i + (1 : go.GoInt) : go.GoInt), _t) : go.GoString)?.__copy__(), _c0) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1252"
                if ((_o < (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1253"
                    return (-1 : go.GoInt);
                };
                _i = (_i + ((_o + (1 : go.GoInt) : go.GoInt)) : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1257"
            if (((_s[(_i + (1 : go.GoInt) : go.GoInt)] == _c1) && ((_s.__slice__(_i, (_i + _n : go.GoInt)) : go.GoString) == _substr) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1258"
                return _i;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1260"
            _i++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1261"
            _fails++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1262"
            if (((_fails >= ((4 : go.GoInt) + (_i >> (4i64 : go.GoUInt64) : go.GoInt) : go.GoInt) : Bool) && (_i < _t : Bool) : Bool)) {
                var _j = (go._internal.internal.bytealg.Bytealg_indexrabinkarp.indexRabinKarp((_s.__slice__(_i) : go.GoString)?.__copy__(), _substr?.__copy__()) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1265"
                if ((_j < (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1266"
                    return (-1 : go.GoInt);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1268"
                return (_i + _j : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1271"
        return (-1 : go.GoInt);
    }
