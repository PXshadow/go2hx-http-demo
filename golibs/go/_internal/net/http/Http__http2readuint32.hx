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
function _http2readUint32(_p:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.GoUInt32; var _2 : go.Error; } {
        var _remain = (null : go.Slice<go.GoUInt8>), _v = (0 : go.GoUInt32), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2804"
        if (((_p.length) < (4 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2805"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.GoUInt32; var _2 : go.Error; } = { _0 : (null : go.Slice<go.GoUInt8>), _1 : (0u32 : go.GoUInt32), _2 : go._internal.io.Io_errunexpectedeof.errUnexpectedEOF };
                _remain = __tmp__._0;
                _v = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2807"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.GoUInt32; var _2 : go.Error; } = { _0 : (_p.__slice__((4 : go.GoInt)) : go.Slice<go.GoUInt8>), _1 : go._internal.encoding.binary.Binary_bigendian.bigEndian.uint32((_p.__slice__(0, (4 : go.GoInt)) : go.Slice<go.GoUInt8>)), _2 : (null : go.Error) };
            _remain = __tmp__._0;
            _v = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
