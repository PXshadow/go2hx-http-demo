package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
function _isHangulString(_b:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L359"
        if (((_b.length) < (3 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L360"
            return false;
        };
        var _b0 = (_b[(0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L363"
        if ((_b0 < (234 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L364"
            return false;
        };
        var _b1 = (_b[(1 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L367"
        if (_b0 == ((234 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L369"
            return (_b1 >= (176 : go.GoUInt8) : Bool);
        } else if ((_b0 < (237 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L371"
            return true;
        } else if ((_b0 > (237 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L373"
            return false;
        } else if ((_b1 < (158 : go.GoUInt8) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L375"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/unicode/norm/composition.go#L377"
        return ((_b1 == (158 : go.GoUInt8)) && (_b[(2 : go.GoInt)] < (164 : go.GoUInt8) : Bool) : Bool);
    }
