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
@:keep @:allow(go._internal.net.http.Http.T_populateResponse_asInterface) class T_populateResponse_static_extension {
    @:keep
    @:tdfield
    static public function write( _pr:go.Ref<go._internal.net.http.Http_t_populateresponse.T_populateResponse>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _pr:go.Ref<go._internal.net.http.Http_t_populateresponse.T_populateResponse> = _pr;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L115"
        if (!(@:checkr _pr ?? throw "null pointer dereference")._wroteHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L116"
            _pr.writeHeader((200 : go.GoInt));
        };
        (@:checkr _pr ?? throw "null pointer dereference")._hasContent = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L119"
        if (!(@:checkr _pr ?? throw "null pointer dereference")._sentResponse) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L120"
            _pr._sendResponse();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L122"
        return (@:checkr _pr ?? throw "null pointer dereference")._pw.write(_p);
    }
    @:keep
    @:tdfield
    static public function writeHeader( _pr:go.Ref<go._internal.net.http.Http_t_populateresponse.T_populateResponse>, _code:go.GoInt):Void {
        @:recv var _pr:go.Ref<go._internal.net.http.Http_t_populateresponse.T_populateResponse> = _pr;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L105"
        if ((@:checkr _pr ?? throw "null pointer dereference")._wroteHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L106"
            return;
        };
        (@:checkr _pr ?? throw "null pointer dereference")._wroteHeader = true;
        (@:checkr (@:checkr _pr ?? throw "null pointer dereference")._res ?? throw "null pointer dereference").statusCode = _code;
        (@:checkr (@:checkr _pr ?? throw "null pointer dereference")._res ?? throw "null pointer dereference").status = go._internal.fmt.Fmt_sprintf.sprintf(("%d %s" : go.GoString), new go.AnyInterface(_code, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface(go._internal.net.http.Http_statustext.statusText(_code), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function header( _pr:go.Ref<go._internal.net.http.Http_t_populateresponse.T_populateResponse>):go._internal.net.http.Http_header.Header {
        @:recv var _pr:go.Ref<go._internal.net.http.Http_t_populateresponse.T_populateResponse> = _pr;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L101"
        return (@:checkr (@:checkr _pr ?? throw "null pointer dereference")._res ?? throw "null pointer dereference").header;
    }
    @:keep
    @:tdfield
    static public function _sendResponse( _pr:go.Ref<go._internal.net.http.Http_t_populateresponse.T_populateResponse>):Void {
        @:recv var _pr:go.Ref<go._internal.net.http.Http_t_populateresponse.T_populateResponse> = _pr;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L89"
        if ((@:checkr _pr ?? throw "null pointer dereference")._sentResponse) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L90"
            return;
        };
        (@:checkr _pr ?? throw "null pointer dereference")._sentResponse = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L94"
        if ((@:checkr _pr ?? throw "null pointer dereference")._hasContent) {
            (@:checkr (@:checkr _pr ?? throw "null pointer dereference")._res ?? throw "null pointer dereference").contentLength = (-1i64 : go.GoInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L97"
        (@:checkr _pr ?? throw "null pointer dereference")._ch.__send__((@:checkr _pr ?? throw "null pointer dereference")._res);
    }
    @:keep
    @:tdfield
    static public function _finish( _pr:go.Ref<go._internal.net.http.Http_t_populateresponse.T_populateResponse>):Void {
        @:recv var _pr:go.Ref<go._internal.net.http.Http_t_populateresponse.T_populateResponse> = _pr;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L79"
        if (!(@:checkr _pr ?? throw "null pointer dereference")._wroteHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L80"
            _pr.writeHeader((500 : go.GoInt));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L82"
        if (!(@:checkr _pr ?? throw "null pointer dereference")._sentResponse) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L83"
            _pr._sendResponse();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/filetransport.go#L85"
        (@:checkr _pr ?? throw "null pointer dereference")._pw.close();
    }
}
