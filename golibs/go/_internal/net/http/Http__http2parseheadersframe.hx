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
function _http2parseHeadersFrame(__12:go.Ref<go._internal.net.http.Http_t_http2framecache.T_http2frameCache>, _fh:go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader, _countError:go.GoString -> Void, _p:go.Slice<go.GoUInt8>):{ var _0 : go._internal.net.http.Http_t_http2frame.T_http2Frame; var _1 : go.Error; } {
        var _0 = (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _err = (null : go.Error);
        var _hf = (go.Go.setRef(({ _http2FrameHeader : _fh?.__copy__() } : go._internal.net.http.Http_t_http2headersframe.T_http2HeadersFrame), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2headersframedott_http2headersframe.__type__godot_internaldotnetdothttpdotHttp_t_http2headersframedotT_http2HeadersFrame })) : go.Ref<go._internal.net.http.Http_t_http2headersframe.T_http2HeadersFrame>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2425"
        if (_fh.streamID == ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2430"
            _countError(("frame_headers_zero_stream" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2431"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.http.Http_t_http2frame.T_http2Frame; var _1 : go.Error; } = { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : go.Go.asInterface((new go._internal.net.http.Http_t_http2connerror.T_http2connError((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), ("HEADERS frame with stream ID 0" : go.GoString)) : go._internal.net.http.Http_t_http2connerror.T_http2connError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connerrordott_http2connerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connerrordotT_http2connError) };
                _0 = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _padLength:go.GoUInt8 = (0 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2434"
        if (_fh.flags.has((8 : go._internal.net.http.Http_t_http2flags.T_http2Flags))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2435"
            {
                {
                    var __tmp__ = go._internal.net.http.Http__http2readbyte._http2readByte(_p);
                    _p = @:tmpset0 __tmp__._0;
                    _padLength = @:tmpset0 __tmp__._1;
                    _err = @:tmpset0 __tmp__._2;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2436"
                    _countError(("frame_headers_pad_short" : go.GoString));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2437"
                    return { _0 : _0, _1 : _err };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2440"
        if (_fh.flags.has((32 : go._internal.net.http.Http_t_http2flags.T_http2Flags))) {
            var _v:go.GoUInt32 = (0 : go.GoUInt32);
            {
                var __tmp__ = go._internal.net.http.Http__http2readuint32._http2readUint32(_p);
                _p = @:tmpset0 __tmp__._0;
                _v = @:tmpset0 __tmp__._1;
                _err = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2443"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2444"
                _countError(("frame_headers_prio_short" : go.GoString));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2445"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.http.Http_t_http2frame.T_http2Frame; var _1 : go.Error; } = { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : _err };
                    _0 = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            (@:checkr _hf ?? throw "null pointer dereference").priority.streamDep = (_v & (2147483647u32 : go.GoUInt32) : go.GoUInt32);
            (@:checkr _hf ?? throw "null pointer dereference").priority.exclusive = (_v != (@:checkr _hf ?? throw "null pointer dereference").priority.streamDep);
            {
                var __tmp__ = go._internal.net.http.Http__http2readbyte._http2readByte(_p);
                _p = @:tmpset0 __tmp__._0;
                (@:checkr _hf ?? throw "null pointer dereference").priority.weight = @:tmpset0 __tmp__._1;
                _err = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2450"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2451"
                _countError(("frame_headers_prio_weight_short" : go.GoString));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2452"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.http.Http_t_http2frame.T_http2Frame; var _1 : go.Error; } = { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : _err };
                    _0 = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2455"
        if ((((_p.length) - (_padLength : go.GoInt) : go.GoInt) < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2456"
            _countError(("frame_headers_pad_too_big" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2457"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.http.Http_t_http2frame.T_http2Frame; var _1 : go.Error; } = { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : go.Go.asInterface(go._internal.net.http.Http__http2streamerror._http2streamError(_fh.streamID, (1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode)), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError) };
                _0 = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        (@:checkr _hf ?? throw "null pointer dereference")._headerFragBuf = (_p.__slice__(0, ((_p.length) - (_padLength : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2460"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.http.Http_t_http2frame.T_http2Frame; var _1 : go.Error; } = { _0 : go.Go.asInterface(_hf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2headersframedott_http2headersframe.__type__godot_internaldotnetdothttpdotHttp_t_http2headersframedotT_http2HeadersFrame })), _1 : (null : go.Error) };
            _0 = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
