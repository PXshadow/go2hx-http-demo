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
function _http2summarizeFrame(_f:go._internal.net.http.Http_t_http2frame.T_http2Frame):go.GoString {
        var _buf:go._internal.bytes.Bytes_buffer.Buffer = ({} : go._internal.bytes.Bytes_buffer.Buffer);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3020"
        _f.header()._writeDebug((go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3021"
        {
            final __type__ = _f;
            if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2settingsframedott_http2settingsframe.__type__godot_internaldotnetdothttpdotHttp_t_http2settingsframedotT_http2SettingsFrame }))) {
                var _f:go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>) : __type__.__underlying__().value);
                var _n = (0 : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3024"
                _f.foreachSetting(function(_s:go._internal.net.http.Http_t_http2setting.T_http2Setting):go.Error {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3025"
                    _n++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3026"
                    if (_n == ((1 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3027"
                        _buf.writeString((", settings:" : go.GoString));
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3029"
                    go._internal.fmt.Fmt_fprintf.fprintf(go.Go.asInterface((go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })), (" %v=%v," : go.GoString), new go.AnyInterface(go.Go.asInterface(_s.iD, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2settingiddott_http2settingid.__type__godot_internaldotnetdothttpdotHttp_t_http2settingiddotT_http2SettingID), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2settingiddott_http2settingid.__type__godot_internaldotnetdothttpdotHttp_t_http2settingiddotT_http2SettingID)), new go.AnyInterface(_s.val, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind))));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3030"
                    return (null : go.Error);
                });
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3032"
                if ((_n > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3033"
                    _buf.truncate((_buf.len() - (1 : go.GoInt) : go.GoInt));
                };
            } else if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2dataframedott_http2dataframe.__type__godot_internaldotnetdothttpdotHttp_t_http2dataframedotT_http2DataFrame }))) {
                var _f:go.Ref<go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame>) : __type__.__underlying__().value);
                var _data = _f.data();
                {};
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3038"
                if (((_data.length) > (256 : go.GoInt) : Bool)) {
                    _data = (_data.__slice__(0, (256 : go.GoInt)) : go.Slice<go.GoUInt8>);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3041"
                go._internal.fmt.Fmt_fprintf.fprintf(go.Go.asInterface((go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })), (" data=%q" : go.GoString), new go.AnyInterface(_data, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3042"
                if (((_f.data().length) > (256 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3043"
                    go._internal.fmt.Fmt_fprintf.fprintf(go.Go.asInterface((go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })), (" (%d bytes omitted)" : go.GoString), new go.AnyInterface(((_f.data().length) - (256 : go.GoInt) : go.GoInt), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
                };
            } else if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2windowupdateframedott_http2windowupdateframe.__type__godot_internaldotnetdothttpdotHttp_t_http2windowupdateframedotT_http2WindowUpdateFrame }))) {
                var _f:go.Ref<go._internal.net.http.Http_t_http2windowupdateframe.T_http2WindowUpdateFrame> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2windowupdateframe.T_http2WindowUpdateFrame>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_http2windowupdateframe.T_http2WindowUpdateFrame>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2windowupdateframe.T_http2WindowUpdateFrame>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3046"
                if ((@:checkr _f ?? throw "null pointer dereference")._http2FrameHeader.streamID == ((0u32 : go.GoUInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3047"
                    _buf.writeString((" (conn)" : go.GoString));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3049"
                go._internal.fmt.Fmt_fprintf.fprintf(go.Go.asInterface((go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })), (" incr=%v" : go.GoString), new go.AnyInterface((@:checkr _f ?? throw "null pointer dereference").increment, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind))));
            } else if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2pingframedott_http2pingframe.__type__godot_internaldotnetdothttpdotHttp_t_http2pingframedotT_http2PingFrame }))) {
                var _f:go.Ref<go._internal.net.http.Http_t_http2pingframe.T_http2PingFrame> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2pingframe.T_http2PingFrame>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_http2pingframe.T_http2PingFrame>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2pingframe.T_http2PingFrame>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3051"
                go._internal.fmt.Fmt_fprintf.fprintf(go.Go.asInterface((go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })), (" ping=%q" : go.GoString), new go.AnyInterface(((@:checkr _f ?? throw "null pointer dereference").data.__slice__(0) : go.Slice<go.GoUInt8>), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))));
            } else if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2goawayframedott_http2goawayframe.__type__godot_internaldotnetdothttpdotHttp_t_http2goawayframedotT_http2GoAwayFrame }))) {
                var _f:go.Ref<go._internal.net.http.Http_t_http2goawayframe.T_http2GoAwayFrame> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2goawayframe.T_http2GoAwayFrame>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_http2goawayframe.T_http2GoAwayFrame>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2goawayframe.T_http2GoAwayFrame>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3053"
                go._internal.fmt.Fmt_fprintf.fprintf(go.Go.asInterface((go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })), (" LastStreamID=%v ErrCode=%v Debug=%q" : go.GoString), new go.AnyInterface((@:checkr _f ?? throw "null pointer dereference").lastStreamID, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind))), new go.AnyInterface(go.Go.asInterface((@:checkr _f ?? throw "null pointer dereference").errCode, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2errcodedott_http2errcode.__type__godot_internaldotnetdothttpdotHttp_t_http2errcodedotT_http2ErrCode), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2errcodedott_http2errcode.__type__godot_internaldotnetdothttpdotHttp_t_http2errcodedotT_http2ErrCode)), new go.AnyInterface((@:checkr _f ?? throw "null pointer dereference")._debugData, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }))));
            } else if (go.Go.typeEquals(({
                final __t__ = __type__;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2rststreamframedott_http2rststreamframe.__type__godot_internaldotnetdothttpdotHttp_t_http2rststreamframedotT_http2RSTStreamFrame }))) {
                var _f:go.Ref<go._internal.net.http.Http_t_http2rststreamframe.T_http2RSTStreamFrame> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2rststreamframe.T_http2RSTStreamFrame>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_http2rststreamframe.T_http2RSTStreamFrame>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2rststreamframe.T_http2RSTStreamFrame>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3056"
                go._internal.fmt.Fmt_fprintf.fprintf(go.Go.asInterface((go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })), (" ErrCode=%v" : go.GoString), new go.AnyInterface(go.Go.asInterface((@:checkr _f ?? throw "null pointer dereference").errCode, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2errcodedott_http2errcode.__type__godot_internaldotnetdothttpdotHttp_t_http2errcodedotT_http2ErrCode), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2errcodedott_http2errcode.__type__godot_internaldotnetdothttpdotHttp_t_http2errcodedotT_http2ErrCode)));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3058"
        return (_buf.string() : go.GoString)?.__copy__();
    }
