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
@:keep @:allow(go._internal.net.http.Http.T_http2Setting_asInterface) class T_http2Setting_static_extension {
    @:keep
    @:tdfield
    static public function valid( _s:go._internal.net.http.Http_t_http2setting.T_http2Setting):go.Error {
        @:recv var _s:go._internal.net.http.Http_t_http2setting.T_http2Setting = _s?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3438"
        {
            final __value__ = _s.iD;
            if (__value__ == ((2 : go._internal.net.http.Http_t_http2settingid.T_http2SettingID))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3440"
                if (((_s.val != (1u32 : go.GoUInt32)) && (_s.val != (0u32 : go.GoUInt32)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3441"
                    return go.Go.asInterface(((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError);
                };
            } else if (__value__ == ((4 : go._internal.net.http.Http_t_http2settingid.T_http2SettingID))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3444"
                if ((_s.val > (2147483647u32 : go.GoUInt32) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3445"
                    return go.Go.asInterface(((3u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError);
                };
            } else if (__value__ == ((5 : go._internal.net.http.Http_t_http2settingid.T_http2SettingID))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3448"
                if (((_s.val < (16384u32 : go.GoUInt32) : Bool) || (_s.val > (16777215u32 : go.GoUInt32) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3449"
                    return go.Go.asInterface(((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3452"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function string( _s:go._internal.net.http.Http_t_http2setting.T_http2Setting):go.GoString {
        @:recv var _s:go._internal.net.http.Http_t_http2setting.T_http2Setting = _s?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3432"
        return go._internal.fmt.Fmt_sprintf.sprintf(("[%v = %d]" : go.GoString), new go.AnyInterface(go.Go.asInterface(_s.iD, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2settingiddott_http2settingid.__type__godot_internaldotnetdothttpdotHttp_t_http2settingiddotT_http2SettingID), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2settingiddott_http2settingid.__type__godot_internaldotnetdothttpdotHttp_t_http2settingiddotT_http2SettingID)), new go.AnyInterface(_s.val, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind))))?.__copy__();
    }
}
