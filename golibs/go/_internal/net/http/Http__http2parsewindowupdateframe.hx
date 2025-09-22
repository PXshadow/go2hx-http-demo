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
function _http2parseWindowUpdateFrame(__12:go.Ref<go._internal.net.http.Http_t_http2framecache.T_http2frameCache>, _fh:go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader, _countError:go.GoString -> Void, _p:go.Slice<go.GoUInt8>):{ var _0 : go._internal.net.http.Http_t_http2frame.T_http2Frame; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2354"
        if ((_p.length) != ((4 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2355"
            _countError(("frame_windowupdate_bad_len" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2356"
            return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : go.Go.asInterface(((6u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError) };
        };
        var _inc = (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint32((_p.__slice__(0, (4 : go.GoInt)) : go.Slice<go.GoUInt8>)) & (2147483647u32 : go.GoUInt32) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2359"
        if (_inc == ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2366"
            if (_fh.streamID == ((0u32 : go.GoUInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2367"
                _countError(("frame_windowupdate_zero_inc_conn" : go.GoString));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2368"
                return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : go.Go.asInterface(((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2370"
            _countError(("frame_windowupdate_zero_inc_stream" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2371"
            return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : go.Go.asInterface(go._internal.net.http.Http__http2streamerror._http2streamError(_fh.streamID, (1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode)), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2373"
        return { _0 : go.Go.asInterface((go.Go.setRef(({ _http2FrameHeader : _fh?.__copy__(), increment : _inc } : go._internal.net.http.Http_t_http2windowupdateframe.T_http2WindowUpdateFrame), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2windowupdateframedott_http2windowupdateframe.__type__godot_internaldotnetdothttpdotHttp_t_http2windowupdateframedotT_http2WindowUpdateFrame })) : go.Ref<go._internal.net.http.Http_t_http2windowupdateframe.T_http2WindowUpdateFrame>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2windowupdateframedott_http2windowupdateframe.__type__godot_internaldotnetdothttpdotHttp_t_http2windowupdateframedotT_http2WindowUpdateFrame })), _1 : (null : go.Error) };
    }
