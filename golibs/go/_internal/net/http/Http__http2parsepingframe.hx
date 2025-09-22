package go._internal.net.http;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.time.Time;
import go._internal.os.Os;
import go._internal.bufio.Bufio;
import go._internal.syscall.js.Js;
import go._internal.internal.godebug.Godebug;
import go._internal.net.http.internal.Internal;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.log.Log;
import go._internal.fmt.Fmt;
import go._internal.context.Context;
import go._internal.encoding.base64.Base64;
import go._internal.net.http.internal.ascii.Ascii;
import go._internal.net.textproto.Textproto;
import go._internal.strconv.Strconv;
import go._internal.net.Net;
import go._internal.io.fs.Fs;
import go._internal.sort.Sort;
import go._internal.mime.Mime;
import go._internal.path.filepath.Filepath;
import go._internal.mime.multipart.Multipart;
import go._internal.path.Path;
import go._internal.encoding.binary.Binary;
import go._internal.runtime.Runtime;
import go._internal.bytes.Bytes;
import _internal.golangdotorg.x.net.http.httpguts.Httpguts;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.net.http.httptrace.Httptrace;
import go._internal.net.url.Url;
import _internal.golangdotorg.x.net.http.httpproxy.Httpproxy;
import _internal.golangdotorg.x.net.http2.hpack.Hpack;
import go._internal.sync.atomic_.Atomic_;
import go._internal.math.rand.Rand;
import go._internal.sync.Sync;
import go._internal.compress.gzip.Gzip;
import go._internal.crypto.tls.Tls;
import go._internal.container.list.List;
import go._internal.internal.safefilepath.Safefilepath;
function _http2parsePingFrame(__12:go.Ref<go._internal.net.http.Http_t_http2framecache.T_http2frameCache>, _fh:go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader, _countError:go.GoString -> Void, _payload:go.Slice<go.GoUInt8>):{ var _0 : go._internal.net.http.Http_t_http2frame.T_http2Frame; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2259"
        if ((_payload.length) != ((8 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2260"
            _countError(("frame_ping_length" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2261"
            return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : go.Go.asInterface(((6u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2263"
        if (_fh.streamID != ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2264"
            _countError(("frame_ping_has_stream" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2265"
            return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : go.Go.asInterface(((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError) };
        };
        var _f = (go.Go.setRef(({ _http2FrameHeader : _fh?.__copy__() } : go._internal.net.http.Http_t_http2pingframe.T_http2PingFrame), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2pingframedott_http2pingframe.__type__godot_internaldotnetdothttpdotHttp_t_http2pingframedotT_http2PingFrame })) : go.Ref<go._internal.net.http.Http_t_http2pingframe.T_http2PingFrame>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2268"
        ((@:checkr _f ?? throw "null pointer dereference").data.__slice__(0) : go.Slice<go.GoUInt8>).__copyTo__(_payload);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2269"
        return { _0 : go.Go.asInterface(_f, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2pingframedott_http2pingframe.__type__godot_internaldotnetdothttpdotHttp_t_http2pingframedotT_http2PingFrame })), _1 : (null : go.Error) };
    }
