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
@:keep @:allow(go._internal.net.http.Http.Header_asInterface) class Header_static_extension {
    @:keep
    @:tdfield
    static public function _writeSubset( _h:go._internal.net.http.Http_header.Header, _w:go._internal.io.Io_writer.Writer, _exclude:go.GoMap<go.GoString, Bool>, _trace:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>):go.Error {
        @:recv var _h:go._internal.net.http.Http_header.Header = _h;
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = _w;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), _internal.gotype.Gotype___type__godot_internaldotiodotio_stringwriterdotstringwriter.__type__godot_internaldotiodotIo_stringwriterdotStringWriter) : go._internal.io.Io_stringwriter.StringWriter), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.io.Io_stringwriter.StringWriter), _1 : false };
        }, _ws = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L198"
        if (!_ok) {
            _ws = go.Go.asInterface((new go._internal.net.http.Http_t_stringwriter.T_stringWriter(_w) : go._internal.net.http.Http_t_stringwriter.T_stringWriter), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_stringwriterdott_stringwriter.__type__godot_internaldotnetdothttpdotHttp_t_stringwriterdotT_stringWriter);
        };
        var __tmp__ = _h._sortedKeyValues(_exclude), _kvs:go.Slice<go._internal.net.http.Http_t_keyvalues.T_keyValues> = __tmp__._0, _sorter:go.Ref<go._internal.net.http.Http_t_headersorter.T_headerSorter> = __tmp__._1;
        var _formattedVals:go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L203"
        if (_kvs != null) for (__12 => _kv in _kvs) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L204"
            if (!_internal.golangdotorg.x.net.http.httpguts.Httpguts_validheaderfieldname.validHeaderFieldName(_kv._key?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L209"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L211"
            if (_kv._values != null) for (__13 => _v in _kv._values) {
                _v = go._internal.net.http.Http__headernewlinetospace._headerNewlineToSpace.replace(_v?.__copy__())?.__copy__();
                _v = go._internal.net.textproto.Textproto_trimstring.trimString(_v?.__copy__())?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L214"
                if ((new go.Slice<go.GoString>(4, 4, ...[_kv._key?.__copy__(), (": " : go.GoString), _v?.__copy__(), ("\r\n" : go.GoString)]).__setString__() : go.Slice<go.GoString>) != null) for (__14 => _s in (new go.Slice<go.GoString>(4, 4, ...[_kv._key?.__copy__(), (": " : go.GoString), _v?.__copy__(), ("\r\n" : go.GoString)]).__setString__() : go.Slice<go.GoString>)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L215"
                    {
                        var __tmp__ = _ws.writeString(_s?.__copy__()), __15:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L216"
                            go._internal.net.http.Http__headersorterpool._headerSorterPool.put(new go.AnyInterface(go.Go.asInterface(_sorter, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_headersorterdott_headersorter.__type__godot_internaldotnetdothttpdotHttp_t_headersorterdotT_headerSorter), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_headersorterdott_headersorter.__type__godot_internaldotnetdothttpdotHttp_t_headersorterdotT_headerSorter }))));
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L217"
                            return _err;
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L220"
                if ((({
                    final value = _trace;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                }) && ((@:checkr _trace ?? throw "null pointer dereference").wroteHeaderField != null) : Bool)) {
                    _formattedVals = (_formattedVals.__append__(_v?.__copy__()) : go.Slice<go.GoString>);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L224"
            if ((({
                final value = _trace;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && ((@:checkr _trace ?? throw "null pointer dereference").wroteHeaderField != null) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L225"
                (@:checkr _trace ?? throw "null pointer dereference").wroteHeaderField(_kv._key?.__copy__(), _formattedVals);
                _formattedVals = (null : go.Slice<go.GoString>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L229"
        go._internal.net.http.Http__headersorterpool._headerSorterPool.put(new go.AnyInterface(go.Go.asInterface(_sorter, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_headersorterdott_headersorter.__type__godot_internaldotnetdothttpdotHttp_t_headersorterdotT_headerSorter), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_headersorterdott_headersorter.__type__godot_internaldotnetdothttpdotHttp_t_headersorterdotT_headerSorter }))));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L230"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function writeSubset( _h:go._internal.net.http.Http_header.Header, _w:go._internal.io.Io_writer.Writer, _exclude:go.GoMap<go.GoString, Bool>):go.Error {
        @:recv var _h:go._internal.net.http.Http_header.Header = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L193"
        return _h._writeSubset(_w, _exclude, null);
    }
    @:keep
    @:tdfield
    static public function _sortedKeyValues( _h:go._internal.net.http.Http_header.Header, _exclude:go.GoMap<go.GoString, Bool>):{ var _0 : go.Slice<go._internal.net.http.Http_t_keyvalues.T_keyValues>; var _1 : go.Ref<go._internal.net.http.Http_t_headersorter.T_headerSorter>; } {
        @:recv var _h:go._internal.net.http.Http_header.Header = _h;
        var _kvs = (null : go.Slice<go._internal.net.http.Http_t_keyvalues.T_keyValues>), _hs = (null : go.Ref<go._internal.net.http.Http_t_headersorter.T_headerSorter>);
        _hs = (go.Go.typeAssert(go._internal.net.http.Http__headersorterpool._headerSorterPool.get(), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_headersorterdott_headersorter.__type__godot_internaldotnetdothttpdotHttp_t_headersorterdotT_headerSorter })) : go.Ref<go._internal.net.http.Http_t_headersorter.T_headerSorter>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L175"
        if (((@:checkr _hs ?? throw "null pointer dereference")._kvs.capacity < (_h.length) : Bool)) {
            (@:checkr _hs ?? throw "null pointer dereference")._kvs = (new go.Slice<go._internal.net.http.Http_t_keyvalues.T_keyValues>((0 : go.GoInt).toBasic(), (_h.length), ...[for (i in 0 ... ((0 : go.GoInt).toBasic() > (_h.length) ? (0 : go.GoInt).toBasic() : (_h.length) : go.GoInt).toBasic()) ({} : go._internal.net.http.Http_t_keyvalues.T_keyValues)]) : go.Slice<go._internal.net.http.Http_t_keyvalues.T_keyValues>);
        };
        _kvs = ((@:checkr _hs ?? throw "null pointer dereference")._kvs.__slice__(0, (0 : go.GoInt)) : go.Slice<go._internal.net.http.Http_t_keyvalues.T_keyValues>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L179"
        if (_h != null) for (_k => _vv in _h) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L180"
            if (!(_exclude[_k] ?? false)) {
                _kvs = (_kvs.__append__((new go._internal.net.http.Http_t_keyvalues.T_keyValues(_k?.__copy__(), _vv) : go._internal.net.http.Http_t_keyvalues.T_keyValues)) : go.Slice<go._internal.net.http.Http_t_keyvalues.T_keyValues>);
            };
        };
        (@:checkr _hs ?? throw "null pointer dereference")._kvs = _kvs;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L185"
        go._internal.sort.Sort_sort.sort(go.Go.asInterface(_hs, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_headersorterdott_headersorter.__type__godot_internaldotnetdothttpdotHttp_t_headersorterdotT_headerSorter })));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L186"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go._internal.net.http.Http_t_keyvalues.T_keyValues>; var _1 : go.Ref<go._internal.net.http.Http_t_headersorter.T_headerSorter>; } = { _0 : _kvs, _1 : _hs };
            _kvs = __tmp__._0;
            _hs = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function clone( _h:go._internal.net.http.Http_header.Header):go._internal.net.http.Http_header.Header {
        @:recv var _h:go._internal.net.http.Http_header.Header = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L95"
        if (_h == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L96"
            return null;
        };
        var _nv = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L101"
        if (_h != null) for (__12 => _vv in _h) {
            _nv = (_nv + ((_vv.length)) : go.GoInt);
        };
        var _sv = (new go.Slice<go.GoString>((_nv : go.GoInt).toBasic(), 0).__setString__() : go.Slice<go.GoString>);
        var _h2 = ((({
            final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
            x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
            {};
            x;
        } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.http.Http_header.Header) : go._internal.net.http.Http_header.Header);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L106"
        if (_h != null) for (_k => _vv in _h) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L107"
            if (_vv == null) {
                _h2[_k] = (null : go.Slice<go.GoString>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L111"
                continue;
            };
            var _n = (_sv.__copyTo__(_vv) : go.GoInt);
            _h2[_k] = (_sv.__slice__(0, _n, _n) : go.Slice<go.GoString>);
            _sv = (_sv.__slice__(_n) : go.Slice<go.GoString>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L117"
        return _h2;
    }
    @:keep
    @:tdfield
    static public function _write( _h:go._internal.net.http.Http_header.Header, _w:go._internal.io.Io_writer.Writer, _trace:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>):go.Error {
        @:recv var _h:go._internal.net.http.Http_header.Header = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L90"
        return _h._writeSubset(_w, (null : go.GoMap<go.GoString, Bool>), _trace);
    }
    @:keep
    @:tdfield
    static public function write( _h:go._internal.net.http.Http_header.Header, _w:go._internal.io.Io_writer.Writer):go.Error {
        @:recv var _h:go._internal.net.http.Http_header.Header = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L86"
        return _h._write(_w, null);
    }
    @:keep
    @:tdfield
    static public function del( _h:go._internal.net.http.Http_header.Header, _key:go.GoString):Void {
        @:recv var _h:go._internal.net.http.Http_header.Header = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L81"
        (_h : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader).del(_key?.__copy__());
    }
    @:keep
    @:tdfield
    static public function _has( _h:go._internal.net.http.Http_header.Header, _key:go.GoString):Bool {
        @:recv var _h:go._internal.net.http.Http_header.Header = _h;
        var __tmp__ = (_h != null && _h.__exists__(_key?.__copy__()) ? { _0 : _h[_key?.__copy__()], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), __12:go.Slice<go.GoString> = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L74"
        return _ok;
    }
    @:keep
    @:tdfield
    static public function _get( _h:go._internal.net.http.Http_header.Header, _key:go.GoString):go.GoString {
        @:recv var _h:go._internal.net.http.Http_header.Header = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L64"
        {
            var _v = (_h[_key] ?? (null : go.Slice<go.GoString>));
            if (((_v.length) > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L65"
                return _v[(0 : go.GoInt)]?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L67"
        return (go.Go.str() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function values( _h:go._internal.net.http.Http_header.Header, _key:go.GoString):go.Slice<go.GoString> {
        @:recv var _h:go._internal.net.http.Http_header.Header = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L59"
        return (_h : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader).values(_key?.__copy__());
    }
    @:keep
    @:tdfield
    static public function get( _h:go._internal.net.http.Http_header.Header, _key:go.GoString):go.GoString {
        @:recv var _h:go._internal.net.http.Http_header.Header = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L50"
        return (_h : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader).get(_key?.__copy__())?.__copy__();
    }
    @:keep
    @:tdfield
    static public function set( _h:go._internal.net.http.Http_header.Header, _key:go.GoString, _value:go.GoString):Void {
        @:recv var _h:go._internal.net.http.Http_header.Header = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L40"
        (_h : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader).set(_key?.__copy__(), _value?.__copy__());
    }
    @:keep
    @:tdfield
    static public function add( _h:go._internal.net.http.Http_header.Header, _key:go.GoString, _value:go.GoString):Void {
        @:recv var _h:go._internal.net.http.Http_header.Header = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L31"
        (_h : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader).add(_key?.__copy__(), _value?.__copy__());
    }
}
