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
@:keep @:allow(go._internal.net.http.Http.T_http2SettingsFrame_asInterface) class T_http2SettingsFrame_static_extension {
    @:keep
    @:tdfield
    static public function foreachSetting( _f:go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>, _fn:go._internal.net.http.Http_t_http2setting.T_http2Setting -> go.Error):go.Error {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2215"
        _f._checkValid();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2216"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _f.numSettings() : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2217"
                {
                    var _err = (_fn(_f.setting(_i).__copy__()) : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2218"
                        return _err;
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2221"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function hasDuplicates( _f:go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>):Bool {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame> = _f;
        var _num = (_f.numSettings() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2184"
        if (_num == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2185"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2189"
        if ((_num < (10 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2190"
            {
                var _i = (0 : go.GoInt);
                while ((_i < _num : Bool)) {
                    var _idi = (_f.setting(_i).iD : go._internal.net.http.Http_t_http2settingid.T_http2SettingID);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2192"
                    {
                        var _j = (_i + (1 : go.GoInt) : go.GoInt);
                        while ((_j < _num : Bool)) {
                            var _idj = (_f.setting(_j).iD : go._internal.net.http.Http_t_http2settingid.T_http2SettingID);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2194"
                            if (_idi == (_idj)) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2195"
                                return true;
                            };
                            _j++;
                        };
                    };
                    _i++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2199"
            return false;
        };
        var _seen = ({
            final x = new go.GoMap.GoIntMap<Bool>();
            x.__defaultValue__ = () -> false;
            {};
            x;
        } : go.GoMap<go._internal.net.http.Http_t_http2settingid.T_http2SettingID, Bool>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2202"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _num : Bool)) {
                var _id = (_f.setting(_i).iD : go._internal.net.http.Http_t_http2settingid.T_http2SettingID);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2204"
                if ((_seen[_id] ?? false)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2205"
                    return true;
                };
_seen[_id] = true;
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2209"
        return false;
    }
    @:keep
    @:tdfield
    static public function numSettings( _f:go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>):go.GoInt {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2179"
        return (((@:checkr _f ?? throw "null pointer dereference")._p.length) / (6 : go.GoInt) : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function setting( _f:go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>, _i:go.GoInt):go._internal.net.http.Http_t_http2setting.T_http2Setting {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame> = _f;
        var _buf = (@:checkr _f ?? throw "null pointer dereference")._p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2173"
        return ({ iD : (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint16((_buf.__slice__((_i * (6 : go.GoInt) : go.GoInt), ((_i * (6 : go.GoInt) : go.GoInt) + (2 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>)) : go._internal.net.http.Http_t_http2settingid.T_http2SettingID), val : go._internal.encoding.binary.Binary_bigendian.bigEndian.uint32((_buf.__slice__(((_i * (6 : go.GoInt) : go.GoInt) + (2 : go.GoInt) : go.GoInt), ((_i * (6 : go.GoInt) : go.GoInt) + (6 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>)) } : go._internal.net.http.Http_t_http2setting.T_http2Setting);
    }
    @:keep
    @:tdfield
    static public function value( _f:go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>, _id:go._internal.net.http.Http_t_http2settingid.T_http2SettingID):{ var _0 : go.GoUInt32; var _1 : Bool; } {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame> = _f;
        var _v = (0 : go.GoUInt32), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2160"
        _f._checkValid();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2161"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _f.numSettings() : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2162"
                {
                    var _s = (_f.setting(_i).__copy__() : go._internal.net.http.Http_t_http2setting.T_http2Setting);
                    if (_s.iD == (_id)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2163"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt32; var _1 : Bool; } = { _0 : _s.val, _1 : true };
                            _v = __tmp__._0;
                            _ok = __tmp__._1;
                            __tmp__;
                        };
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2166"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt32; var _1 : Bool; } = { _0 : (0u32 : go.GoUInt32), _1 : false };
            _v = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function isAck( _f:go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>):Bool {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2156"
        return (@:checkr _f ?? throw "null pointer dereference")._http2FrameHeader.flags.has((1 : go._internal.net.http.Http_t_http2flags.T_http2Flags));
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _writeDebug( __self__:go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame, _0:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>):Void return @:_5 __self__._writeDebug(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function _invalidate( __self__:go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame):Void return @:_5 __self__._invalidate();
    @:embedded
    @:embeddededffieldsffun
    public static function _checkValid( __self__:go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame):Void return @:_5 __self__._checkValid();
    @:embedded
    @:embeddededffieldsffun
    public static function string( __self__:go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame):go.GoString return @:_5 __self__.string();
    @:embedded
    @:embeddededffieldsffun
    public static function header( __self__:go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame):go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader return @:_5 __self__.header();
}
