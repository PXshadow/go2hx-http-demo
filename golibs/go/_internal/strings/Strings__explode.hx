package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function _explode(_s:go.GoString, _n:go.GoInt):go.Slice<go.GoString> {
        var _l = (go._internal.unicode.utf8.Utf8_runecountinstring.runeCountInString(_s?.__copy__()) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L23"
        if (((_n < (0 : go.GoInt) : Bool) || (_n > _l : Bool) : Bool)) {
            _n = _l;
        };
        var _a = (new go.Slice<go.GoString>((_n : go.GoInt).toBasic(), 0).__setString__() : go.Slice<go.GoString>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L27"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_n - (1 : go.GoInt) : go.GoInt) : Bool)) {
                var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString(_s.__copy__()), __0:go.GoInt32 = __tmp__._0, _size:go.GoInt = __tmp__._1;
_a[(_i : go.GoInt)] = (_s.__slice__(0, _size) : go.GoString).__copy__();
_s = (_s.__slice__(_size) : go.GoString).__copy__();
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L32"
        if ((_n > (0 : go.GoInt) : Bool)) {
            _a[(_n - (1 : go.GoInt) : go.GoInt)] = _s?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L35"
        return _a;
    }
