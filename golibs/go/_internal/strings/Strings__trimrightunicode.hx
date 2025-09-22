package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function _trimRightUnicode(_s:go.GoString, _cutset:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L992"
        while (((_s.length) > (0 : go.GoInt) : Bool)) {
            var __tv0 = (_s[((_s.length) - (1 : go.GoInt) : go.GoInt)] : go.GoInt32), __tv1 = (1 : go.GoInt);
var _n = __tv1, _r = __tv0;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L994"
            if ((_r >= (128 : go.GoInt32) : Bool)) {
                {
                    var __tmp__ = go._internal.unicode.utf8.Utf8_decodelastruneinstring.decodeLastRuneInString(_s?.__copy__());
                    _r = @:tmpset0 __tmp__._0;
                    _n = @:tmpset0 __tmp__._1;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L997"
            if (!go._internal.strings.Strings_containsrune.containsRune(_cutset?.__copy__(), _r)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L998"
                break;
            };
            _s = (_s.__slice__(0, ((_s.length) - _n : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L1002"
        return _s?.__copy__();
    }
