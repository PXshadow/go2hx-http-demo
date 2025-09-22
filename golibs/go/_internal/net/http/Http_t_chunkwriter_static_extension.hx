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
@:keep @:allow(go._internal.net.http.Http.T_chunkWriter_asInterface) class T_chunkWriter_static_extension {
    @:keep
    @:tdfield
    static public function _writeHeader( _cw:go.Ref<go._internal.net.http.Http_t_chunkwriter.T_chunkWriter>, _p:go.Slice<go.GoUInt8>):Void {
        @:recv var _cw:go.Ref<go._internal.net.http.Http_t_chunkwriter.T_chunkWriter> = _cw;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1255"
        if ((@:checkr _cw ?? throw "null pointer dereference")._wroteHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1256"
            return;
        };
        (@:checkr _cw ?? throw "null pointer dereference")._wroteHeader = true;
        var _w = (@:checkr _cw ?? throw "null pointer dereference")._res;
        var _keepAlivesEnabled = ((@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._server._doKeepAlives() : Bool);
        var _isHEAD = ((@:checkr (@:checkr _w ?? throw "null pointer dereference")._req ?? throw "null pointer dereference").method == (("HEAD" : go.GoString)) : Bool);
        var _header = ((@:checkr _cw ?? throw "null pointer dereference")._header : go._internal.net.http.Http_header.Header);
        var _owned = (_header != null : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1271"
        if (!_owned) {
            _header = (@:checkr _w ?? throw "null pointer dereference")._handlerHeader;
        };
        var _excludeHeader:go.GoMap<go.GoString, Bool> = (null : go.GoMap<go.GoString, Bool>);
        var _delHeader = (function(_key:go.GoString):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1276"
            if (_owned) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1277"
                _header.del(_key?.__copy__());
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1278"
                return;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1280"
            {
                var __tmp__ = (_header != null && _header.__exists__(_key?.__copy__()) ? { _0 : _header[_key?.__copy__()], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), __12:go.Slice<go.GoString> = __tmp__._0, _ok:Bool = __tmp__._1;
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1281"
                    return;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1283"
            if (_excludeHeader == null) {
                _excludeHeader = (({
                    final x = new go.GoMap.GoStringMap<Bool>();
                    x.__defaultValue__ = () -> false;
                    {};
                    x;
                } : go.GoMap<go.GoString, Bool>) : go.GoMap<go.GoString, Bool>);
            };
            _excludeHeader[_key] = true;
        } : go.GoString -> Void);
        var _setHeader:go._internal.net.http.Http_t_extraheader.T_extraHeader = ({} : go._internal.net.http.Http_t_extraheader.T_extraHeader);
        var _trailers = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1292"
        if ((@:checkr _cw ?? throw "null pointer dereference")._header != null) for (_k => _ in (@:checkr _cw ?? throw "null pointer dereference")._header) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1293"
            if (go._internal.strings.Strings_hasprefix.hasPrefix(_k?.__copy__(), ("Trailer:" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1294"
                if (_excludeHeader == null) {
                    _excludeHeader = (({
                        final x = new go.GoMap.GoStringMap<Bool>();
                        x.__defaultValue__ = () -> false;
                        {};
                        x;
                    } : go.GoMap<go.GoString, Bool>) : go.GoMap<go.GoString, Bool>);
                };
                _excludeHeader[_k] = true;
                _trailers = true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1301"
        if (((@:checkr _cw ?? throw "null pointer dereference")._header[("Trailer" : go.GoString)] ?? (null : go.Slice<go.GoString>)) != null) for (__12 => _v in ((@:checkr _cw ?? throw "null pointer dereference")._header[("Trailer" : go.GoString)] ?? (null : go.Slice<go.GoString>))) {
            _trailers = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1303"
            go._internal.net.http.Http__foreachheaderelement._foreachHeaderElement(_v?.__copy__(), (@:checkr _cw ?? throw "null pointer dereference")._res._declareTrailer);
        };
        var _te = (_header._get(("Transfer-Encoding" : go.GoString))?.__copy__() : go.GoString);
        var _hasTE = (_te != ((go.Go.str() : go.GoString)) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1323"
        if (((((((@:checkr _w ?? throw "null pointer dereference")._handlerDone.load() && !_trailers : Bool) && !_hasTE : Bool) && go._internal.net.http.Http__bodyallowedforstatus._bodyAllowedForStatus((@:checkr _w ?? throw "null pointer dereference")._status) : Bool) && !_header._has(("Content-Length" : go.GoString)) : Bool) && ((!_isHEAD || ((_p.length) > (0 : go.GoInt) : Bool) : Bool)) : Bool)) {
            (@:checkr _w ?? throw "null pointer dereference")._contentLength = (_p.length : go.GoInt64);
            _setHeader._contentLength = go._internal.strconv.Strconv_appendint.appendInt(((@:checkr (@:checkr _cw ?? throw "null pointer dereference")._res ?? throw "null pointer dereference")._clenBuf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>), (_p.length : go.GoInt64), (10 : go.GoInt));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1330"
        if (((@:checkr _w ?? throw "null pointer dereference")._wants10KeepAlive && _keepAlivesEnabled : Bool)) {
            var _sentLength = (_header._get(("Content-Length" : go.GoString)) != ((go.Go.str() : go.GoString)) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1332"
            if ((_sentLength && (_header._get(("Connection" : go.GoString)) == ("keep-alive" : go.GoString)) : Bool)) {
                (@:checkr _w ?? throw "null pointer dereference")._closeAfterReply = false;
            };
        };
        var _hasCL = ((@:checkr _w ?? throw "null pointer dereference")._contentLength != ((-1i64 : go.GoInt64)) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1340"
        if (((@:checkr _w ?? throw "null pointer dereference")._wants10KeepAlive && (((_isHEAD || _hasCL : Bool) || !go._internal.net.http.Http__bodyallowedforstatus._bodyAllowedForStatus((@:checkr _w ?? throw "null pointer dereference")._status) : Bool)) : Bool)) {
            var __tmp__ = (_header != null && _header.__exists__(("Connection" : go.GoString)) ? { _0 : _header[("Connection" : go.GoString)], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), __13:go.Slice<go.GoString> = __tmp__._0, _connectionHeaderSet:Bool = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1342"
            if (!_connectionHeaderSet) {
                _setHeader._connection = ("keep-alive" : go.GoString);
            };
        } else if ((!(@:checkr _w ?? throw "null pointer dereference")._req.protoAtLeast((1 : go.GoInt), (1 : go.GoInt)) || (@:checkr _w ?? throw "null pointer dereference")._wantsClose : Bool)) {
            (@:checkr _w ?? throw "null pointer dereference")._closeAfterReply = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1349"
        if (((_header._get(("Connection" : go.GoString)) == ("close" : go.GoString)) || !_keepAlivesEnabled : Bool)) {
            (@:checkr _w ?? throw "null pointer dereference")._closeAfterReply = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1365"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = (@:checkr (@:checkr _w ?? throw "null pointer dereference")._req ?? throw "null pointer dereference").body;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_expectcontinuereaderdott_expectcontinuereader.__type__godot_internaldotnetdothttpdotHttp_t_expectcontinuereaderdotT_expectContinueReader })) : go.Ref<go._internal.net.http.Http_t_expectcontinuereader.T_expectContinueReader>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.net.http.Http_t_expectcontinuereader.T_expectContinueReader>), _1 : false };
            }, _ecr = __tmp__._0, _ok = __tmp__._1;
            if ((_ok && !(@:checkr _ecr ?? throw "null pointer dereference")._sawEOF.load() : Bool)) {
                (@:checkr _w ?? throw "null pointer dereference")._closeAfterReply = true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1376"
        if ((((@:checkr (@:checkr _w ?? throw "null pointer dereference")._req ?? throw "null pointer dereference").contentLength != ((0i64 : go.GoInt64)) && !(@:checkr _w ?? throw "null pointer dereference")._closeAfterReply : Bool) && !(@:checkr _w ?? throw "null pointer dereference")._fullDuplex : Bool)) {
            var _discard:Bool = false, _tooBig:Bool = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1379"
            {
                final __type__ = (@:checkr (@:checkr _w ?? throw "null pointer dereference")._req ?? throw "null pointer dereference").body;
                if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_expectcontinuereaderdott_expectcontinuereader.__type__godot_internaldotnetdothttpdotHttp_t_expectcontinuereaderdotT_expectContinueReader }))) {
                    var _bdy:go.Ref<go._internal.net.http.Http_t_expectcontinuereader.T_expectContinueReader> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_expectcontinuereader.T_expectContinueReader>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_expectcontinuereader.T_expectContinueReader>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_expectcontinuereader.T_expectContinueReader>) : __type__.__underlying__().value);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1381"
                    if ((@:checkr (@:checkr _bdy ?? throw "null pointer dereference")._resp ?? throw "null pointer dereference")._wroteContinue) {
                        _discard = true;
                    };
                } else if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bodydott_body.__type__godot_internaldotnetdothttpdotHttp_t_bodydotT_body }))) {
                    var _bdy:go.Ref<go._internal.net.http.Http_t_body.T_body> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_body.T_body>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_body.T_body>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_body.T_body>) : __type__.__underlying__().value);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1385"
                    (@:checkr _bdy ?? throw "null pointer dereference")._mu.lock();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1386"
                    if ((@:checkr _bdy ?? throw "null pointer dereference")._closed) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1388"
                        if (!(@:checkr _bdy ?? throw "null pointer dereference")._sawEOF) {
                            (@:checkr _w ?? throw "null pointer dereference")._closeAfterReply = true;
                        };
                    } else if ((_bdy._unreadDataSizeLocked() >= (262144i64 : go.GoInt64) : Bool)) {
                        _tooBig = true;
                    } else {
                        _discard = true;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1397"
                    (@:checkr _bdy ?? throw "null pointer dereference")._mu.unlock();
                } else {
                    var _bdy:go._internal.io.Io_readcloser.ReadCloser = __type__ == null ? (null : go._internal.io.Io_readcloser.ReadCloser) : cast __type__;
                    _discard = true;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1402"
            if (_discard) {
                var __tmp__ = go._internal.io.Io_copyn.copyN(go._internal.io.Io_discard.discard, (@:checkr _w ?? throw "null pointer dereference")._reqBody, (262145i64 : go.GoInt64)), __13:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1404"
                {
                    final __value__ = _err;
                    if (__value__ == null) {
                        _tooBig = true;
                    } else if (({
                        final __t__ = __value__;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }) == (({
                        final __t__ = go._internal.net.http.Http_errbodyreadafterclose.errBodyReadAfterClose;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }))) {} else if (({
                        final __t__ = __value__;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }) == (({
                        final __t__ = go._internal.io.Io_eof.eOF;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }))) {
                        _err = (@:checkr _w ?? throw "null pointer dereference")._reqBody.close();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1413"
                        if (_err != null) {
                            (@:checkr _w ?? throw "null pointer dereference")._closeAfterReply = true;
                        };
                    } else {
                        (@:checkr _w ?? throw "null pointer dereference")._closeAfterReply = true;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1424"
            if (_tooBig) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1425"
                _w._requestTooLarge();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1426"
                _delHeader(("Connection" : go.GoString));
                _setHeader._connection = ("close" : go.GoString);
            };
        };
        var _code = ((@:checkr _w ?? throw "null pointer dereference")._status : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1432"
        if (go._internal.net.http.Http__bodyallowedforstatus._bodyAllowedForStatus(_code)) {
            var __tmp__ = (_header != null && _header.__exists__(("Content-Type" : go.GoString)) ? { _0 : _header[("Content-Type" : go.GoString)], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), __13:go.Slice<go.GoString> = __tmp__._0, _haveType:Bool = __tmp__._1;
            var _ce = (_header.get(("Content-Encoding" : go.GoString))?.__copy__() : go.GoString);
            var _hasCE = ((_ce.length) > (0 : go.GoInt) : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1440"
            if ((((!_hasCE && !_haveType : Bool) && !_hasTE : Bool) && ((_p.length) > (0 : go.GoInt) : Bool) : Bool)) {
                _setHeader._contentType = go._internal.net.http.Http_detectcontenttype.detectContentType(_p)?.__copy__();
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1444"
            if (go._internal.net.http.Http__suppressedheaders._suppressedHeaders(_code) != null) for (__13 => _k in go._internal.net.http.Http__suppressedheaders._suppressedHeaders(_code)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1445"
                _delHeader(_k?.__copy__());
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1449"
        if (!_header._has(("Date" : go.GoString))) {
            _setHeader._date = go._internal.net.http.Http__appendtime._appendTime(((@:checkr (@:checkr _cw ?? throw "null pointer dereference")._res ?? throw "null pointer dereference")._dateBuf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>), go._internal.time.Time_now.now()?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1453"
        if (((_hasCL && _hasTE : Bool) && (_te != ("identity" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1456"
            (@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._server._logf(("http: WriteHeader called with both Transfer-Encoding of %q and a Content-Length of %d" : go.GoString), new go.AnyInterface(_te, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface((@:checkr _w ?? throw "null pointer dereference")._contentLength, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int64_kind))));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1458"
            _delHeader(("Content-Length" : go.GoString));
            _hasCL = false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1462"
        if ((((@:checkr (@:checkr _w ?? throw "null pointer dereference")._req ?? throw "null pointer dereference").method == (("HEAD" : go.GoString)) || !go._internal.net.http.Http__bodyallowedforstatus._bodyAllowedForStatus(_code) : Bool) || (_code == (204 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1464"
            _delHeader(("Transfer-Encoding" : go.GoString));
        } else if (_hasCL) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1467"
            _delHeader(("Transfer-Encoding" : go.GoString));
        } else if ((@:checkr _w ?? throw "null pointer dereference")._req.protoAtLeast((1 : go.GoInt), (1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1474"
            if ((_hasTE && (_te == ("identity" : go.GoString)) : Bool)) {
                (@:checkr _cw ?? throw "null pointer dereference")._chunking = false;
                (@:checkr _w ?? throw "null pointer dereference")._closeAfterReply = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1477"
                _delHeader(("Transfer-Encoding" : go.GoString));
            } else {
                (@:checkr _cw ?? throw "null pointer dereference")._chunking = true;
                _setHeader._transferEncoding = ("chunked" : go.GoString);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1483"
                if ((_hasTE && (_te == ("chunked" : go.GoString)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1485"
                    _delHeader(("Transfer-Encoding" : go.GoString));
                };
            };
        } else {
            (@:checkr _w ?? throw "null pointer dereference")._closeAfterReply = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1493"
            _delHeader(("Transfer-Encoding" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1497"
        if ((@:checkr _cw ?? throw "null pointer dereference")._chunking) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1498"
            _delHeader(("Content-Length" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1500"
        if (!(@:checkr _w ?? throw "null pointer dereference")._req.protoAtLeast((1 : go.GoInt), (0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1501"
            return;
        };
        var _delConnectionHeader = (((@:checkr _w ?? throw "null pointer dereference")._closeAfterReply && ((!_keepAlivesEnabled || !go._internal.net.http.Http__hastoken._hasToken((@:checkr _cw ?? throw "null pointer dereference")._header._get(("Connection" : go.GoString))?.__copy__(), ("close" : go.GoString)) : Bool)) : Bool) && !go._internal.net.http.Http__isprotocolswitchresponse._isProtocolSwitchResponse((@:checkr _w ?? throw "null pointer dereference")._status, _header) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1510"
        if (_delConnectionHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1511"
            _delHeader(("Connection" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1512"
            if ((@:checkr _w ?? throw "null pointer dereference")._req.protoAtLeast((1 : go.GoInt), (1 : go.GoInt))) {
                _setHeader._connection = ("close" : go.GoString);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1517"
        go._internal.net.http.Http__writestatusline._writeStatusLine((@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._bufw, (@:checkr _w ?? throw "null pointer dereference")._req.protoAtLeast((1 : go.GoInt), (1 : go.GoInt)), _code, ((@:checkr _w ?? throw "null pointer dereference")._statusBuf.__slice__(0) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1518"
        (@:checkr _cw ?? throw "null pointer dereference")._header.writeSubset(go.Go.asInterface((@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._bufw, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter })), _excludeHeader);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1519"
        _setHeader.write((@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._bufw);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1520"
        (@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._bufw.write(go._internal.net.http.Http__crlf._crlf);
    }
    @:keep
    @:tdfield
    static public function _close( _cw:go.Ref<go._internal.net.http.Http_t_chunkwriter.T_chunkWriter>):Void {
        @:recv var _cw:go.Ref<go._internal.net.http.Http_t_chunkwriter.T_chunkWriter> = _cw;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L406"
        if (!(@:checkr _cw ?? throw "null pointer dereference")._wroteHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L407"
            _cw._writeHeader((null : go.Slice<go.GoUInt8>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L409"
        if ((@:checkr _cw ?? throw "null pointer dereference")._chunking) {
            var _bw = (@:checkr (@:checkr (@:checkr _cw ?? throw "null pointer dereference")._res ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._bufw;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L412"
            _bw.writeString(("0\r\n" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L413"
            {
                var _trailers = ((@:checkr _cw ?? throw "null pointer dereference")._res._finalTrailers() : go._internal.net.http.Http_header.Header);
                if (_trailers != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L414"
                    _trailers.write(go.Go.asInterface(_bw, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter })));
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L418"
            _bw.writeString(("\r\n" : go.GoString));
        };
    }
    @:keep
    @:tdfield
    static public function _flush( _cw:go.Ref<go._internal.net.http.Http_t_chunkwriter.T_chunkWriter>):go.Error {
        @:recv var _cw:go.Ref<go._internal.net.http.Http_t_chunkwriter.T_chunkWriter> = _cw;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L399"
        if (!(@:checkr _cw ?? throw "null pointer dereference")._wroteHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L400"
            _cw._writeHeader((null : go.Slice<go.GoUInt8>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L402"
        return (@:checkr (@:checkr (@:checkr _cw ?? throw "null pointer dereference")._res ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._bufw.flush();
    }
    @:keep
    @:tdfield
    static public function write( _cw:go.Ref<go._internal.net.http.Http_t_chunkwriter.T_chunkWriter>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _cw:go.Ref<go._internal.net.http.Http_t_chunkwriter.T_chunkWriter> = _cw;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L374"
        if (!(@:checkr _cw ?? throw "null pointer dereference")._wroteHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L375"
            _cw._writeHeader(_p);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L377"
        if ((@:checkr (@:checkr (@:checkr _cw ?? throw "null pointer dereference")._res ?? throw "null pointer dereference")._req ?? throw "null pointer dereference").method == (("HEAD" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L379"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (_p.length), _1 : (null : go.Error) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L381"
        if ((@:checkr _cw ?? throw "null pointer dereference")._chunking) {
            {
                var __tmp__ = go._internal.fmt.Fmt_fprintf.fprintf(go.Go.asInterface((@:checkr (@:checkr (@:checkr _cw ?? throw "null pointer dereference")._res ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._bufw, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter })), ("%x\r\n" : go.GoString), new go.AnyInterface((_p.length), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L383"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L384"
                (@:checkr (@:checkr (@:checkr _cw ?? throw "null pointer dereference")._res ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._rwc.close();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L385"
                return { _0 : _n, _1 : _err };
            };
        };
        {
            var __tmp__ = (@:checkr (@:checkr (@:checkr _cw ?? throw "null pointer dereference")._res ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._bufw.write(_p);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L389"
        if (((@:checkr _cw ?? throw "null pointer dereference")._chunking && (_err == null) : Bool)) {
            {
                var __tmp__ = (@:checkr (@:checkr (@:checkr _cw ?? throw "null pointer dereference")._res ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._bufw.write(go._internal.net.http.Http__crlf._crlf);
                _err = @:tmpset0 __tmp__._1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L392"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L393"
            (@:checkr (@:checkr (@:checkr _cw ?? throw "null pointer dereference")._res ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._rwc.close();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L395"
        return { _0 : _n, _1 : _err };
    }
}
