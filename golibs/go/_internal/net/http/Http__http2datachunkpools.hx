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
var _http2dataChunkPools : go.GoArray<go._internal.sync.Sync_pool.Pool> = (new go.GoArray<go._internal.sync.Sync_pool.Pool>(5, 5, ...[({ new_ : function():go.AnyInterface {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1053"
        return new go.AnyInterface((new go.Slice<go.GoUInt8>((1024 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) })));
    } } : go._internal.sync.Sync_pool.Pool), ({ new_ : function():go.AnyInterface {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1054"
        return new go.AnyInterface((new go.Slice<go.GoUInt8>((2048 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) })));
    } } : go._internal.sync.Sync_pool.Pool), ({ new_ : function():go.AnyInterface {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1055"
        return new go.AnyInterface((new go.Slice<go.GoUInt8>((4096 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) })));
    } } : go._internal.sync.Sync_pool.Pool), ({ new_ : function():go.AnyInterface {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1056"
        return new go.AnyInterface((new go.Slice<go.GoUInt8>((8192 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) })));
    } } : go._internal.sync.Sync_pool.Pool), ({ new_ : function():go.AnyInterface {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1057"
        return new go.AnyInterface((new go.Slice<go.GoUInt8>((16384 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) })));
    } } : go._internal.sync.Sync_pool.Pool)].concat([for (i in 5 ... (5 > 5 ? 5 : 5 : go.GoInt).toBasic()) ({} : go._internal.sync.Sync_pool.Pool)])) : go.GoArray<go._internal.sync.Sync_pool.Pool>);
