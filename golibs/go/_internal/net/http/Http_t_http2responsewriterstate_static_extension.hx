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
@:keep @:allow(go._internal.net.http.Http.T_http2responseWriterState_asInterface) class T_http2responseWriterState_static_extension {
    @:keep
    @:tdfield
    static public function _writeHeader( _rws:go.Ref<go._internal.net.http.Http_t_http2responsewriterstate.T_http2responseWriterState>, _code:go.GoInt):Void {
        @:recv var _rws:go.Ref<go._internal.net.http.Http_t_http2responsewriterstate.T_http2responseWriterState> = _rws;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6729"
        if ((@:checkr _rws ?? throw "null pointer dereference")._wroteHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6730"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6733"
        go._internal.net.http.Http__http2checkwriteheadercode._http2checkWriteHeaderCode(_code);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6736"
        if (((_code >= (100 : go.GoInt) : Bool) && (_code <= (199 : go.GoInt) : Bool) : Bool)) {
            var _h = ((@:checkr _rws ?? throw "null pointer dereference")._handlerHeader : go._internal.net.http.Http_header.Header);
            var __tmp__ = (_h != null && _h.__exists__(("Content-Length" : go.GoString)) ? { _0 : _h[("Content-Length" : go.GoString)], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), __12:go.Slice<go.GoString> = __tmp__._0, _cl:Bool = __tmp__._1;
            var __tmp__ = (_h != null && _h.__exists__(("Transfer-Encoding" : go.GoString)) ? { _0 : _h[("Transfer-Encoding" : go.GoString)], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), __13:go.Slice<go.GoString> = __tmp__._0, _te:Bool = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6742"
            if ((_cl || _te : Bool)) {
                _h = _h.clone();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6744"
                _h.del(("Content-Length" : go.GoString));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6745"
                _h.del(("Transfer-Encoding" : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6748"
            if ((@:checkr _rws ?? throw "null pointer dereference")._conn._writeHeaders((@:checkr _rws ?? throw "null pointer dereference")._stream, (go.Go.setRef(({ _streamID : (@:checkr (@:checkr _rws ?? throw "null pointer dereference")._stream ?? throw "null pointer dereference")._id, _httpResCode : _code, _h : _h, _endStream : ((@:checkr _rws ?? throw "null pointer dereference")._handlerDone && !_rws._hasTrailers() : Bool) } : go._internal.net.http.Http_t_http2writeresheaders.T_http2writeResHeaders), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writeresheadersdott_http2writeresheaders.__type__godot_internaldotnetdothttpdotHttp_t_http2writeresheadersdotT_http2writeResHeaders })) : go.Ref<go._internal.net.http.Http_t_http2writeresheaders.T_http2writeResHeaders>)) != null) {
                (@:checkr _rws ?? throw "null pointer dereference")._dirty = true;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6757"
            return;
        };
        (@:checkr _rws ?? throw "null pointer dereference")._wroteHeader = true;
        (@:checkr _rws ?? throw "null pointer dereference")._status = _code;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6762"
        if ((((@:checkr _rws ?? throw "null pointer dereference")._handlerHeader.length) > (0 : go.GoInt) : Bool)) {
            (@:checkr _rws ?? throw "null pointer dereference")._snapHeader = go._internal.net.http.Http__http2cloneheader._http2cloneHeader((@:checkr _rws ?? throw "null pointer dereference")._handlerHeader);
        };
    }
    @:keep
    @:tdfield
    static public function _promoteUndeclaredTrailers( _rws:go.Ref<go._internal.net.http.Http_t_http2responsewriterstate.T_http2responseWriterState>):Void {
        @:recv var _rws:go.Ref<go._internal.net.http.Http_t_http2responsewriterstate.T_http2responseWriterState> = _rws;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6575"
        if ((@:checkr _rws ?? throw "null pointer dereference")._handlerHeader != null) for (_k => _vv in (@:checkr _rws ?? throw "null pointer dereference")._handlerHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6576"
            if (!go._internal.strings.Strings_hasprefix.hasPrefix(_k?.__copy__(), ("Trailer:" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6577"
                continue;
            };
            var _trailerKey = (go._internal.strings.Strings_trimprefix.trimPrefix(_k?.__copy__(), ("Trailer:" : go.GoString))?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6580"
            _rws._declareTrailer(_trailerKey?.__copy__());
            (@:checkr _rws ?? throw "null pointer dereference")._handlerHeader[go._internal.net.http.Http_canonicalheaderkey.canonicalHeaderKey(_trailerKey?.__copy__())] = _vv;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6584"
        if ((((@:checkr _rws ?? throw "null pointer dereference")._trailers.length) > (1 : go.GoInt) : Bool)) {
            var _sorter = (go.Go.typeAssert(go._internal.net.http.Http__http2sorterpool._http2sorterPool.get(), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2sorterdott_http2sorter.__type__godot_internaldotnetdothttpdotHttp_t_http2sorterdotT_http2sorter })) : go.Ref<go._internal.net.http.Http_t_http2sorter.T_http2sorter>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6586"
            _sorter.sortStrings((@:checkr _rws ?? throw "null pointer dereference")._trailers);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6587"
            go._internal.net.http.Http__http2sorterpool._http2sorterPool.put(new go.AnyInterface(go.Go.asInterface(_sorter, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2sorterdott_http2sorter.__type__godot_internaldotnetdothttpdotHttp_t_http2sorterdotT_http2sorter), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2sorterdott_http2sorter.__type__godot_internaldotnetdothttpdotHttp_t_http2sorterdotT_http2sorter }))));
        };
    }
    @:keep
    @:tdfield
    static public function _writeChunk( _rws:go.Ref<go._internal.net.http.Http_t_http2responsewriterstate.T_http2responseWriterState>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _rws:go.Ref<go._internal.net.http.Http_t_http2responsewriterstate.T_http2responseWriterState> = _rws;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6431"
        if (!(@:checkr _rws ?? throw "null pointer dereference")._wroteHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6432"
            _rws._writeHeader((200 : go.GoInt));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6435"
        if ((@:checkr _rws ?? throw "null pointer dereference")._handlerDone) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6436"
            _rws._promoteUndeclaredTrailers();
        };
        var _isHeadResp = ((@:checkr (@:checkr _rws ?? throw "null pointer dereference")._req ?? throw "null pointer dereference").method == (("HEAD" : go.GoString)) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6440"
        if (!(@:checkr _rws ?? throw "null pointer dereference")._sentHeader) {
            (@:checkr _rws ?? throw "null pointer dereference")._sentHeader = true;
            var _ctype:go.GoString = ("" : go.GoString), _clen:go.GoString = ("" : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6443"
            {
                _clen = (@:checkr _rws ?? throw "null pointer dereference")._snapHeader.get(("Content-Length" : go.GoString))?.__copy__();
                if (_clen != ((go.Go.str() : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6444"
                    (@:checkr _rws ?? throw "null pointer dereference")._snapHeader.del(("Content-Length" : go.GoString));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6445"
                    {
                        var __tmp__ = go._internal.strconv.Strconv_parseuint.parseUint(_clen?.__copy__(), (10 : go.GoInt), (63 : go.GoInt)), _cl:go.GoUInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                        if (_err == null) {
                            (@:checkr _rws ?? throw "null pointer dereference")._sentContentLen = (_cl : go.GoInt64);
                        } else {
                            _clen = (go.Go.str() : go.GoString)?.__copy__();
                        };
                    };
                };
            };
            var __tmp__ = ((@:checkr _rws ?? throw "null pointer dereference")._snapHeader != null && (@:checkr _rws ?? throw "null pointer dereference")._snapHeader.__exists__(("Content-Length" : go.GoString)) ? { _0 : (@:checkr _rws ?? throw "null pointer dereference")._snapHeader[("Content-Length" : go.GoString)], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), __12:go.Slice<go.GoString> = __tmp__._0, _hasContentLength:Bool = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6452"
            if (((((!_hasContentLength && _clen == ((go.Go.str() : go.GoString)) : Bool) && (@:checkr _rws ?? throw "null pointer dereference")._handlerDone : Bool) && go._internal.net.http.Http__http2bodyallowedforstatus._http2bodyAllowedForStatus((@:checkr _rws ?? throw "null pointer dereference")._status) : Bool) && ((((_p.length) > (0 : go.GoInt) : Bool) || !_isHeadResp : Bool)) : Bool)) {
                _clen = go._internal.strconv.Strconv_itoa.itoa((_p.length))?.__copy__();
            };
            var __tmp__ = ((@:checkr _rws ?? throw "null pointer dereference")._snapHeader != null && (@:checkr _rws ?? throw "null pointer dereference")._snapHeader.__exists__(("Content-Type" : go.GoString)) ? { _0 : (@:checkr _rws ?? throw "null pointer dereference")._snapHeader[("Content-Type" : go.GoString)], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), __13:go.Slice<go.GoString> = __tmp__._0, _hasContentType:Bool = __tmp__._1;
            var _ce = ((@:checkr _rws ?? throw "null pointer dereference")._snapHeader.get(("Content-Encoding" : go.GoString))?.__copy__() : go.GoString);
            var _hasCE = ((_ce.length) > (0 : go.GoInt) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6460"
            if ((((!_hasCE && !_hasContentType : Bool) && go._internal.net.http.Http__http2bodyallowedforstatus._http2bodyAllowedForStatus((@:checkr _rws ?? throw "null pointer dereference")._status) : Bool) && ((_p.length) > (0 : go.GoInt) : Bool) : Bool)) {
                _ctype = go._internal.net.http.Http_detectcontenttype.detectContentType(_p)?.__copy__();
            };
            var _date:go.GoString = ("" : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6464"
            {
                var __tmp__ = ((@:checkr _rws ?? throw "null pointer dereference")._snapHeader != null && (@:checkr _rws ?? throw "null pointer dereference")._snapHeader.__exists__(("Date" : go.GoString)) ? { _0 : (@:checkr _rws ?? throw "null pointer dereference")._snapHeader[("Date" : go.GoString)], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), __14:go.Slice<go.GoString> = __tmp__._0, _ok:Bool = __tmp__._1;
                if (!_ok) {
                    _date = go._internal.time.Time_now.now().uTC().format(("Mon, 02 Jan 2006 15:04:05 GMT" : go.GoString))?.__copy__();
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6469"
            if (((@:checkr _rws ?? throw "null pointer dereference")._snapHeader[("Trailer" : go.GoString)] ?? (null : go.Slice<go.GoString>)) != null) for (__15 => _v in ((@:checkr _rws ?? throw "null pointer dereference")._snapHeader[("Trailer" : go.GoString)] ?? (null : go.Slice<go.GoString>))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6470"
                go._internal.net.http.Http__http2foreachheaderelement._http2foreachHeaderElement(_v?.__copy__(), _rws._declareTrailer);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6478"
            {
                var __tmp__ = ((@:checkr _rws ?? throw "null pointer dereference")._snapHeader != null && (@:checkr _rws ?? throw "null pointer dereference")._snapHeader.__exists__(("Connection" : go.GoString)) ? { _0 : (@:checkr _rws ?? throw "null pointer dereference")._snapHeader[("Connection" : go.GoString)], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), __16:go.Slice<go.GoString> = __tmp__._0, _ok:Bool = __tmp__._1;
                if (_ok) {
                    var _v = ((@:checkr _rws ?? throw "null pointer dereference")._snapHeader.get(("Connection" : go.GoString))?.__copy__() : go.GoString);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6480"
                    if ((@:checkr _rws ?? throw "null pointer dereference")._snapHeader != null) (@:checkr _rws ?? throw "null pointer dereference")._snapHeader.__remove__(("Connection" : go.GoString));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6481"
                    if (_v == (("close" : go.GoString))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6482"
                        (@:checkr _rws ?? throw "null pointer dereference")._conn._startGracefulShutdown();
                    };
                };
            };
            var _endStream = (((((@:checkr _rws ?? throw "null pointer dereference")._handlerDone && !_rws._hasTrailers() : Bool) && (_p.length == (0 : go.GoInt)) : Bool)) || _isHeadResp : Bool);
            _err = (@:checkr _rws ?? throw "null pointer dereference")._conn._writeHeaders((@:checkr _rws ?? throw "null pointer dereference")._stream, (go.Go.setRef(({ _streamID : (@:checkr (@:checkr _rws ?? throw "null pointer dereference")._stream ?? throw "null pointer dereference")._id, _httpResCode : (@:checkr _rws ?? throw "null pointer dereference")._status, _h : (@:checkr _rws ?? throw "null pointer dereference")._snapHeader, _endStream : _endStream, _contentType : _ctype?.__copy__(), _contentLength : _clen?.__copy__(), _date : _date?.__copy__() } : go._internal.net.http.Http_t_http2writeresheaders.T_http2writeResHeaders), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writeresheadersdott_http2writeresheaders.__type__godot_internaldotnetdothttpdotHttp_t_http2writeresheadersdotT_http2writeResHeaders })) : go.Ref<go._internal.net.http.Http_t_http2writeresheaders.T_http2writeResHeaders>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6496"
            if (_err != null) {
                (@:checkr _rws ?? throw "null pointer dereference")._dirty = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6498"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _err };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6500"
            if (_endStream) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6501"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6504"
        if (_isHeadResp) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6505"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (_p.length), _1 : (null : go.Error) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6507"
        if (((_p.length == (0 : go.GoInt)) && !(@:checkr _rws ?? throw "null pointer dereference")._handlerDone : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6508"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _hasNonemptyTrailers = (_rws._hasNonemptyTrailers() : Bool);
        var _endStream = ((@:checkr _rws ?? throw "null pointer dereference")._handlerDone && !_hasNonemptyTrailers : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6515"
        if ((((_p.length) > (0 : go.GoInt) : Bool) || _endStream : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6517"
            {
                var _err = ((@:checkr _rws ?? throw "null pointer dereference")._conn._writeDataFromHandler((@:checkr _rws ?? throw "null pointer dereference")._stream, _p, _endStream) : go.Error);
                if (_err != null) {
                    (@:checkr _rws ?? throw "null pointer dereference")._dirty = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6519"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _err };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6523"
        if (((@:checkr _rws ?? throw "null pointer dereference")._handlerDone && _hasNonemptyTrailers : Bool)) {
            _err = (@:checkr _rws ?? throw "null pointer dereference")._conn._writeHeaders((@:checkr _rws ?? throw "null pointer dereference")._stream, (go.Go.setRef(({ _streamID : (@:checkr (@:checkr _rws ?? throw "null pointer dereference")._stream ?? throw "null pointer dereference")._id, _h : (@:checkr _rws ?? throw "null pointer dereference")._handlerHeader, _trailers : (@:checkr _rws ?? throw "null pointer dereference")._trailers, _endStream : true } : go._internal.net.http.Http_t_http2writeresheaders.T_http2writeResHeaders), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writeresheadersdott_http2writeresheaders.__type__godot_internaldotnetdothttpdotHttp_t_http2writeresheadersdotT_http2writeResHeaders })) : go.Ref<go._internal.net.http.Http_t_http2writeresheaders.T_http2writeResHeaders>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6530"
            if (_err != null) {
                (@:checkr _rws ?? throw "null pointer dereference")._dirty = true;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6533"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (_p.length), _1 : _err };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6535"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (_p.length), _1 : (null : go.Error) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _declareTrailer( _rws:go.Ref<go._internal.net.http.Http_t_http2responsewriterstate.T_http2responseWriterState>, _k:go.GoString):Void {
        @:recv var _rws:go.Ref<go._internal.net.http.Http_t_http2responsewriterstate.T_http2responseWriterState> = _rws;
        _k = go._internal.net.http.Http_canonicalheaderkey.canonicalHeaderKey(_k?.__copy__())?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6414"
        if (!_internal.golangdotorg.x.net.http.httpguts.Httpguts_validtrailerheader.validTrailerHeader(_k?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6416"
            (@:checkr _rws ?? throw "null pointer dereference")._conn._logf(("ignoring invalid trailer %q" : go.GoString), new go.AnyInterface(_k, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6417"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6419"
        if (!go._internal.net.http.Http__http2strslicecontains._http2strSliceContains((@:checkr _rws ?? throw "null pointer dereference")._trailers, _k?.__copy__())) {
            (@:checkr _rws ?? throw "null pointer dereference")._trailers = ((@:checkr _rws ?? throw "null pointer dereference")._trailers.__append__(_k?.__copy__()) : go.Slice<go.GoString>);
        };
    }
    @:keep
    @:tdfield
    static public function _hasNonemptyTrailers( _rws:go.Ref<go._internal.net.http.Http_t_http2responsewriterstate.T_http2responseWriterState>):Bool {
        @:recv var _rws:go.Ref<go._internal.net.http.Http_t_http2responsewriterstate.T_http2responseWriterState> = _rws;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6401"
        if ((@:checkr _rws ?? throw "null pointer dereference")._trailers != null) for (__12 => _trailer in (@:checkr _rws ?? throw "null pointer dereference")._trailers) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6402"
            {
                var __tmp__ = ((@:checkr _rws ?? throw "null pointer dereference")._handlerHeader != null && (@:checkr _rws ?? throw "null pointer dereference")._handlerHeader.__exists__(_trailer?.__copy__()) ? { _0 : (@:checkr _rws ?? throw "null pointer dereference")._handlerHeader[_trailer?.__copy__()], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), __13:go.Slice<go.GoString> = __tmp__._0, _ok:Bool = __tmp__._1;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6403"
                    return true;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6406"
        return false;
    }
    @:keep
    @:tdfield
    static public function _hasTrailers( _rws:go.Ref<go._internal.net.http.Http_t_http2responsewriterstate.T_http2responseWriterState>):Bool {
        @:recv var _rws:go.Ref<go._internal.net.http.Http_t_http2responsewriterstate.T_http2responseWriterState> = _rws;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6398"
        return (((@:checkr _rws ?? throw "null pointer dereference")._trailers.length) > (0 : go.GoInt) : Bool);
    }
}
