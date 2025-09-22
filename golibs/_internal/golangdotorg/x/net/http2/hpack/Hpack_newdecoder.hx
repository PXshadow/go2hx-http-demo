package _internal.golangdotorg.x.net.http2.hpack;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function newDecoder(_maxDynamicTableSize:go.GoUInt32, _emitFunc:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField -> Void):go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> {
        var _d = (go.Go.setRef(({ _emit : _emitFunc, _emitEnabled : true, _firstField : true } : _internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_decoderdotdecoder.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_decoderdotDecoder })) : go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L108"
        (@:checkr _d ?? throw "null pointer dereference")._dynTab._table._init();
        (@:checkr _d ?? throw "null pointer dereference")._dynTab._allowedMaxSize = _maxDynamicTableSize;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L110"
        (@:checkr _d ?? throw "null pointer dereference")._dynTab._setMaxSize(_maxDynamicTableSize);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http2/hpack/hpack.go#L111"
        return _d;
    }
