package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function newEncoder(_w:go._internal.io.Io_writer.Writer):go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_encoder.Encoder> {
        var _e = (go.Go.setRef(({ _minSize : (-1u32 : go.GoUInt32), _maxSizeLimit : (4096u32 : go.GoUInt32), _tableSizeUpdate : false, _w : _w } : _internal.golangdotorg.x.net.http2.hpack.Hpack_encoder.Encoder), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_encoderdotencoder.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_encoderdotEncoder })) : go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_encoder.Encoder>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/encode.go#L42"
        (@:checkr _e ?? throw "null pointer dereference")._dynTab._table._init();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/encode.go#L43"
        (@:checkr _e ?? throw "null pointer dereference")._dynTab._setMaxSize((4096u32 : go.GoUInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/encode.go#L44"
        return _e;
    }
