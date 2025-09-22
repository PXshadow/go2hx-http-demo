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
@:keep @:allow(go._internal.net.http.Http.T_transportRequest_asInterface) class T_transportRequest_static_extension {
    @:keep
    @:tdfield
    static public function _logf( _tr:go.Ref<go._internal.net.http.Http_t_transportrequest.T_transportRequest>, _format:go.GoString, _args:haxe.Rest<go.AnyInterface>):Void {
        var _args = new go.Slice<go.AnyInterface>(_args.length, 0, ..._args);
        @:recv var _tr:go.Ref<go._internal.net.http.Http_t_transportrequest.T_transportRequest> = _tr;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2710"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert((@:checkr _tr ?? throw "null pointer dereference").request.context().value(new go.AnyInterface(go.Go.asInterface((new go._internal.net.http.Http_t_tlogkey.T_tLogKey() : go._internal.net.http.Http_t_tlogkey.T_tLogKey), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_tlogkeydott_tlogkey.__type__godot_internaldotnetdothttpdotHttp_t_tlogkeydotT_tLogKey), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_tlogkeydott_tlogkey.__type__godot_internaldotnetdothttpdotHttp_t_tlogkeydotT_tLogKey))), go._internal.internal.reflect.GoType.signature(true, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) })] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType })) : (go.GoString, haxe.Rest<go.AnyInterface>) -> Void), _1 : true };
            } catch(__exception__) {
                { _0 : null, _1 : false };
            }, _logf = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2711"
                _logf(((go._internal.time.Time_now.now().format(("2006-01-02T15:04:05.999999999Z07:00" : go.GoString)) + (": " : go.GoString)?.__copy__() : go.GoString) + _format?.__copy__() : go.GoString)?.__copy__(), ...(_args : Array<go.AnyInterface>));
            };
        };
    }
    @:keep
    @:tdfield
    static public function _setError( _tr:go.Ref<go._internal.net.http.Http_t_transportrequest.T_transportRequest>, _err:go.Error):Void {
        @:recv var _tr:go.Ref<go._internal.net.http.Http_t_transportrequest.T_transportRequest> = _tr;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L481"
        (@:checkr _tr ?? throw "null pointer dereference")._mu.lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L482"
        if ((@:checkr _tr ?? throw "null pointer dereference")._err == null) {
            (@:checkr _tr ?? throw "null pointer dereference")._err = _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L485"
        (@:checkr _tr ?? throw "null pointer dereference")._mu.unlock();
    }
    @:keep
    @:tdfield
    static public function _extraHeaders( _tr:go.Ref<go._internal.net.http.Http_t_transportrequest.T_transportRequest>):go._internal.net.http.Http_header.Header {
        @:recv var _tr:go.Ref<go._internal.net.http.Http_t_transportrequest.T_transportRequest> = _tr;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L474"
        if ((@:checkr _tr ?? throw "null pointer dereference")._extra == null) {
            (@:checkr _tr ?? throw "null pointer dereference")._extra = (({
                final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
                x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
                {};
                x;
            } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.http.Http_header.Header);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L477"
        return (@:checkr _tr ?? throw "null pointer dereference")._extra;
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _write( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest, _0:go._internal.io.Io_writer.Writer, _1:Bool, _2:go._internal.net.http.Http_header.Header, _3:() -> Bool):go.Error return @:_5 __self__._write(_0, _1, _2, _3);
    @:embedded
    @:embeddededffieldsffun
    public static function _wantsHttp10KeepAlive( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest):Bool return @:_5 __self__._wantsHttp10KeepAlive();
    @:embedded
    @:embeddededffieldsffun
    public static function _wantsClose( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest):Bool return @:_5 __self__._wantsClose();
    @:embedded
    @:embeddededffieldsffun
    public static function _requiresHTTP1( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest):Bool return @:_5 __self__._requiresHTTP1();
    @:embedded
    @:embeddededffieldsffun
    public static function _outgoingLength( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest):go.GoInt64 return @:_5 __self__._outgoingLength();
    @:embedded
    @:embeddededffieldsffun
    public static function _multipartReader( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest, _0:Bool):{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>; var _1 : go.Error; } return @:_5 __self__._multipartReader(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function _isReplayable( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest):Bool return @:_5 __self__._isReplayable();
    @:embedded
    @:embeddededffieldsffun
    public static function _isH2Upgrade( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest):Bool return @:_5 __self__._isH2Upgrade();
    @:embedded
    @:embeddededffieldsffun
    public static function _expectsContinue( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest):Bool return @:_5 __self__._expectsContinue();
    @:embedded
    @:embeddededffieldsffun
    public static function _closeBody( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest):go.Error return @:_5 __self__._closeBody();
    @:embedded
    @:embeddededffieldsffun
    public static function writeProxy( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest, _0:go._internal.io.Io_writer.Writer):go.Error return @:_5 __self__.writeProxy(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function write( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest, _0:go._internal.io.Io_writer.Writer):go.Error return @:_5 __self__.write(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function withContext( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest, _0:go._internal.context.Context_context.Context):go.Ref<go._internal.net.http.Http_request.Request> return @:_5 __self__.withContext(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function userAgent( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest):go.GoString return @:_5 __self__.userAgent();
    @:embedded
    @:embeddededffieldsffun
    public static function setBasicAuth( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest, _0:go.GoString, _1:go.GoString):Void return @:_5 __self__.setBasicAuth(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function referer( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest):go.GoString return @:_5 __self__.referer();
    @:embedded
    @:embeddededffieldsffun
    public static function protoAtLeast( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest, _0:go.GoInt, _1:go.GoInt):Bool return @:_5 __self__.protoAtLeast(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public static function postFormValue( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest, _0:go.GoString):go.GoString return @:_5 __self__.postFormValue(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function parseMultipartForm( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest, _0:go.GoInt64):go.Error return @:_5 __self__.parseMultipartForm(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function parseForm( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest):go.Error return @:_5 __self__.parseForm();
    @:embedded
    @:embeddededffieldsffun
    public static function multipartReader( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest):{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>; var _1 : go.Error; } return @:_5 __self__.multipartReader();
    @:embedded
    @:embeddededffieldsffun
    public static function formValue( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest, _0:go.GoString):go.GoString return @:_5 __self__.formValue(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function formFile( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest, _0:go.GoString):{ var _0 : go._internal.mime.multipart.Multipart_file.File; var _1 : go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>; var _2 : go.Error; } return @:_5 __self__.formFile(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function cookies( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest):go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>> return @:_5 __self__.cookies();
    @:embedded
    @:embeddededffieldsffun
    public static function cookie( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest, _0:go.GoString):{ var _0 : go.Ref<go._internal.net.http.Http_cookie.Cookie>; var _1 : go.Error; } return @:_5 __self__.cookie(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function context( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest):go._internal.context.Context_context.Context return @:_5 __self__.context();
    @:embedded
    @:embeddededffieldsffun
    public static function clone( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest, _0:go._internal.context.Context_context.Context):go.Ref<go._internal.net.http.Http_request.Request> return @:_5 __self__.clone(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function basicAuth( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest):{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; } return @:_5 __self__.basicAuth();
    @:embedded
    @:embeddededffieldsffun
    public static function addCookie( __self__:go._internal.net.http.Http_t_transportrequest.T_transportRequest, _0:go.Ref<go._internal.net.http.Http_cookie.Cookie>):Void return @:_5 __self__.addCookie(_0);
}
