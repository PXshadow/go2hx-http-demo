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
@:keep @:allow(go._internal.net.http.Http.Request_asInterface) class Request_static_extension {
    @:keep
    @:tdfield
    static public function _requiresHTTP1( _r:go.Ref<go._internal.net.http.Http_request.Request>):Bool {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1486"
        return (go._internal.net.http.Http__hastoken._hasToken((@:checkr _r ?? throw "null pointer dereference").header.get(("Connection" : go.GoString))?.__copy__(), ("upgrade" : go.GoString)) && go._internal.net.http.internal.ascii.Ascii_equalfold.equalFold((@:checkr _r ?? throw "null pointer dereference").header.get(("Upgrade" : go.GoString))?.__copy__(), ("websocket" : go.GoString)) : Bool);
    }
    @:keep
    @:tdfield
    static public function _outgoingLength( _r:go.Ref<go._internal.net.http.Http_request.Request>):go.GoInt64 {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1459"
        if ((((@:checkr _r ?? throw "null pointer dereference").body == null) || (({
            final __t__ = (@:checkr _r ?? throw "null pointer dereference").body;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == new go.AnyInterface(go.Go.asInterface(go._internal.net.http.Http_nobody.noBody, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nobodydott_nobody.__type__godot_internaldotnetdothttpdotHttp_t_nobodydotT_noBody), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nobodydott_nobody.__type__godot_internaldotnetdothttpdotHttp_t_nobodydotT_noBody))) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1460"
            return (0i64 : go.GoInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1462"
        if ((@:checkr _r ?? throw "null pointer dereference").contentLength != ((0i64 : go.GoInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1463"
            return (@:checkr _r ?? throw "null pointer dereference").contentLength;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1465"
        return (-1i64 : go.GoInt64);
    }
    @:keep
    @:tdfield
    static public function _isReplayable( _r:go.Ref<go._internal.net.http.Http_request.Request>):Bool {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1441"
        if ((((@:checkr _r ?? throw "null pointer dereference").body == null || ({
            final __t__ = (@:checkr _r ?? throw "null pointer dereference").body;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == (new go.AnyInterface(go.Go.asInterface(go._internal.net.http.Http_nobody.noBody, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nobodydott_nobody.__type__godot_internaldotnetdothttpdotHttp_t_nobodydotT_noBody), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nobodydott_nobody.__type__godot_internaldotnetdothttpdotHttp_t_nobodydotT_noBody))) : Bool) || ((@:checkr _r ?? throw "null pointer dereference").getBody != null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1442"
            {
                final __value__ = go._internal.net.http.Http__valueordefault._valueOrDefault((@:checkr _r ?? throw "null pointer dereference").method?.__copy__(), ("GET" : go.GoString));
                if (__value__ == (("GET" : go.GoString)) || __value__ == (("HEAD" : go.GoString)) || __value__ == (("OPTIONS" : go.GoString)) || __value__ == (("TRACE" : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1444"
                    return true;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1449"
            if (((@:checkr _r ?? throw "null pointer dereference").header._has(("Idempotency-Key" : go.GoString)) || (@:checkr _r ?? throw "null pointer dereference").header._has(("X-Idempotency-Key" : go.GoString)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1450"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1453"
        return false;
    }
    @:keep
    @:tdfield
    static public function _closeBody( _r:go.Ref<go._internal.net.http.Http_request.Request>):go.Error {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1434"
        if ((@:checkr _r ?? throw "null pointer dereference").body == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1435"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1437"
        return (@:checkr _r ?? throw "null pointer dereference").body.close();
    }
    @:keep
    @:tdfield
    static public function _wantsClose( _r:go.Ref<go._internal.net.http.Http_request.Request>):Bool {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1427"
        if ((@:checkr _r ?? throw "null pointer dereference").close) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1428"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1430"
        return go._internal.net.http.Http__hastoken._hasToken((@:checkr _r ?? throw "null pointer dereference").header._get(("Connection" : go.GoString))?.__copy__(), ("close" : go.GoString));
    }
    @:keep
    @:tdfield
    static public function _wantsHttp10KeepAlive( _r:go.Ref<go._internal.net.http.Http_request.Request>):Bool {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1420"
        if ((((@:checkr _r ?? throw "null pointer dereference").protoMajor != (1 : go.GoInt)) || ((@:checkr _r ?? throw "null pointer dereference").protoMinor != (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1421"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1423"
        return go._internal.net.http.Http__hastoken._hasToken((@:checkr _r ?? throw "null pointer dereference").header._get(("Connection" : go.GoString))?.__copy__(), ("keep-alive" : go.GoString));
    }
    @:keep
    @:tdfield
    static public function _expectsContinue( _r:go.Ref<go._internal.net.http.Http_request.Request>):Bool {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1416"
        return go._internal.net.http.Http__hastoken._hasToken((@:checkr _r ?? throw "null pointer dereference").header._get(("Expect" : go.GoString))?.__copy__(), ("100-continue" : go.GoString));
    }
    @:keep
    @:tdfield
    static public function formFile( _r:go.Ref<go._internal.net.http.Http_request.Request>, _key:go.GoString):{ var _0 : go._internal.mime.multipart.Multipart_file.File; var _1 : go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>; var _2 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1397"
        if ((@:checkr _r ?? throw "null pointer dereference").multipartForm == (go._internal.net.http.Http__multipartbyreader._multipartByReader)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1398"
            return { _0 : (null : go._internal.mime.multipart.Multipart_file.File), _1 : null, _2 : go._internal.errors.Errors_new_.new_(("http: multipart handled by MultipartReader" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1400"
        if (({
            final value = (@:checkr _r ?? throw "null pointer dereference").multipartForm;
            (value == null || (value : Dynamic).__nil__);
        })) {
            var _err = (_r.parseMultipartForm((33554432i64 : go.GoInt64)) : go.Error);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1402"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1403"
                return { _0 : (null : go._internal.mime.multipart.Multipart_file.File), _1 : null, _2 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1406"
        if ((({
            final value = (@:checkr _r ?? throw "null pointer dereference").multipartForm;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && ((@:checkr (@:checkr _r ?? throw "null pointer dereference").multipartForm ?? throw "null pointer dereference").file != null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1407"
            {
                var _fhs = ((@:checkr (@:checkr _r ?? throw "null pointer dereference").multipartForm ?? throw "null pointer dereference").file[_key] ?? (null : go.Slice<go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>>));
                if (((_fhs.length) > (0 : go.GoInt) : Bool)) {
                    var __tmp__ = _fhs[(0 : go.GoInt)].open(), _f:go._internal.mime.multipart.Multipart_file.File = __tmp__._0, _err:go.Error = __tmp__._1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1409"
                    return { _0 : _f, _1 : _fhs[(0 : go.GoInt)], _2 : _err };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1412"
        return { _0 : (null : go._internal.mime.multipart.Multipart_file.File), _1 : null, _2 : go._internal.net.http.Http_errmissingfile.errMissingFile };
    }
    @:keep
    @:tdfield
    static public function postFormValue( _r:go.Ref<go._internal.net.http.Http_request.Request>, _key:go.GoString):go.GoString {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1385"
        if ((@:checkr _r ?? throw "null pointer dereference").postForm == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1386"
            _r.parseMultipartForm((33554432i64 : go.GoInt64));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1388"
        {
            var _vs = ((@:checkr _r ?? throw "null pointer dereference").postForm[_key] ?? (null : go.Slice<go.GoString>));
            if (((_vs.length) > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1389"
                return _vs[(0 : go.GoInt)]?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1391"
        return (go.Go.str() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function formValue( _r:go.Ref<go._internal.net.http.Http_request.Request>, _key:go.GoString):go.GoString {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1370"
        if ((@:checkr _r ?? throw "null pointer dereference").form == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1371"
            _r.parseMultipartForm((33554432i64 : go.GoInt64));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1373"
        {
            var _vs = ((@:checkr _r ?? throw "null pointer dereference").form[_key] ?? (null : go.Slice<go.GoString>));
            if (((_vs.length) > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1374"
                return _vs[(0 : go.GoInt)]?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1376"
        return (go.Go.str() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function parseMultipartForm( _r:go.Ref<go._internal.net.http.Http_request.Request>, _maxMemory:go.GoInt64):go.Error {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1325"
        if ((@:checkr _r ?? throw "null pointer dereference").multipartForm == (go._internal.net.http.Http__multipartbyreader._multipartByReader)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1326"
            return go._internal.errors.Errors_new_.new_(("http: multipart handled by MultipartReader" : go.GoString));
        };
        var _parseFormErr:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1329"
        if ((@:checkr _r ?? throw "null pointer dereference").form == null) {
            _parseFormErr = _r.parseForm();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1334"
        if (({
            final value = (@:checkr _r ?? throw "null pointer dereference").multipartForm;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1335"
            return (null : go.Error);
        };
        var __tmp__ = _r._multipartReader(false), _mr:go.Ref<go._internal.mime.multipart.Multipart_reader.Reader> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1339"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1340"
            return _err;
        };
        var __tmp__ = _mr.readForm(_maxMemory), _f:go.Ref<go._internal.mime.multipart.Multipart_form.Form> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1344"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1345"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1348"
        if ((@:checkr _r ?? throw "null pointer dereference").postForm == null) {
            (@:checkr _r ?? throw "null pointer dereference").postForm = (({
                final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
                x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
                {};
                x;
            } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.url.Url_values.Values);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1351"
        if ((@:checkr _f ?? throw "null pointer dereference").value != null) for (_k => _v in (@:checkr _f ?? throw "null pointer dereference").value) {
            (@:checkr _r ?? throw "null pointer dereference").form[_k] = (((@:checkr _r ?? throw "null pointer dereference").form[_k] ?? (null : go.Slice<go.GoString>)).__append__(...(_v : Array<go.GoString>)) : go.Slice<go.GoString>);
            (@:checkr _r ?? throw "null pointer dereference").postForm[_k] = (((@:checkr _r ?? throw "null pointer dereference").postForm[_k] ?? (null : go.Slice<go.GoString>)).__append__(...(_v : Array<go.GoString>)) : go.Slice<go.GoString>);
        };
        (@:checkr _r ?? throw "null pointer dereference").multipartForm = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1359"
        return _parseFormErr;
    }
    @:keep
    @:tdfield
    static public function parseForm( _r:go.Ref<go._internal.net.http.Http_request.Request>):go.Error {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1283"
        if ((@:checkr _r ?? throw "null pointer dereference").postForm == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1284"
            if ((((@:checkr _r ?? throw "null pointer dereference").method == (("POST" : go.GoString)) || (@:checkr _r ?? throw "null pointer dereference").method == (("PUT" : go.GoString)) : Bool) || ((@:checkr _r ?? throw "null pointer dereference").method == ("PATCH" : go.GoString)) : Bool)) {
                {
                    var __tmp__ = go._internal.net.http.Http__parsepostform._parsePostForm(_r);
                    (@:checkr _r ?? throw "null pointer dereference").postForm = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1287"
            if ((@:checkr _r ?? throw "null pointer dereference").postForm == null) {
                (@:checkr _r ?? throw "null pointer dereference").postForm = (({
                    final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
                    x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
                    {};
                    x;
                } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.url.Url_values.Values);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1291"
        if ((@:checkr _r ?? throw "null pointer dereference").form == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1292"
            if ((((@:checkr _r ?? throw "null pointer dereference").postForm.length) > (0 : go.GoInt) : Bool)) {
                (@:checkr _r ?? throw "null pointer dereference").form = (({
                    final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
                    x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
                    {};
                    x;
                } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.url.Url_values.Values);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1294"
                go._internal.net.http.Http__copyvalues._copyValues((@:checkr _r ?? throw "null pointer dereference").form, (@:checkr _r ?? throw "null pointer dereference").postForm);
            };
            var _newValues:go._internal.net.url.Url_values.Values = (null : go._internal.net.url.Url_values.Values);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1297"
            if (({
                final value = (@:checkr _r ?? throw "null pointer dereference").uRL;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                var _e:go.Error = (null : go.Error);
                {
                    var __tmp__ = go._internal.net.url.Url_parsequery.parseQuery((@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").rawQuery?.__copy__());
                    _newValues = @:tmpset0 __tmp__._0;
                    _e = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1300"
                if (_err == null) {
                    _err = _e;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1304"
            if (_newValues == null) {
                _newValues = (({
                    final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
                    x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
                    {};
                    x;
                } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.url.Url_values.Values);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1307"
            if ((@:checkr _r ?? throw "null pointer dereference").form == null) {
                (@:checkr _r ?? throw "null pointer dereference").form = _newValues;
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1310"
                go._internal.net.http.Http__copyvalues._copyValues((@:checkr _r ?? throw "null pointer dereference").form, _newValues);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1313"
        return _err;
    }
    @:keep
    @:tdfield
    static public function setBasicAuth( _r:go.Ref<go._internal.net.http.Http_request.Request>, _username:go.GoString, _password:go.GoString):Void {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L988"
        (@:checkr _r ?? throw "null pointer dereference").header.set(("Authorization" : go.GoString), (("Basic " : go.GoString) + go._internal.net.http.Http__basicauth._basicAuth(_username?.__copy__(), _password?.__copy__())?.__copy__() : go.GoString)?.__copy__());
    }
    @:keep
    @:tdfield
    static public function basicAuth( _r:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; } {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        var _username = ("" : go.GoString), _password = ("" : go.GoString), _ok = false;
        var _auth = ((@:checkr _r ?? throw "null pointer dereference").header.get(("Authorization" : go.GoString))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L950"
        if (_auth == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L951"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; } = { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
                _username = __tmp__._0;
                _password = __tmp__._1;
                _ok = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L953"
        return go._internal.net.http.Http__parsebasicauth._parseBasicAuth(_auth?.__copy__());
    }
    @:keep
    @:tdfield
    static public function _write( _r:go.Ref<go._internal.net.http.Http_request.Request>, _w:go._internal.io.Io_writer.Writer, _usingProxy:Bool, _extraHeaders:go._internal.net.http.Http_header.Header, _waitForContinue:() -> Bool):go.Error {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _err = (null : go.Error);
        try {
            var _trace = go._internal.net.http.httptrace.Httptrace_contextclienttrace.contextClientTrace(_r.context());
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L562"
            if ((({
                final value = _trace;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && ((@:checkr _trace ?? throw "null pointer dereference").wroteRequest != null) : Bool)) {
                {
                    __deferstack__.unshift({ ran : false, f : () -> ({
                        var a = function():Void {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L564"
                            (@:checkr _trace ?? throw "null pointer dereference").wroteRequest(({ err : _err } : go._internal.net.http.httptrace.Httptrace_wroterequestinfo.WroteRequestInfo));
                        };
                        a();
                    }) });
                };
            };
            var _closed = (false : Bool);
            {
                __deferstack__.unshift({ ran : false, f : () -> ({
                    var a = function():Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L571"
                        if (_closed) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L572"
                            return;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L574"
                        {
                            var _closeErr = (_r._closeBody() : go.Error);
                            if (((_closeErr != null) && (_err == null) : Bool)) {
                                _err = _closeErr;
                            };
                        };
                    };
                    a();
                }) });
            };
            var _host = ((@:checkr _r ?? throw "null pointer dereference").host?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L584"
            if (_host == ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L585"
                if (({
                    final value = (@:checkr _r ?? throw "null pointer dereference").uRL;
                    (value == null || (value : Dynamic).__nil__);
                })) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L586"
                    {
                        final __ret__:go.Error = _err = go._internal.net.http.Http__errmissinghost._errMissingHost;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                _host = (@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").host?.__copy__();
            };
            {
                var __tmp__ = _internal.golangdotorg.x.net.http.httpguts.Httpguts_punycodehostport.punycodeHostPort(_host?.__copy__());
                _host = @:tmpset0 __tmp__._0?.__copy__();
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L591"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L592"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L599"
            if (!_internal.golangdotorg.x.net.http.httpguts.Httpguts_validhostheader.validHostHeader(_host?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L612"
                if (!_usingProxy) {
                    _host = (go.Go.str() : go.GoString)?.__copy__();
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L615"
                    {
                        final __ret__:go.Error = _err = go._internal.errors.Errors_new_.new_(("http: invalid Host header" : go.GoString));
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
            };
            _host = go._internal.net.http.Http__removezone._removeZone(_host?.__copy__())?.__copy__();
            var _ruri = ((@:checkr _r ?? throw "null pointer dereference").uRL.requestURI()?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L625"
            if (((_usingProxy && (@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").scheme != ((go.Go.str() : go.GoString)) : Bool) && ((@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").opaque == (go.Go.str() : go.GoString)) : Bool)) {
                _ruri = ((((@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").scheme + ("://" : go.GoString)?.__copy__() : go.GoString) + _host?.__copy__() : go.GoString) + _ruri?.__copy__() : go.GoString)?.__copy__();
            } else if ((((@:checkr _r ?? throw "null pointer dereference").method == ("CONNECT" : go.GoString)) && ((@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").path == (go.Go.str() : go.GoString)) : Bool)) {
                _ruri = _host?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L630"
                if ((@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").opaque != ((go.Go.str() : go.GoString))) {
                    _ruri = (@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").opaque?.__copy__();
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L634"
            if (go._internal.net.http.Http__stringcontainsctlbyte._stringContainsCTLByte(_ruri?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L635"
                {
                    final __ret__:go.Error = _err = go._internal.errors.Errors_new_.new_(("net/http: can\'t write control character in Request.URL" : go.GoString));
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            var _bw:go.Ref<go._internal.bufio.Bufio_writer.Writer> = (null : go.Ref<go._internal.bufio.Bufio_writer.Writer>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L646"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = _w;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), _internal.gotype.Gotype___type__godot_internaldotiodotio_bytewriterdotbytewriter.__type__godot_internaldotiodotIo_bytewriterdotByteWriter) : go._internal.io.Io_bytewriter.ByteWriter), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go._internal.io.Io_bytewriter.ByteWriter), _1 : false };
                }, __12 = __tmp__._0, _ok = __tmp__._1;
                if (!_ok) {
                    _bw = go._internal.bufio.Bufio_newwriter.newWriter(_w);
                    _w = go.Go.asInterface(_bw, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter }));
                };
            };
            {
                var __tmp__ = go._internal.fmt.Fmt_fprintf.fprintf(_w, ("%s %s HTTP/1.1\r\n" : go.GoString), new go.AnyInterface(go._internal.net.http.Http__valueordefault._valueOrDefault((@:checkr _r ?? throw "null pointer dereference").method?.__copy__(), ("GET" : go.GoString)), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_ruri, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L652"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L653"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return _err;
                };
            };
            {
                var __tmp__ = go._internal.fmt.Fmt_fprintf.fprintf(_w, ("Host: %s\r\n" : go.GoString), new go.AnyInterface(_host, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L658"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L659"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L661"
            if ((({
                final value = _trace;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && ((@:checkr _trace ?? throw "null pointer dereference").wroteHeaderField != null) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L662"
                (@:checkr _trace ?? throw "null pointer dereference").wroteHeaderField(("Host" : go.GoString), (new go.Slice<go.GoString>(1, 1, ...[_host?.__copy__()]).__setString__() : go.Slice<go.GoString>));
            };
            var _userAgent = (("Go-http-client/1.1" : go.GoString) : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L668"
            if ((@:checkr _r ?? throw "null pointer dereference").header._has(("User-Agent" : go.GoString))) {
                _userAgent = (@:checkr _r ?? throw "null pointer dereference").header.get(("User-Agent" : go.GoString))?.__copy__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L671"
            if (_userAgent != ((go.Go.str() : go.GoString))) {
                {
                    var __tmp__ = go._internal.fmt.Fmt_fprintf.fprintf(_w, ("User-Agent: %s\r\n" : go.GoString), new go.AnyInterface(_userAgent, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L673"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L674"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return _err;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L676"
                if ((({
                    final value = _trace;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                }) && ((@:checkr _trace ?? throw "null pointer dereference").wroteHeaderField != null) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L677"
                    (@:checkr _trace ?? throw "null pointer dereference").wroteHeaderField(("User-Agent" : go.GoString), (new go.Slice<go.GoString>(1, 1, ...[_userAgent?.__copy__()]).__setString__() : go.Slice<go.GoString>));
                };
            };
            var __tmp__ = go._internal.net.http.Http__newtransferwriter._newTransferWriter(new go.AnyInterface(go.Go.asInterface(_r, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest })))), _tw:go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L683"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L684"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return _err;
                };
            };
            _err = _tw._writeHeader(_w, _trace);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L687"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L688"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return _err;
                };
            };
            _err = (@:checkr _r ?? throw "null pointer dereference").header._writeSubset(_w, go._internal.net.http.Http__reqwriteexcludeheader._reqWriteExcludeHeader, _trace);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L692"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L693"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L696"
            if (_extraHeaders != null) {
                _err = _extraHeaders._write(_w, _trace);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L698"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L699"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return _err;
                    };
                };
            };
            {
                var __tmp__ = go._internal.io.Io_writestring.writeString(_w, ("\r\n" : go.GoString));
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L704"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L705"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L708"
            if ((({
                final value = _trace;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && ((@:checkr _trace ?? throw "null pointer dereference").wroteHeaders != null) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L709"
                (@:checkr _trace ?? throw "null pointer dereference").wroteHeaders();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L713"
            if (_waitForContinue != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L714"
                {
                    var __tmp__ = @:castTranslate try {
                        { _0 : (go.Go.typeAssert(({
                            final __t__ = _w;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter })) : go.Ref<go._internal.bufio.Bufio_writer.Writer>), _1 : true };
                    } catch(__exception__) {
                        { _0 : (null : go.Ref<go._internal.bufio.Bufio_writer.Writer>), _1 : false };
                    }, _bw = __tmp__._0, _ok = __tmp__._1;
                    if (_ok) {
                        _err = _bw.flush();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L716"
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L717"
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                                return _err;
                            };
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L720"
                if ((({
                    final value = _trace;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                }) && ((@:checkr _trace ?? throw "null pointer dereference").wait100Continue != null) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L721"
                    (@:checkr _trace ?? throw "null pointer dereference").wait100Continue();
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L723"
                if (!_waitForContinue()) {
                    _closed = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L725"
                    _r._closeBody();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L726"
                    {
                        final __ret__:go.Error = _err = (null : go.Error);
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L730"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = _w;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter })) : go.Ref<go._internal.bufio.Bufio_writer.Writer>), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go.Ref<go._internal.bufio.Bufio_writer.Writer>), _1 : false };
                }, _bw = __tmp__._0, _ok = __tmp__._1;
                if ((_ok && (@:checkr _tw ?? throw "null pointer dereference").flushHeaders : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L731"
                    {
                        var _err = (_bw.flush() : go.Error);
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L732"
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                                return _err;
                            };
                        };
                    };
                };
            };
            _closed = true;
            _err = _tw._writeBody(_w);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L739"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L740"
                if (({
                    final __t__ = (@:checkr _tw ?? throw "null pointer dereference")._bodyReadError;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }) == (({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }))) {
                    _err = go.Go.asInterface((new go._internal.net.http.Http_t_requestbodyreaderror.T_requestBodyReadError(_err) : go._internal.net.http.Http_t_requestbodyreaderror.T_requestBodyReadError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_requestbodyreaderrordott_requestbodyreaderror.__type__godot_internaldotnetdothttpdotHttp_t_requestbodyreaderrordotT_requestBodyReadError);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L743"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L746"
            if (({
                final value = _bw;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L747"
                {
                    final __ret__:go.Error = _err = _bw.flush();
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L749"
            {
                final __ret__:go.Error = _err = (null : go.Error);
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return _err;
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return _err;
            };
        };
    }
    @:keep
    @:tdfield
    static public function writeProxy( _r:go.Ref<go._internal.net.http.Http_request.Request>, _w:go._internal.io.Io_writer.Writer):go.Error {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L550"
        return _r._write(_w, true, null, null);
    }
    @:keep
    @:tdfield
    static public function write( _r:go.Ref<go._internal.net.http.Http_request.Request>, _w:go._internal.io.Io_writer.Writer):go.Error {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L540"
        return _r._write(_w, false, null, null);
    }
    @:keep
    @:tdfield
    static public function _isH2Upgrade( _r:go.Ref<go._internal.net.http.Http_request.Request>):Bool {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L508"
        return ((((@:checkr _r ?? throw "null pointer dereference").method == (("PRI" : go.GoString)) && ((@:checkr _r ?? throw "null pointer dereference").header.length) == ((0 : go.GoInt)) : Bool) && (@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").path == (("*" : go.GoString)) : Bool) && ((@:checkr _r ?? throw "null pointer dereference").proto == ("HTTP/2.0" : go.GoString)) : Bool);
    }
    @:keep
    @:tdfield
    static public function _multipartReader( _r:go.Ref<go._internal.net.http.Http_request.Request>, _allowMixed:Bool):{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        var _v = ((@:checkr _r ?? throw "null pointer dereference").header.get(("Content-Type" : go.GoString))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L488"
        if (_v == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L489"
            return { _0 : null, _1 : go.Go.asInterface(go._internal.net.http.Http_errnotmultipart.errNotMultipart, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_protocolerrordotprotocolerror.__type__godot_internaldotnetdothttpdotHttp_protocolerrordotProtocolError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L491"
        if ((@:checkr _r ?? throw "null pointer dereference").body == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L492"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("missing form body" : go.GoString)) };
        };
        var __tmp__ = go._internal.mime.Mime_parsemediatype.parseMediaType(_v?.__copy__()), _d:go.GoString = __tmp__._0, _params:go.GoMap<go.GoString, go.GoString> = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L495"
        if (((_err != null) || !(((_d == ("multipart/form-data" : go.GoString)) || (_allowMixed && _d == (("multipart/mixed" : go.GoString)) : Bool) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L496"
            return { _0 : null, _1 : go.Go.asInterface(go._internal.net.http.Http_errnotmultipart.errNotMultipart, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_protocolerrordotprotocolerror.__type__godot_internaldotnetdothttpdotHttp_protocolerrordotProtocolError })) };
        };
        var __tmp__ = (_params != null && _params.__exists__(("boundary" : go.GoString)) ? { _0 : _params[("boundary" : go.GoString)], _1 : true } : { _0 : ("" : go.GoString), _1 : false }), _boundary:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L499"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L500"
            return { _0 : null, _1 : go.Go.asInterface(go._internal.net.http.Http_errmissingboundary.errMissingBoundary, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_protocolerrordotprotocolerror.__type__godot_internaldotnetdothttpdotHttp_protocolerrordotProtocolError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L502"
        return { _0 : go._internal.mime.multipart.Multipart_newreader.newReader((@:checkr _r ?? throw "null pointer dereference").body, _boundary?.__copy__()), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function multipartReader( _r:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L476"
        if ((@:checkr _r ?? throw "null pointer dereference").multipartForm == (go._internal.net.http.Http__multipartbyreader._multipartByReader)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L477"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("http: MultipartReader called twice" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L479"
        if (({
            final value = (@:checkr _r ?? throw "null pointer dereference").multipartForm;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L480"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("http: multipart handled by ParseMultipartForm" : go.GoString)) };
        };
        (@:checkr _r ?? throw "null pointer dereference").multipartForm = go._internal.net.http.Http__multipartbyreader._multipartByReader;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L483"
        return _r._multipartReader(true);
    }
    @:keep
    @:tdfield
    static public function referer( _r:go.Ref<go._internal.net.http.Http_request.Request>):go.GoString {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L460"
        return (@:checkr _r ?? throw "null pointer dereference").header.get(("Referer" : go.GoString))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function addCookie( _r:go.Ref<go._internal.net.http.Http_request.Request>, _c:go.Ref<go._internal.net.http.Http_cookie.Cookie>):Void {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        var _s = (go._internal.fmt.Fmt_sprintf.sprintf(("%s=%s" : go.GoString), new go.AnyInterface(go._internal.net.http.Http__sanitizecookiename._sanitizeCookieName((@:checkr _c ?? throw "null pointer dereference").name?.__copy__()), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(go._internal.net.http.Http__sanitizecookievalue._sanitizeCookieValue((@:checkr _c ?? throw "null pointer dereference").value?.__copy__()), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L444"
        {
            var _c = ((@:checkr _r ?? throw "null pointer dereference").header.get(("Cookie" : go.GoString))?.__copy__() : go.GoString);
            if (_c != ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L445"
                (@:checkr _r ?? throw "null pointer dereference").header.set(("Cookie" : go.GoString), ((_c + ("; " : go.GoString)?.__copy__() : go.GoString) + _s?.__copy__() : go.GoString)?.__copy__());
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L447"
                (@:checkr _r ?? throw "null pointer dereference").header.set(("Cookie" : go.GoString), _s?.__copy__());
            };
        };
    }
    @:keep
    @:tdfield
    static public function cookie( _r:go.Ref<go._internal.net.http.Http_request.Request>, _name:go.GoString):{ var _0 : go.Ref<go._internal.net.http.Http_cookie.Cookie>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L427"
        if (_name == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L428"
            return { _0 : null, _1 : go._internal.net.http.Http_errnocookie.errNoCookie };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L430"
        if (go._internal.net.http.Http__readcookies._readCookies((@:checkr _r ?? throw "null pointer dereference").header, _name?.__copy__()) != null) for (__12 => _c in go._internal.net.http.Http__readcookies._readCookies((@:checkr _r ?? throw "null pointer dereference").header, _name?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L431"
            return { _0 : _c, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L433"
        return { _0 : null, _1 : go._internal.net.http.Http_errnocookie.errNoCookie };
    }
    @:keep
    @:tdfield
    static public function cookies( _r:go.Ref<go._internal.net.http.Http_request.Request>):go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>> {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L416"
        return go._internal.net.http.Http__readcookies._readCookies((@:checkr _r ?? throw "null pointer dereference").header, (go.Go.str() : go.GoString)?.__copy__());
    }
    @:keep
    @:tdfield
    static public function userAgent( _r:go.Ref<go._internal.net.http.Http_request.Request>):go.GoString {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L411"
        return (@:checkr _r ?? throw "null pointer dereference").header.get(("User-Agent" : go.GoString))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function protoAtLeast( _r:go.Ref<go._internal.net.http.Http_request.Request>, _major:go.GoInt, _minor:go.GoInt):Bool {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L405"
        return (((@:checkr _r ?? throw "null pointer dereference").protoMajor > _major : Bool) || ((@:checkr _r ?? throw "null pointer dereference").protoMajor == (_major) && ((@:checkr _r ?? throw "null pointer dereference").protoMinor >= _minor : Bool) : Bool) : Bool);
    }
    @:keep
    @:tdfield
    static public function clone( _r:go.Ref<go._internal.net.http.Http_request.Request>, _ctx:go._internal.context.Context_context.Context):go.Ref<go._internal.net.http.Http_request.Request> {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L378"
        if (_ctx == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L379"
            throw new go.AnyInterface(("nil context" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _r2 = (go.Go.setRef(({} : go._internal.net.http.Http_request.Request), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest })) : go.Ref<go._internal.net.http.Http_request.Request>);
        {
            var __tmp__ = (_r : go._internal.net.http.Http_request.Request)?.__copy__();
            var x = (_r2 : go._internal.net.http.Http_request.Request);
            x.method = __tmp__?.method;
            x.uRL = __tmp__?.uRL;
            x.proto = __tmp__?.proto;
            x.protoMajor = __tmp__?.protoMajor;
            x.protoMinor = __tmp__?.protoMinor;
            x.header = __tmp__?.header;
            x.body = __tmp__?.body;
            x.getBody = __tmp__?.getBody;
            x.contentLength = __tmp__?.contentLength;
            x.transferEncoding = __tmp__?.transferEncoding;
            x.close = __tmp__?.close;
            x.host = __tmp__?.host;
            x.form = __tmp__?.form;
            x.postForm = __tmp__?.postForm;
            x.multipartForm = __tmp__?.multipartForm;
            x.trailer = __tmp__?.trailer;
            x.remoteAddr = __tmp__?.remoteAddr;
            x.requestURI = __tmp__?.requestURI;
            x.tLS = __tmp__?.tLS;
            x.cancel = __tmp__?.cancel;
            x.response = __tmp__?.response;
            x._ctx = __tmp__?._ctx;
        };
        (@:checkr _r2 ?? throw "null pointer dereference")._ctx = _ctx;
        (@:checkr _r2 ?? throw "null pointer dereference").uRL = go._internal.net.http.Http__cloneurl._cloneURL((@:checkr _r ?? throw "null pointer dereference").uRL);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L385"
        if ((@:checkr _r ?? throw "null pointer dereference").header != null) {
            (@:checkr _r2 ?? throw "null pointer dereference").header = (@:checkr _r ?? throw "null pointer dereference").header.clone();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L388"
        if ((@:checkr _r ?? throw "null pointer dereference").trailer != null) {
            (@:checkr _r2 ?? throw "null pointer dereference").trailer = (@:checkr _r ?? throw "null pointer dereference").trailer.clone();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L391"
        {
            var _s = (@:checkr _r ?? throw "null pointer dereference").transferEncoding;
            if (_s != null) {
                var _s2 = (new go.Slice<go.GoString>((_s.length : go.GoInt).toBasic(), 0).__setString__() : go.Slice<go.GoString>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L393"
                _s2.__copyTo__(_s);
                (@:checkr _r2 ?? throw "null pointer dereference").transferEncoding = _s2;
            };
        };
        (@:checkr _r2 ?? throw "null pointer dereference").form = go._internal.net.http.Http__cloneurlvalues._cloneURLValues((@:checkr _r ?? throw "null pointer dereference").form);
        (@:checkr _r2 ?? throw "null pointer dereference").postForm = go._internal.net.http.Http__cloneurlvalues._cloneURLValues((@:checkr _r ?? throw "null pointer dereference").postForm);
        (@:checkr _r2 ?? throw "null pointer dereference").multipartForm = go._internal.net.http.Http__clonemultipartform._cloneMultipartForm((@:checkr _r ?? throw "null pointer dereference").multipartForm);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L399"
        return _r2;
    }
    @:keep
    @:tdfield
    static public function withContext( _r:go.Ref<go._internal.net.http.Http_request.Request>, _ctx:go._internal.context.Context_context.Context):go.Ref<go._internal.net.http.Http_request.Request> {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L362"
        if (_ctx == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L363"
            throw new go.AnyInterface(("nil context" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _r2 = (go.Go.setRef(({} : go._internal.net.http.Http_request.Request), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest })) : go.Ref<go._internal.net.http.Http_request.Request>);
        {
            var __tmp__ = (_r : go._internal.net.http.Http_request.Request)?.__copy__();
            var x = (_r2 : go._internal.net.http.Http_request.Request);
            x.method = __tmp__?.method;
            x.uRL = __tmp__?.uRL;
            x.proto = __tmp__?.proto;
            x.protoMajor = __tmp__?.protoMajor;
            x.protoMinor = __tmp__?.protoMinor;
            x.header = __tmp__?.header;
            x.body = __tmp__?.body;
            x.getBody = __tmp__?.getBody;
            x.contentLength = __tmp__?.contentLength;
            x.transferEncoding = __tmp__?.transferEncoding;
            x.close = __tmp__?.close;
            x.host = __tmp__?.host;
            x.form = __tmp__?.form;
            x.postForm = __tmp__?.postForm;
            x.multipartForm = __tmp__?.multipartForm;
            x.trailer = __tmp__?.trailer;
            x.remoteAddr = __tmp__?.remoteAddr;
            x.requestURI = __tmp__?.requestURI;
            x.tLS = __tmp__?.tLS;
            x.cancel = __tmp__?.cancel;
            x.response = __tmp__?.response;
            x._ctx = __tmp__?._ctx;
        };
        (@:checkr _r2 ?? throw "null pointer dereference")._ctx = _ctx;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L368"
        return _r2;
    }
    @:keep
    @:tdfield
    static public function context( _r:go.Ref<go._internal.net.http.Http_request.Request>):go._internal.context.Context_context.Context {
        @:recv var _r:go.Ref<go._internal.net.http.Http_request.Request> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L346"
        if ((@:checkr _r ?? throw "null pointer dereference")._ctx != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L347"
            return (@:checkr _r ?? throw "null pointer dereference")._ctx;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L349"
        return go._internal.context.Context_background.background();
    }
}
