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
function _http2parsePriorityFrame(__12:go.Ref<go._internal.net.http.Http_t_http2framecache.T_http2frameCache>, _fh:go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader, _countError:go.GoString -> Void, _payload:go.Slice<go.GoUInt8>):{ var _0 : go._internal.net.http.Http_t_http2frame.T_http2Frame; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2564"
        if (_fh.streamID == ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2565"
            _countError(("frame_priority_zero_stream" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2566"
            return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : go.Go.asInterface((new go._internal.net.http.Http_t_http2connerror.T_http2connError((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), ("PRIORITY frame with stream ID 0" : go.GoString)) : go._internal.net.http.Http_t_http2connerror.T_http2connError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connerrordott_http2connerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connerrordotT_http2connError) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2568"
        if ((_payload.length) != ((5 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2569"
            _countError(("frame_priority_bad_length" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2570"
            return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : go.Go.asInterface((new go._internal.net.http.Http_t_http2connerror.T_http2connError((6u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), go._internal.fmt.Fmt_sprintf.sprintf(("PRIORITY frame payload size was %d; want 5" : go.GoString), new go.AnyInterface((_payload.length), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))))?.__copy__()) : go._internal.net.http.Http_t_http2connerror.T_http2connError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connerrordott_http2connerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connerrordotT_http2connError) };
        };
        var _v = (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint32((_payload.__slice__(0, (4 : go.GoInt)) : go.Slice<go.GoUInt8>)) : go.GoUInt32);
        var _streamID = (_v & (2147483647u32 : go.GoUInt32) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2574"
        return { _0 : go.Go.asInterface((go.Go.setRef(({ _http2FrameHeader : _fh?.__copy__(), _http2PriorityParam : ({ weight : _payload[(4 : go.GoInt)], streamDep : _streamID, exclusive : _streamID != (_v) } : go._internal.net.http.Http_t_http2priorityparam.T_http2PriorityParam) } : go._internal.net.http.Http_t_http2priorityframe.T_http2PriorityFrame), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2priorityframedott_http2priorityframe.__type__godot_internaldotnetdothttpdotHttp_t_http2priorityframedotT_http2PriorityFrame })) : go.Ref<go._internal.net.http.Http_t_http2priorityframe.T_http2PriorityFrame>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2priorityframedott_http2priorityframe.__type__godot_internaldotnetdothttpdotHttp_t_http2priorityframedotT_http2PriorityFrame })), _1 : (null : go.Error) };
    }
