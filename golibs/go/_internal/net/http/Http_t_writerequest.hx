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
@:structInit @:using(go._internal.net.http.Http_t_writerequest_static_extension.T_writeRequest_static_extension) @:using(go._internal.net.http.Http_t_writerequest_static_extension.T_writeRequest_static_extension) class T_writeRequest {
    public var _req : go.Ref<go._internal.net.http.Http_t_transportrequest.T_transportRequest> = (null : go.Ref<go._internal.net.http.Http_t_transportrequest.T_transportRequest>);
    public var _ch : go.Chan<go.Error> = (null : go.Chan<go.Error>);
    public var _continueCh : go.Chan<{ }> = (null : go.Chan<{ }>);
    public function new(?_req:go.Ref<go._internal.net.http.Http_t_transportrequest.T_transportRequest>, ?_ch:go.Chan<go.Error>, ?_continueCh:go.Chan<{ }>) {
        if (_req != null) this._req = _req;
        if (_ch != null) this._ch = _ch;
        if (_continueCh != null) this._continueCh = _continueCh;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_req", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_transportrequestdott_transportrequest.__type__godot_internaldotnetdothttpdotHttp_t_transportrequestdotT_transportRequest }) }, optional : false }, { name : "_ch", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }) }, optional : false }, { name : "_continueCh", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false }])));
    public function __copy__() {
        return new T_writeRequest(_req, _ch, _continueCh);
    }
}
