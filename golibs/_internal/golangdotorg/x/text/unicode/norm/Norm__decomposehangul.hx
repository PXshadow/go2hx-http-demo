package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _decomposeHangul(_buf:go.Slice<go.GoUInt8>, _r:go.GoInt32):go.GoInt {
        {};
        _r = (_r - ((44032 : go.GoInt32)) : go.GoInt32);
        var _x = (_r % (28 : go.GoInt32) : go.GoInt32);
        _r = (_r / ((28 : go.GoInt32)) : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L399"
        go._internal.unicode.utf8.Utf8_encoderune.encodeRune(_buf, ((4352 : go.GoInt32) + (_r / (21 : go.GoInt32) : go.GoInt32) : go.GoInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L400"
        go._internal.unicode.utf8.Utf8_encoderune.encodeRune((_buf.__slice__((3 : go.GoInt)) : go.Slice<go.GoUInt8>), ((4449 : go.GoInt32) + (_r % (21 : go.GoInt32) : go.GoInt32) : go.GoInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L401"
        if (_x != ((0 : go.GoInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L402"
            go._internal.unicode.utf8.Utf8_encoderune.encodeRune((_buf.__slice__((6 : go.GoInt)) : go.Slice<go.GoUInt8>), ((4519 : go.GoInt32) + _x : go.GoInt32));
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L403"
            return (9 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L405"
        return (6 : go.GoInt);
    }
