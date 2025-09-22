package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function toValidUTF8(_s:go.GoString, _replacement:go.GoString):go.GoString {
        var _b:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L707"
        if (_s != null) for (_i => _c in _s) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L708"
            if (_c != ((65533 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L709"
                continue;
            };
            var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString((_s.__slice__(_i) : go.GoString)?.__copy__()), __0:go.GoInt32 = __tmp__._0, _wid:go.GoInt = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L713"
            if (_wid == ((1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L714"
                _b.grow(((_s.length) + (_replacement.length) : go.GoInt));
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L715"
                _b.writeString((_s.__slice__(0, _i) : go.GoString)?.__copy__());
                _s = (_s.__slice__(_i) : go.GoString)?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L717"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L722"
        if (_b.cap() == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L723"
            return _s?.__copy__();
        };
        var _invalid = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L727"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L729"
                if ((_c < (128 : go.GoUInt8) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L730"
                    _i++;
                    _invalid = false;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L732"
                    _b.writeByte(_c);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L733"
                    continue;
                };
                var __tmp__ = go._internal.unicode.utf8.Utf8_decoderuneinstring.decodeRuneInString((_s.__slice__(_i) : go.GoString)?.__copy__()), __0:go.GoInt32 = __tmp__._0, _wid:go.GoInt = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L736"
                if (_wid == ((1 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L737"
                    _i++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L738"
                    if (!_invalid) {
                        _invalid = true;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L740"
                        _b.writeString(_replacement?.__copy__());
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L742"
                    continue;
                };
                _invalid = false;
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L745"
                _b.writeString((_s.__slice__(_i, (_i + _wid : go.GoInt)) : go.GoString)?.__copy__());
                _i = (_i + (_wid) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L749"
        return (_b.string() : go.GoString)?.__copy__();
    }
