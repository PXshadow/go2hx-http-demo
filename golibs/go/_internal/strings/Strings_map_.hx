package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function map_(_mapping:go.GoInt32 -> go.GoInt32, _s:go.GoString):go.GoString {
        var _b:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L488"
        if (_s != null) for (_i => _c in _s) {
            var _r = (_mapping(_c) : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L490"
            if (((_r == _c) && (_c != (65533 : go.GoInt32)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L491"
                continue;
            };
            var _width:go.GoInt = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L495"
            if (_c == ((65533 : go.GoInt32))) {
                {
                    var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString((_s.__slice__(_i) : go.GoString)?.__copy__());
                    _c = @:tmpset0 __tmp__._0;
                    _width = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L497"
                if (((_width != (1 : go.GoInt)) && (_r == _c) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L498"
                    continue;
                };
            } else {
                _width = go._internal.unicode.utf8.Utf8_runelen.runeLen(_c);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L504"
            _b.grow(((_s.length) + (4 : go.GoInt) : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L505"
            _b.writeString((_s.__slice__(0, _i) : go.GoString)?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L506"
            if ((_r >= (0 : go.GoInt32) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L507"
                _b.writeRune(_r);
            };
            _s = (_s.__slice__((_i + _width : go.GoInt)) : go.GoString)?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L511"
            break;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L515"
        if (_b.cap() == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L516"
            return _s?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L519"
        if (_s != null) for (__0 => _c in _s) {
            var _r = (_mapping(_c) : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L522"
            if ((_r >= (0 : go.GoInt32) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L526"
                if ((_r < (128 : go.GoInt32) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L527"
                    _b.writeByte((_r : go.GoUInt8));
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L530"
                    _b.writeRune(_r);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L535"
        return (_b.string() : go.GoString)?.__copy__();
    }
