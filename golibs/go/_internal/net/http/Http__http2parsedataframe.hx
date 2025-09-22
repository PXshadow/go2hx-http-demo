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
function _http2parseDataFrame(_fc:go.Ref<go._internal.net.http.Http_t_http2framecache.T_http2frameCache>, _fh:go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader, _countError:go.GoString -> Void, _payload:go.Slice<go.GoUInt8>):{ var _0 : go._internal.net.http.Http_t_http2frame.T_http2Frame; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1999"
        if (_fh.streamID == ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2005"
            _countError(("frame_data_stream_0" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2006"
            return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : go.Go.asInterface((new go._internal.net.http.Http_t_http2connerror.T_http2connError((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), ("DATA frame with stream ID 0" : go.GoString)) : go._internal.net.http.Http_t_http2connerror.T_http2connError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connerrordott_http2connerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connerrordotT_http2connError) };
        };
        var _f = _fc._getDataFrame();
        (@:checkr _f ?? throw "null pointer dereference")._http2FrameHeader = _fh?.__copy__();
        var _padSize:go.GoUInt8 = (0 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2012"
        if (_fh.flags.has((8 : go._internal.net.http.Http_t_http2flags.T_http2Flags))) {
            var _err:go.Error = (null : go.Error);
            {
                var __tmp__ = go._internal.net.http.Http__http2readbyte._http2readByte(_payload);
                _payload = @:tmpset0 __tmp__._0;
                _padSize = @:tmpset0 __tmp__._1;
                _err = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2015"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2016"
                _countError(("frame_data_pad_byte_short" : go.GoString));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2017"
                return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2020"
        if (((_padSize : go.GoInt) > (_payload.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2025"
            _countError(("frame_data_pad_too_big" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2026"
            return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : go.Go.asInterface((new go._internal.net.http.Http_t_http2connerror.T_http2connError((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), ("pad size larger than data payload" : go.GoString)) : go._internal.net.http.Http_t_http2connerror.T_http2connError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connerrordott_http2connerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connerrordotT_http2connError) };
        };
        (@:checkr _f ?? throw "null pointer dereference")._data = (_payload.__slice__(0, ((_payload.length) - (_padSize : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2029"
        return { _0 : go.Go.asInterface(_f, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2dataframedott_http2dataframe.__type__godot_internaldotnetdothttpdotHttp_t_http2dataframedotT_http2DataFrame })), _1 : (null : go.Error) };
    }
