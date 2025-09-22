package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _isHangulWithoutJamoT(_b:go.Slice<go.GoUInt8>):Bool {
        var __tmp__ = go._internal.unicode.utf8.Utf8_decoderune.decodeRune(_b), _c:go.GoInt32 = __tmp__._0, __0:go.GoInt = __tmp__._1;
        _c = (_c - ((44032 : go.GoInt32)) : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L389"
        return ((_c < (11172 : go.GoInt32) : Bool) && ((_c % (28 : go.GoInt32) : go.GoInt32) == (0 : go.GoInt32)) : Bool);
    }
