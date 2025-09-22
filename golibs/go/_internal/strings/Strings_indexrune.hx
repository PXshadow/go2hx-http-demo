package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function indexRune(_s:go.GoString, _r:go.GoInt32):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L126"
        if ((((0 : go.GoInt32) <= _r : Bool) && (_r < (128 : go.GoInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L128"
            return go._internal.strings.Strings_indexbyte.indexByte(_s?.__copy__(), (_r : go.GoUInt8));
        } else if (_r == ((65533 : go.GoInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L130"
            if (_s != null) for (_i => _r in _s) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L131"
                if (_r == ((65533 : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L132"
                    return _i;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L135"
            return (-1 : go.GoInt);
        } else if (!go._internal.unicode.utf8.Utf8_validrune.validRune(_r)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L137"
            return (-1 : go.GoInt);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/strings.go#L139"
            return go._internal.strings.Strings_index.index(_s?.__copy__(), (_r : go.GoString)?.__copy__());
        };
    }
