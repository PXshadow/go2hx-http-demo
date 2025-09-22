package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function lastIndexAny(_s:go.GoString, _chars:go.GoString):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L180"
        if (_chars == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L182"
            return (-1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L184"
        if ((_s.length) == ((1 : go.GoInt))) {
            var _rc = (_s[(0 : go.GoInt)] : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L186"
            if ((_rc >= (128 : go.GoInt32) : Bool)) {
                _rc = (65533 : go.GoInt32);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L189"
            if ((go._internal.strings.Strings_indexrune.indexRune(_chars?.__copy__(), _rc) >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L190"
                return (0 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L192"
            return (-1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L194"
        if (((_s.length) > (8 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L195"
            {
                var __tmp__ = go._internal.strings.Strings__makeasciiset._makeASCIISet(_chars?.__copy__()), _as:go._internal.strings.Strings_t_asciiset.T_asciiSet = __tmp__._0, _isASCII:Bool = __tmp__._1;
                if (_isASCII) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L196"
                    {
                        var _i = ((_s.length) - (1 : go.GoInt) : go.GoInt);
                        while ((_i >= (0 : go.GoInt) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L197"
                            if (_as._contains(_s[(_i : go.GoInt)])) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L198"
                                return _i;
                            };
                            _i--;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L201"
                    return (-1 : go.GoInt);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L204"
        if ((_chars.length) == ((1 : go.GoInt))) {
            var _rc = (_chars[(0 : go.GoInt)] : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L206"
            if ((_rc >= (128 : go.GoInt32) : Bool)) {
                _rc = (65533 : go.GoInt32);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L209"
            {
                var _i = (_s.length : go.GoInt);
                while ((_i > (0 : go.GoInt) : Bool)) {
                    var __tmp__ = go._internal.unicode.utf8.Utf8_decodelastruneinstring.decodeLastRuneInString((_s.__slice__(0, _i) : go.GoString)?.__copy__()), _r:go.GoInt32 = __tmp__._0, _size:go.GoInt = __tmp__._1;
                    _i = (_i - (_size) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L212"
                    if (_rc == (_r)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L213"
                        return _i;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L216"
            return (-1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L218"
        {
            var _i = (_s.length : go.GoInt);
            while ((_i > (0 : go.GoInt) : Bool)) {
                var __tmp__ = go._internal.unicode.utf8.Utf8_decodelastruneinstring.decodeLastRuneInString((_s.__slice__(0, _i) : go.GoString)?.__copy__()), _r:go.GoInt32 = __tmp__._0, _size:go.GoInt = __tmp__._1;
                _i = (_i - (_size) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L221"
                if ((go._internal.strings.Strings_indexrune.indexRune(_chars?.__copy__(), _r) >= (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L222"
                    return _i;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L225"
        return (-1 : go.GoInt);
    }
