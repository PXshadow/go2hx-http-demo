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
function _http2parsePushPromise(__12:go.Ref<go._internal.net.http.Http_t_http2framecache.T_http2frameCache>, _fh:go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader, _countError:go.GoString -> Void, _p:go.Slice<go.GoUInt8>):{ var _0 : go._internal.net.http.Http_t_http2frame.T_http2Frame; var _1 : go.Error; } {
        var _0 = (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _err = (null : go.Error);
        var _pp = (go.Go.setRef(({ _http2FrameHeader : _fh?.__copy__() } : go._internal.net.http.Http_t_http2pushpromiseframe.T_http2PushPromiseFrame), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2pushpromiseframedott_http2pushpromiseframe.__type__godot_internaldotnetdothttpdotHttp_t_http2pushpromiseframedotT_http2PushPromiseFrame })) : go.Ref<go._internal.net.http.Http_t_http2pushpromiseframe.T_http2PushPromiseFrame>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2699"
        if ((@:checkr _pp ?? throw "null pointer dereference")._http2FrameHeader.streamID == ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2706"
            _countError(("frame_pushpromise_zero_stream" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2707"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.http.Http_t_http2frame.T_http2Frame; var _1 : go.Error; } = { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : go.Go.asInterface(((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError) };
                _0 = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _padLength:go.GoUInt8 = (0 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2712"
        if (_fh.flags.has((8 : go._internal.net.http.Http_t_http2flags.T_http2Flags))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2713"
            {
                {
                    var __tmp__ = go._internal.net.http.Http__http2readbyte._http2readByte(_p);
                    _p = @:tmpset0 __tmp__._0;
                    _padLength = @:tmpset0 __tmp__._1;
                    _err = @:tmpset0 __tmp__._2;
                };
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2714"
                    _countError(("frame_pushpromise_pad_short" : go.GoString));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2715"
                    return { _0 : _0, _1 : _err };
                };
            };
        };
        {
            var __tmp__ = go._internal.net.http.Http__http2readuint32._http2readUint32(_p);
            _p = @:tmpset0 __tmp__._0;
            (@:checkr _pp ?? throw "null pointer dereference").promiseID = @:tmpset0 __tmp__._1;
            _err = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2720"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2721"
            _countError(("frame_pushpromise_promiseid_short" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2722"
            return { _0 : _0, _1 : _err };
        };
        (@:checkr _pp ?? throw "null pointer dereference").promiseID = ((@:checkr _pp ?? throw "null pointer dereference").promiseID & (2147483647u32 : go.GoUInt32) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2726"
        if (((_padLength : go.GoInt) > (_p.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2728"
            _countError(("frame_pushpromise_pad_too_big" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2729"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.http.Http_t_http2frame.T_http2Frame; var _1 : go.Error; } = { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : go.Go.asInterface(((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError) };
                _0 = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        (@:checkr _pp ?? throw "null pointer dereference")._headerFragBuf = (_p.__slice__(0, ((_p.length) - (_padLength : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2732"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.http.Http_t_http2frame.T_http2Frame; var _1 : go.Error; } = { _0 : go.Go.asInterface(_pp, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2pushpromiseframedott_http2pushpromiseframe.__type__godot_internaldotnetdothttpdotHttp_t_http2pushpromiseframedotT_http2PushPromiseFrame })), _1 : (null : go.Error) };
            _0 = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
