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
@:keep @:allow(go._internal.net.http.Http.T_http2MetaHeadersFrame_asInterface) class T_http2MetaHeadersFrame_static_extension {
    @:keep
    @:tdfield
    static public function _checkPseudos( _mh:go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>):go.Error {
        @:recv var _mh:go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame> = _mh;
        var _isRequest:Bool = false, _isResponse:Bool = false;
        var _pf = _mh.pseudoFields();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2889"
        if (_pf != null) for (_i => _hf in _pf) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2890"
            {
                final __value__ = _hf.name;
                if (__value__ == ((":method" : go.GoString)) || __value__ == ((":path" : go.GoString)) || __value__ == ((":scheme" : go.GoString)) || __value__ == ((":authority" : go.GoString))) {
                    _isRequest = true;
                } else if (__value__ == ((":status" : go.GoString))) {
                    _isResponse = true;
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2896"
                    return go.Go.asInterface((_hf.name : go._internal.net.http.Http_t_http2pseudoheadererror.T_http2pseudoHeaderError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2pseudoheadererrordott_http2pseudoheadererror.__type__godot_internaldotnetdothttpdotHttp_t_http2pseudoheadererrordotT_http2pseudoHeaderError);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2901"
            if ((_pf.__slice__(0, _i) : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>) != null) for (__12 => _hf2 in (_pf.__slice__(0, _i) : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2902"
                if (_hf.name == (_hf2.name)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2903"
                    return go.Go.asInterface((_hf.name : go._internal.net.http.Http_t_http2duplicatepseudoheadererror.T_http2duplicatePseudoHeaderError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2duplicatepseudoheadererrordott_http2duplicatepseudoheadererror.__type__godot_internaldotnetdothttpdotHttp_t_http2duplicatepseudoheadererrordotT_http2duplicatePseudoHeaderError);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2907"
        if ((_isRequest && _isResponse : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2908"
            return go._internal.net.http.Http__http2errmixpseudoheadertypes._http2errMixPseudoHeaderTypes;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2910"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function pseudoFields( _mh:go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>):go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField> {
        @:recv var _mh:go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame> = _mh;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2878"
        if ((@:checkr _mh ?? throw "null pointer dereference").fields != null) for (_i => _hf in (@:checkr _mh ?? throw "null pointer dereference").fields) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2879"
            if (!_hf.isPseudo()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2880"
                return ((@:checkr _mh ?? throw "null pointer dereference").fields.__slice__(0, _i) : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2883"
        return (@:checkr _mh ?? throw "null pointer dereference").fields;
    }
    @:keep
    @:tdfield
    static public function regularFields( _mh:go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>):go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField> {
        @:recv var _mh:go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame> = _mh;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2867"
        if ((@:checkr _mh ?? throw "null pointer dereference").fields != null) for (_i => _hf in (@:checkr _mh ?? throw "null pointer dereference").fields) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2868"
            if (!_hf.isPseudo()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2869"
                return ((@:checkr _mh ?? throw "null pointer dereference").fields.__slice__(_i) : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2872"
        return (null : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>);
    }
    @:keep
    @:tdfield
    static public function pseudoValue( _mh:go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>, _pseudo:go.GoString):go.GoString {
        @:recv var _mh:go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame> = _mh;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2853"
        if ((@:checkr _mh ?? throw "null pointer dereference").fields != null) for (__12 => _hf in (@:checkr _mh ?? throw "null pointer dereference").fields) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2854"
            if (!_hf.isPseudo()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2855"
                return (go.Go.str() : go.GoString)?.__copy__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2857"
            if ((_hf.name.__slice__((1 : go.GoInt)) : go.GoString) == (_pseudo)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2858"
                return _hf.value?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2861"
        return (go.Go.str() : go.GoString)?.__copy__();
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _writeDebug( __self__:go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame, _0:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>):Void return @:_5 __self__._writeDebug(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function _invalidate( __self__:go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame):Void return @:_5 __self__._invalidate();
    @:embedded
    @:embeddededffieldsffun
    public static function _checkValid( __self__:go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame):Void return @:_5 __self__._checkValid();
    @:embedded
    @:embeddededffieldsffun
    public static function string( __self__:go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame):go.GoString return @:_5 __self__.string();
    @:embedded
    @:embeddededffieldsffun
    public static function streamEnded( __self__:go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame):Bool return @:_5 __self__.streamEnded();
    @:embedded
    @:embeddededffieldsffun
    public static function headersEnded( __self__:go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame):Bool return @:_5 __self__.headersEnded();
    @:embedded
    @:embeddededffieldsffun
    public static function headerBlockFragment( __self__:go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame):go.Slice<go.GoUInt8> return @:_5 __self__.headerBlockFragment();
    @:embedded
    @:embeddededffieldsffun
    public static function header( __self__:go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame):go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader return @:_5 __self__.header();
    @:embedded
    @:embeddededffieldsffun
    public static function hasPriority( __self__:go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame):Bool return @:_5 __self__.hasPriority();
}
