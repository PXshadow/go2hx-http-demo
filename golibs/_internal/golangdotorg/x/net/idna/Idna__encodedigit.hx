package _internal.golangdotorg.x.net.idna;
import _internal.golangdotorg.x.text.secure.bidirule.Bidirule;
import go._internal.unicode.utf8.Utf8;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
function _encodeDigit(_digit:go.GoInt32):go.GoUInt8 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L194"
        if ((((0 : go.GoInt32) <= _digit : Bool) && (_digit < (26 : go.GoInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L196"
            return ((_digit + (97 : go.GoInt32) : go.GoInt32) : go.GoUInt8);
        } else if ((((26 : go.GoInt32) <= _digit : Bool) && (_digit < (36 : go.GoInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L198"
            return ((_digit + (22 : go.GoInt32) : go.GoInt32) : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L200"
        throw new go.AnyInterface(("idna: internal error in punycode encoding" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
