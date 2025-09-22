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
function _writeStatusLine(_bw:go.Ref<go._internal.bufio.Bufio_writer.Writer>, _is11:Bool, _code:go.GoInt, _scratch:go.Slice<go.GoUInt8>):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1546"
        if (_is11) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1547"
            _bw.writeString(("HTTP/1.1 " : go.GoString));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1549"
            _bw.writeString(("HTTP/1.0 " : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1551"
        {
            var _text = (go._internal.net.http.Http_statustext.statusText(_code)?.__copy__() : go.GoString);
            if (_text != ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1552"
                _bw.write(go._internal.strconv.Strconv_appendint.appendInt((_scratch.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>), (_code : go.GoInt64), (10 : go.GoInt)));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1553"
                _bw.writeByte((32 : go.GoUInt8));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1554"
                _bw.writeString(_text?.__copy__());
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1555"
                _bw.writeString(("\r\n" : go.GoString));
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1558"
                go._internal.fmt.Fmt_fprintf.fprintf(go.Go.asInterface(_bw, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter })), ("%03d status code %d\r\n" : go.GoString), new go.AnyInterface(_code, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface(_code, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
            };
        };
    }
