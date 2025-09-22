package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function lastIndex(_s:go.GoString, _substr:go.GoString):go.GoInt {
        var _n = (_substr.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L82"
        if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L84"
            return (_s.length);
        } else if (_n == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L86"
            return go._internal.strings.Strings_lastindexbyte.lastIndexByte(_s?.__copy__(), _substr[(0 : go.GoInt)]);
        } else if (_n == ((_s.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L88"
            if (_substr == (_s)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L89"
                return (0 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L91"
            return (-1 : go.GoInt);
        } else if ((_n > (_s.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L93"
            return (-1 : go.GoInt);
        };
        var __tmp__ = go._internal.internal.bytealg.Bytealg_hashstrrev.hashStrRev(_substr?.__copy__()), _hashss:go.GoUInt32 = __tmp__._0, _pow:go.GoUInt32 = __tmp__._1;
        var _last = ((_s.length) - _n : go.GoInt);
        var _h:go.GoUInt32 = (0 : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L99"
        {
            var _i = ((_s.length) - (1 : go.GoInt) : go.GoInt);
            while ((_i >= _last : Bool)) {
                _h = ((_h * (16777619u32 : go.GoUInt32) : go.GoUInt32) + (_s[(_i : go.GoInt)] : go.GoUInt32) : go.GoUInt32);
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L102"
        if (((_h == _hashss) && ((_s.__slice__(_last) : go.GoString) == _substr) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L103"
            return _last;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L105"
        {
            var _i = (_last - (1 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                _h = (_h * ((16777619u32 : go.GoUInt32)) : go.GoUInt32);
_h = (_h + ((_s[(_i : go.GoInt)] : go.GoUInt32)) : go.GoUInt32);
_h = (_h - ((_pow * (_s[(_i + _n : go.GoInt)] : go.GoUInt32) : go.GoUInt32)) : go.GoUInt32);
//"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L109"
                if (((_h == _hashss) && ((_s.__slice__(_i, (_i + _n : go.GoInt)) : go.GoString) == _substr) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L110"
                    return _i;
                };
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L113"
        return (-1 : go.GoInt);
    }
