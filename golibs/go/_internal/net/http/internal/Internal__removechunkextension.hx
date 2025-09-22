package go._internal.net.http.internal;
import go._internal.errors.Errors;
import go._internal.bufio.Bufio;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.fmt.Fmt;
function _removeChunkExtension(_p:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        {
            var __tmp__ = go._internal.bytes.Bytes_cut.cut(_p, go._internal.net.http.internal.Internal__semi._semi);
            _p = @:tmpset0 __tmp__._0;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L176"
        return { _0 : _p, _1 : (null : go.Error) };
    }
