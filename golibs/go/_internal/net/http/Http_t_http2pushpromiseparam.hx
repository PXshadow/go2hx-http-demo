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
@:structInit @:using(go._internal.net.http.Http_t_http2pushpromiseparam_static_extension.T_http2PushPromiseParam_static_extension) @:using(go._internal.net.http.Http_t_http2pushpromiseparam_static_extension.T_http2PushPromiseParam_static_extension) class T_http2PushPromiseParam {
    public var streamID : go.GoUInt32 = 0;
    public var promiseID : go.GoUInt32 = 0;
    public var blockFragment : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var endHeaders : Bool = false;
    public var padLength : go.GoUInt8 = 0;
    public function new(?streamID:go.GoUInt32, ?promiseID:go.GoUInt32, ?blockFragment:go.Slice<go.GoUInt8>, ?endHeaders:Bool, ?padLength:go.GoUInt8) {
        if (streamID != null) this.streamID = streamID;
        if (promiseID != null) this.promiseID = promiseID;
        if (blockFragment != null) this.blockFragment = blockFragment;
        if (endHeaders != null) this.endHeaders = endHeaders;
        if (padLength != null) this.padLength = padLength;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "streamID", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "promiseID", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "blockFragment", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }, { name : "endHeaders", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "padLength", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }])));
    public function __copy__() {
        return new T_http2PushPromiseParam(streamID, promiseID, blockFragment, endHeaders, padLength);
    }
}
