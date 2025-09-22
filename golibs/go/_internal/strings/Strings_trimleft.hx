package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function trimLeft(_s:go.GoString, _cutset:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L914"
        if (((_s == (go.Go.str() : go.GoString)) || (_cutset == (go.Go.str() : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L915"
            return _s?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L917"
        if (((_cutset.length == (1 : go.GoInt)) && (_cutset[(0 : go.GoInt)] < (128 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L918"
            return go._internal.strings.Strings__trimleftbyte._trimLeftByte(_s?.__copy__(), _cutset[(0 : go.GoInt)])?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L920"
        {
            var __tmp__ = go._internal.strings.Strings__makeasciiset._makeASCIISet(_cutset?.__copy__()), _as:go._internal.strings.Strings_t_asciiset.T_asciiSet = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L921"
                return go._internal.strings.Strings__trimleftascii._trimLeftASCII(_s?.__copy__(), (go.Go.setRef(_as, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_asciisetdott_asciiset.__type__godot_internaldotstringsdotStrings_t_asciisetdotT_asciiSet })) : go.Ref<go._internal.strings.Strings_t_asciiset.T_asciiSet>))?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L923"
        return go._internal.strings.Strings__trimleftunicode._trimLeftUnicode(_s?.__copy__(), _cutset?.__copy__())?.__copy__();
    }
