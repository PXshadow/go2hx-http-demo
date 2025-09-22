package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function _encodeTypeByte(_indexing:Bool, _sensitive:Bool):go.GoUInt8 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/encode.go#L238"
        if (_sensitive) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/encode.go#L239"
            return (16 : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/encode.go#L241"
        if (_indexing) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/encode.go#L242"
            return (64 : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/encode.go#L244"
        return (0 : go.GoUInt8);
    }
