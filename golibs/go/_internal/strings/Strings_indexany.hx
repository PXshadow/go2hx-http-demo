package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function indexAny(_s:go.GoString, _chars:go.GoString):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L146"
        if (_chars == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L148"
            return (-1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L150"
        if ((_chars.length) == ((1 : go.GoInt))) {
            var _r = (_chars[(0 : go.GoInt)] : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L153"
            if ((_r >= (128 : go.GoInt32) : Bool)) {
                _r = (65533 : go.GoInt32);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L156"
            return go._internal.strings.Strings_indexrune.indexRune(_s?.__copy__(), _r);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L158"
        if (((_s.length) > (8 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L159"
            {
                var __tmp__ = go._internal.strings.Strings__makeasciiset._makeASCIISet(_chars?.__copy__()), _as:go._internal.strings.Strings_t_asciiset.T_asciiSet = __tmp__._0, _isASCII:Bool = __tmp__._1;
                if (_isASCII) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L160"
                    {
                        var _i = (0 : go.GoInt);
                        while ((_i < (_s.length) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L161"
                            if (_as._contains(_s[(_i : go.GoInt)])) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L162"
                                return _i;
                            };
                            _i++;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L165"
                    return (-1 : go.GoInt);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L168"
        if (_s != null) for (_i => _c in _s) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L169"
            if ((go._internal.strings.Strings_indexrune.indexRune(_chars?.__copy__(), _c) >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L170"
                return _i;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L173"
        return (-1 : go.GoInt);
    }
