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
function _http2parseSettingsFrame(__12:go.Ref<go._internal.net.http.Http_t_http2framecache.T_http2frameCache>, _fh:go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader, _countError:go.GoString -> Void, _p:go.Slice<go.GoUInt8>):{ var _0 : go._internal.net.http.Http_t_http2frame.T_http2Frame; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2118"
        if ((_fh.flags.has((1 : go._internal.net.http.Http_t_http2flags.T_http2Flags)) && (_fh.length_ > (0u32 : go.GoUInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2125"
            _countError(("frame_settings_ack_with_length" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2126"
            return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : go.Go.asInterface(((6u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2128"
        if (_fh.streamID != ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2136"
            _countError(("frame_settings_has_stream" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2137"
            return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : go.Go.asInterface(((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2139"
        if (((_p.length) % (6 : go.GoInt) : go.GoInt) != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2140"
            _countError(("frame_settings_mod_6" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2142"
            return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : go.Go.asInterface(((6u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError) };
        };
        var _f = (go.Go.setRef(({ _http2FrameHeader : _fh?.__copy__(), _p : _p } : go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2settingsframedott_http2settingsframe.__type__godot_internaldotnetdothttpdotHttp_t_http2settingsframedotT_http2SettingsFrame })) : go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2145"
        {
            var __tmp__ = _f.value((4 : go._internal.net.http.Http_t_http2settingid.T_http2SettingID)), _v:go.GoUInt32 = __tmp__._0, _ok:Bool = __tmp__._1;
            if ((_ok && (_v > (2147483647u32 : go.GoUInt32) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2146"
                _countError(("frame_settings_window_size_too_big" : go.GoString));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2150"
                return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : go.Go.asInterface(((3u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2152"
        return { _0 : go.Go.asInterface(_f, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2settingsframedott_http2settingsframe.__type__godot_internaldotnetdothttpdotHttp_t_http2settingsframedotT_http2SettingsFrame })), _1 : (null : go.Error) };
    }
