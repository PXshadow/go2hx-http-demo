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
@:keep @:allow(go._internal.net.http.Http.T_http2FrameHeader_asInterface) class T_http2FrameHeader_static_extension {
    @:keep
    @:tdfield
    static public function _invalidate( _h:go.Ref<go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader>):Void {
        @:recv var _h:go.Ref<go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader> = _h;
        (@:checkr _h ?? throw "null pointer dereference")._valid = false;
    }
    @:keep
    @:tdfield
    static public function _checkValid( _h:go.Ref<go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader>):Void {
        @:recv var _h:go.Ref<go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader> = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1610"
        if (!(@:checkr _h ?? throw "null pointer dereference")._valid) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1611"
            throw new go.AnyInterface(("Frame accessor called on non-owned Frame" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
    }
    @:keep
    @:tdfield
    static public function _writeDebug( _h:go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader, _buf:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>):Void {
        @:recv var _h:go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader = _h?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1583"
        _buf.writeString((_h.type.string() : go.GoString)?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1584"
        if (_h.flags != ((0 : go._internal.net.http.Http_t_http2flags.T_http2Flags))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1585"
            _buf.writeString((" flags=" : go.GoString));
            var _set = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1587"
            {
                var _i = ((0 : go.GoUInt8) : go.GoUInt8);
                while ((_i < (8 : go.GoUInt8) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1588"
                    if ((_h.flags & (((1 : go._internal.net.http.Http_t_http2flags.T_http2Flags) << _i : go._internal.net.http.Http_t_http2flags.T_http2Flags)) : go._internal.net.http.Http_t_http2flags.T_http2Flags) == ((0 : go._internal.net.http.Http_t_http2flags.T_http2Flags))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1589"
                        {
                            _i++;
                            continue;
                        };
                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1591"
                    _set++;
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1592"
                    if ((_set > (1 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1593"
                        _buf.writeByte((124 : go.GoUInt8));
                    };
var _name = (((go._internal.net.http.Http__http2flagname._http2flagName[_h.type] ?? (null : go.GoMap<go._internal.net.http.Http_t_http2flags.T_http2Flags, go.GoString>))[((1 : go._internal.net.http.Http_t_http2flags.T_http2Flags) << _i : go._internal.net.http.Http_t_http2flags.T_http2Flags)] ?? ("" : go.GoString)).__copy__() : go.GoString);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1596"
                    if (_name != ((go.Go.str() : go.GoString))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1597"
                        _buf.writeString(_name.__copy__());
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1599"
                        go._internal.fmt.Fmt_fprintf.fprintf(go.Go.asInterface(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })), ("0x%x" : go.GoString), new go.AnyInterface(((1 : go.GoInt) << _i : go.GoInt), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
                    };
                    _i++;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1603"
        if (_h.streamID != ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1604"
            go._internal.fmt.Fmt_fprintf.fprintf(go.Go.asInterface(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })), (" stream=%d" : go.GoString), new go.AnyInterface(_h.streamID, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind))));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1606"
        go._internal.fmt.Fmt_fprintf.fprintf(go.Go.asInterface(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })), (" len=%d" : go.GoString), new go.AnyInterface(_h.length_, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind))));
    }
    @:keep
    @:tdfield
    static public function string( _h:go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader):go.GoString {
        @:recv var _h:go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader = _h?.__copy__();
        var _buf:go._internal.bytes.Bytes_buffer.Buffer = ({} : go._internal.bytes.Bytes_buffer.Buffer);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1576"
        _buf.writeString(("[FrameHeader " : go.GoString));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1577"
        _h._writeDebug((go.Go.setRef(_buf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1578"
        _buf.writeByte((93 : go.GoUInt8));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1579"
        return (_buf.string() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function header( _h:go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader):go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader {
        @:recv var _h:go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader = _h?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1572"
        return _h?.__copy__();
    }
}
