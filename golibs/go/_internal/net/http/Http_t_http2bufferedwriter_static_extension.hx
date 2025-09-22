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
@:keep @:allow(go._internal.net.http.Http.T_http2bufferedWriter_asInterface) class T_http2bufferedWriter_static_extension {
    @:keep
    @:tdfield
    static public function flush( _w:go.Ref<go._internal.net.http.Http_t_http2bufferedwriter.T_http2bufferedWriter>):go.Error {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2bufferedwriter.T_http2bufferedWriter> = _w;
        var _bw = (@:checkr _w ?? throw "null pointer dereference")._bw;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3596"
        if (({
            final value = _bw;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3597"
            return (null : go.Error);
        };
        var _err = (_bw.flush() : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3600"
        _bw.reset((null : go._internal.io.Io_writer.Writer));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3601"
        go._internal.net.http.Http__http2bufwriterpool._http2bufWriterPool.put(new go.AnyInterface(go.Go.asInterface(_bw, _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter }))));
        (@:checkr _w ?? throw "null pointer dereference")._bw = null;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3603"
        return _err;
    }
    @:keep
    @:tdfield
    static public function write( _w:go.Ref<go._internal.net.http.Http_t_http2bufferedwriter.T_http2bufferedWriter>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2bufferedwriter.T_http2bufferedWriter> = _w;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3586"
        if (({
            final value = (@:checkr _w ?? throw "null pointer dereference")._bw;
            (value == null || (value : Dynamic).__nil__);
        })) {
            var _bw = (go.Go.typeAssert(go._internal.net.http.Http__http2bufwriterpool._http2bufWriterPool.get(), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter })) : go.Ref<go._internal.bufio.Bufio_writer.Writer>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3588"
            _bw.reset((@:checkr _w ?? throw "null pointer dereference")._w);
            (@:checkr _w ?? throw "null pointer dereference")._bw = _bw;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3591"
        return (@:checkr _w ?? throw "null pointer dereference")._bw.write(_p);
    }
    @:keep
    @:tdfield
    static public function available( _w:go.Ref<go._internal.net.http.Http_t_http2bufferedwriter.T_http2bufferedWriter>):go.GoInt {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2bufferedwriter.T_http2bufferedWriter> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3579"
        if (({
            final value = (@:checkr _w ?? throw "null pointer dereference")._bw;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3580"
            return (4096 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3582"
        return (@:checkr _w ?? throw "null pointer dereference")._bw.available();
    }
}
