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
class T_http2clientConnReadLoop_asInterface {
    @:keep
    public dynamic function _processPushPromise(_f:go.Ref<go._internal.net.http.Http_t_http2pushpromiseframe.T_http2PushPromiseFrame>):go.Error return @:_0 __self__.value._processPushPromise(_f);
    @:keep
    public dynamic function _processPing(_f:go.Ref<go._internal.net.http.Http_t_http2pingframe.T_http2PingFrame>):go.Error return @:_0 __self__.value._processPing(_f);
    @:keep
    public dynamic function _processResetStream(_f:go.Ref<go._internal.net.http.Http_t_http2rststreamframe.T_http2RSTStreamFrame>):go.Error return @:_0 __self__.value._processResetStream(_f);
    @:keep
    public dynamic function _processWindowUpdate(_f:go.Ref<go._internal.net.http.Http_t_http2windowupdateframe.T_http2WindowUpdateFrame>):go.Error return @:_0 __self__.value._processWindowUpdate(_f);
    @:keep
    public dynamic function _processSettingsNoWrite(_f:go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>):go.Error return @:_0 __self__.value._processSettingsNoWrite(_f);
    @:keep
    public dynamic function _processSettings(_f:go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>):go.Error return @:_0 __self__.value._processSettings(_f);
    @:keep
    public dynamic function _processGoAway(_f:go.Ref<go._internal.net.http.Http_t_http2goawayframe.T_http2GoAwayFrame>):go.Error return @:_0 __self__.value._processGoAway(_f);
    @:keep
    public dynamic function _streamByID(_id:go.GoUInt32):go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream> return @:_0 __self__.value._streamByID(_id);
    @:keep
    public dynamic function _endStreamError(_cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>, _err:go.Error):Void @:_0 __self__.value._endStreamError(_cs, _err);
    @:keep
    public dynamic function _endStream(_cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>):Void @:_0 __self__.value._endStream(_cs);
    @:keep
    public dynamic function _processData(_f:go.Ref<go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame>):go.Error return @:_0 __self__.value._processData(_f);
    @:keep
    public dynamic function _processTrailers(_cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>, _f:go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>):go.Error return @:_0 __self__.value._processTrailers(_cs, _f);
    @:keep
    public dynamic function _handleResponse(_cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>, _f:go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } return @:_0 __self__.value._handleResponse(_cs, _f);
    @:keep
    public dynamic function _processHeaders(_f:go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>):go.Error return @:_0 __self__.value._processHeaders(_f);
    @:keep
    public dynamic function _run():go.Error return @:_0 __self__.value._run();
    @:keep
    public dynamic function _cleanup():Void @:_0 __self__.value._cleanup();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_t_http2clientconnreadlooppointer.T_http2clientConnReadLoopPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
