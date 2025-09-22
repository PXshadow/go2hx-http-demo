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
@:keep @:allow(go._internal.net.http.Http.T_bufioFlushWriter_asInterface) class T_bufioFlushWriter_static_extension {
    @:keep
    @:tdfield
    static public function write( _fw:go._internal.net.http.Http_t_bufioflushwriter.T_bufioFlushWriter, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fw:go._internal.net.http.Http_t_bufioflushwriter.T_bufioFlushWriter = _fw?.__copy__();
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        {
            var __tmp__ = _fw._w.write(_p);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1117"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _fw._w;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter })) : go.Ref<go._internal.bufio.Bufio_writer.Writer>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.bufio.Bufio_writer.Writer>), _1 : false };
            }, _bw = __tmp__._0, _ok = __tmp__._1;
            if (((_n > (0 : go.GoInt) : Bool) && _ok : Bool)) {
                var _ferr = (_bw.flush() : go.Error);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1119"
                if (((_ferr != null) && (_err == null) : Bool)) {
                    _err = _ferr;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1123"
        return { _0 : _n, _1 : _err };
    }
}
