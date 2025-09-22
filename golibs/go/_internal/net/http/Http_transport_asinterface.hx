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
class Transport_asInterface {
    @:keep
    public dynamic function _dialConn(_ctx:go._internal.context.Context_context.Context, _cm:go._internal.net.http.Http_t_connectmethod.T_connectMethod):{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } return @:_0 __self__.value._dialConn(_ctx, _cm);
    @:keep
    public dynamic function _decConnsPerHost(_key:go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey):Void @:_0 __self__.value._decConnsPerHost(_key);
    @:keep
    public dynamic function _dialConnFor(_w:go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn>):Void @:_0 __self__.value._dialConnFor(_w);
    @:keep
    public dynamic function _queueForDial(_w:go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn>):Void @:_0 __self__.value._queueForDial(_w);
    @:keep
    public dynamic function _getConn(_treq:go.Ref<go._internal.net.http.Http_t_transportrequest.T_transportRequest>, _cm:go._internal.net.http.Http_t_connectmethod.T_connectMethod):{ var _0 : go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>; var _1 : go.Error; } return @:_0 __self__.value._getConn(_treq, _cm);
    @:keep
    public dynamic function _customDialTLS(_ctx:go._internal.context.Context_context.Context, _network:go.GoString, _addr:go.GoString):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } return @:_0 __self__.value._customDialTLS(_ctx, _network, _addr);
    @:keep
    public dynamic function _dial(_ctx:go._internal.context.Context_context.Context, _network:go.GoString, _addr:go.GoString):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } return @:_0 __self__.value._dial(_ctx, _network, _addr);
    @:keep
    public dynamic function _replaceReqCanceler(_key:go._internal.net.http.Http_t_cancelkey.T_cancelKey, _fn:go.Error -> Void):Bool return @:_0 __self__.value._replaceReqCanceler(_key, _fn);
    @:keep
    public dynamic function _setReqCanceler(_key:go._internal.net.http.Http_t_cancelkey.T_cancelKey, _fn:go.Error -> Void):Void @:_0 __self__.value._setReqCanceler(_key, _fn);
    @:keep
    public dynamic function _removeIdleConnLocked(_pconn:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>):Bool return @:_0 __self__.value._removeIdleConnLocked(_pconn);
    @:keep
    public dynamic function _removeIdleConn(_pconn:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>):Bool return @:_0 __self__.value._removeIdleConn(_pconn);
    @:keep
    public dynamic function _queueForIdleConn(_w:go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn>):Bool return @:_0 __self__.value._queueForIdleConn(_w);
    @:keep
    public dynamic function _tryPutIdleConn(_pconn:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>):go.Error return @:_0 __self__.value._tryPutIdleConn(_pconn);
    @:keep
    public dynamic function _maxIdleConnsPerHost():go.GoInt return @:_0 __self__.value._maxIdleConnsPerHost();
    @:keep
    public dynamic function _putOrCloseIdleConn(_pconn:go.Ref<go._internal.net.http.Http_t_persistconn.T_persistConn>):Void @:_0 __self__.value._putOrCloseIdleConn(_pconn);
    @:keep
    public dynamic function _connectMethodForRequest(_treq:go.Ref<go._internal.net.http.Http_t_transportrequest.T_transportRequest>):{ var _0 : go._internal.net.http.Http_t_connectmethod.T_connectMethod; var _1 : go.Error; } return @:_0 __self__.value._connectMethodForRequest(_treq);
    @:keep
    public dynamic function _cancelRequest(_key:go._internal.net.http.Http_t_cancelkey.T_cancelKey, _err:go.Error):Bool return @:_0 __self__.value._cancelRequest(_key, _err);
    @:keep
    public dynamic function cancelRequest(_req:go.Ref<go._internal.net.http.Http_request.Request>):Void @:_0 __self__.value.cancelRequest(_req);
    @:keep
    public dynamic function closeIdleConnections():Void @:_0 __self__.value.closeIdleConnections();
    @:keep
    public dynamic function registerProtocol(_scheme:go.GoString, _rt:go._internal.net.http.Http_roundtripper.RoundTripper):Void @:_0 __self__.value.registerProtocol(_scheme, _rt);
    @:keep
    public dynamic function _roundTrip(_req:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return @:_0 __self__.value._roundTrip(_req);
    @:keep
    public dynamic function _alternateRoundTripper(_req:go.Ref<go._internal.net.http.Http_request.Request>):go._internal.net.http.Http_roundtripper.RoundTripper return @:_0 __self__.value._alternateRoundTripper(_req);
    @:keep
    public dynamic function _useRegisteredProtocol(_req:go.Ref<go._internal.net.http.Http_request.Request>):Bool return @:_0 __self__.value._useRegisteredProtocol(_req);
    @:keep
    public dynamic function _onceSetNextProtoDefaults():Void @:_0 __self__.value._onceSetNextProtoDefaults();
    @:keep
    public dynamic function _hasCustomTLSDialer():Bool return @:_0 __self__.value._hasCustomTLSDialer();
    @:keep
    public dynamic function clone():go.Ref<go._internal.net.http.Http_transport.Transport> return @:_0 __self__.value.clone();
    @:keep
    public dynamic function _readBufferSize():go.GoInt return @:_0 __self__.value._readBufferSize();
    @:keep
    public dynamic function _writeBufferSize():go.GoInt return @:_0 __self__.value._writeBufferSize();
    @:keep
    public dynamic function roundTrip(_req:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return @:_0 __self__.value.roundTrip(_req);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_transportpointer.TransportPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
