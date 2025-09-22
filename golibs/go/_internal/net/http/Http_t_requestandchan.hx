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
@:structInit @:using(go._internal.net.http.Http_t_requestandchan_static_extension.T_requestAndChan_static_extension) @:using(go._internal.net.http.Http_t_requestandchan_static_extension.T_requestAndChan_static_extension) class T_requestAndChan {
    @:optional
    public var __0 : go._internal.net.http.Http_t_incomparable.T_incomparable = new go._internal.net.http.Http_t_incomparable.T_incomparable(0, 0, ...[for (i in 0 ... 0) null]);
    public var _req : go.Ref<go._internal.net.http.Http_request.Request> = (null : go.Ref<go._internal.net.http.Http_request.Request>);
    public var _cancelKey : go._internal.net.http.Http_t_cancelkey.T_cancelKey = ({} : go._internal.net.http.Http_t_cancelkey.T_cancelKey);
    public var _ch : go.Chan<go._internal.net.http.Http_t_responseanderror.T_responseAndError> = (null : go.Chan<go._internal.net.http.Http_t_responseanderror.T_responseAndError>);
    public var _addedGzip : Bool = false;
    public var _continueCh : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _callerGone : go.Chan<{ }> = (null : go.Chan<{ }>);
    public function new(?__0:go._internal.net.http.Http_t_incomparable.T_incomparable, ?_req:go.Ref<go._internal.net.http.Http_request.Request>, ?_cancelKey:go._internal.net.http.Http_t_cancelkey.T_cancelKey, ?_ch:go.Chan<go._internal.net.http.Http_t_responseanderror.T_responseAndError>, ?_addedGzip:Bool, ?_continueCh:go.Chan<{ }>, ?_callerGone:go.Chan<{ }>) {
        if (__0 != null) this.__0 = __0;
        if (_req != null) this._req = _req;
        if (_cancelKey != null) this._cancelKey = _cancelKey;
        if (_ch != null) this._ch = _ch;
        if (_addedGzip != null) this._addedGzip = _addedGzip;
        if (_continueCh != null) this._continueCh = _continueCh;
        if (_callerGone != null) this._callerGone = _callerGone;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "__0", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_incomparabledott_incomparable.__type__godot_internaldotnetdothttpdotHttp_t_incomparabledotT_incomparable }, optional : false }, { name : "_req", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest }) }, optional : false }, { name : "_cancelKey", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_cancelkeydott_cancelkey.__type__godot_internaldotnetdothttpdotHttp_t_cancelkeydotT_cancelKey }, optional : false }, { name : "_ch", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_responseanderrordott_responseanderror.__type__godot_internaldotnetdothttpdotHttp_t_responseanderrordotT_responseAndError }) }, optional : false }, { name : "_addedGzip", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_continueCh", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false }, { name : "_callerGone", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false }])));
    public function __copy__() {
        return new T_requestAndChan(__0, _req, _cancelKey, _ch, _addedGzip, _continueCh, _callerGone);
    }
}
