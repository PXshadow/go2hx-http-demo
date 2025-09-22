package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function count(_s:go.GoString, _substr:go.GoString):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L42"
        if ((_substr.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L43"
            return (go._internal.unicode.utf8.Utf8_runecountinstring.runeCountInString(_s?.__copy__()) + (1 : go.GoInt) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L45"
        if ((_substr.length) == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L46"
            return go._internal.internal.bytealg.Bytealg_countstring.countString(_s?.__copy__(), _substr[(0 : go.GoInt)]);
        };
        var _n = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L49"
        while (true) {
            var _i = (go._internal.strings.Strings_index.index(_s?.__copy__(), _substr?.__copy__()) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L51"
            if (_i == ((-1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L52"
                return _n;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L54"
            _n++;
            _s = (_s.__slice__((_i + (_substr.length) : go.GoInt)) : go.GoString)?.__copy__();
        };
    }
