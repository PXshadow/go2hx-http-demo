package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _isJamoVT(_b:go.Slice<go.GoUInt8>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L383"
        return ((_b[(0 : go.GoInt)] == (225 : go.GoUInt8)) && ((_b[(1 : go.GoInt)] & (252 : go.GoUInt8) : go.GoUInt8) == (132 : go.GoUInt8)) : Bool);
    }
