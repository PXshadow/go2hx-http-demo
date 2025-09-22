package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.net.url.Url.URL_asInterface) class URL_static_extension {
    @:keep
    @:tdfield
    static public function joinPath( _u:go.Ref<go._internal.net.url.Url_url.URL>, _elem:haxe.Rest<go.GoString>):go.Ref<go._internal.net.url.Url_url.URL> {
        var _elem = new go.Slice<go.GoString>(_elem.length, 0, ..._elem);
        @:recv var _u:go.Ref<go._internal.net.url.Url_url.URL> = _u;
        _elem = ((new go.Slice<go.GoString>(1, 1, ...[_u.escapedPath()?.__copy__()]).__setString__() : go.Slice<go.GoString>).__append__(...(_elem : Array<go.GoString>)) : go.Slice<go.GoString>);
        var _p:go.GoString = ("" : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1196"
        if (!go._internal.strings.Strings_hasprefix.hasPrefix(_elem[(0 : go.GoInt)]?.__copy__(), ("/" : go.GoString))) {
            _elem[(0 : go.GoInt)] = (("/" : go.GoString) + _elem[(0 : go.GoInt)]?.__copy__() : go.GoString)?.__copy__();
            _p = (go._internal.path.Path_join.join(...(_elem : Array<go.GoString>)).__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        } else {
            _p = go._internal.path.Path_join.join(...(_elem : Array<go.GoString>))?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1206"
        if ((go._internal.strings.Strings_hassuffix.hasSuffix(_elem[((_elem.length) - (1 : go.GoInt) : go.GoInt)]?.__copy__(), ("/" : go.GoString)) && !go._internal.strings.Strings_hassuffix.hasSuffix(_p?.__copy__(), ("/" : go.GoString)) : Bool)) {
            _p = (_p + (("/" : go.GoString))?.__copy__() : go.GoString);
        };
        var _url = ((_u : go._internal.net.url.Url_url.URL)?.__copy__() : go._internal.net.url.Url_url.URL);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1210"
        _url._setPath(_p?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1211"
        return (go.Go.setRef(_url, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL })) : go.Ref<go._internal.net.url.Url_url.URL>);
    }
    @:keep
    @:tdfield
    static public function unmarshalBinary( _u:go.Ref<go._internal.net.url.Url_url.URL>, _text:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _u:go.Ref<go._internal.net.url.Url_url.URL> = _u;
        var __tmp__ = go._internal.net.url.Url_parse.parse((_text : go.GoString)?.__copy__()), _u1:go.Ref<go._internal.net.url.Url_url.URL> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1183"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1184"
            return _err;
        };
        {
            var __tmp__ = (_u1 : go._internal.net.url.Url_url.URL)?.__copy__();
            var x = (_u : go._internal.net.url.Url_url.URL);
            x.scheme = __tmp__?.scheme;
            x.opaque = __tmp__?.opaque;
            x.user = __tmp__?.user;
            x.host = __tmp__?.host;
            x.path = __tmp__?.path;
            x.rawPath = __tmp__?.rawPath;
            x.omitHost = __tmp__?.omitHost;
            x.forceQuery = __tmp__?.forceQuery;
            x.rawQuery = __tmp__?.rawQuery;
            x.fragment = __tmp__?.fragment;
            x.rawFragment = __tmp__?.rawFragment;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1187"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function marshalBinary( _u:go.Ref<go._internal.net.url.Url_url.URL>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _u:go.Ref<go._internal.net.url.Url_url.URL> = _u;
        var _text = (null : go.Slice<go.GoUInt8>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1178"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } = { _0 : ((_u.string() : go.GoString) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
            _text = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function port( _u:go.Ref<go._internal.net.url.Url_url.URL>):go.GoString {
        @:recv var _u:go.Ref<go._internal.net.url.Url_url.URL> = _u;
        var __tmp__ = go._internal.net.url.Url__splithostport._splitHostPort((@:checkr _u ?? throw "null pointer dereference").host?.__copy__()), __0:go.GoString = __tmp__._0, _port:go.GoString = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1153"
        return _port?.__copy__();
    }
    @:keep
    @:tdfield
    static public function hostname( _u:go.Ref<go._internal.net.url.Url_url.URL>):go.GoString {
        @:recv var _u:go.Ref<go._internal.net.url.Url_url.URL> = _u;
        var __tmp__ = go._internal.net.url.Url__splithostport._splitHostPort((@:checkr _u ?? throw "null pointer dereference").host?.__copy__()), _host:go.GoString = __tmp__._0, __0:go.GoString = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1145"
        return _host?.__copy__();
    }
    @:keep
    @:tdfield
    static public function requestURI( _u:go.Ref<go._internal.net.url.Url_url.URL>):go.GoString {
        @:recv var _u:go.Ref<go._internal.net.url.Url_url.URL> = _u;
        var _result = ((@:checkr _u ?? throw "null pointer dereference").opaque?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1123"
        if (_result == ((go.Go.str() : go.GoString))) {
            _result = _u.escapedPath()?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1125"
            if (_result == ((go.Go.str() : go.GoString))) {
                _result = ("/" : go.GoString);
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1129"
            if (go._internal.strings.Strings_hasprefix.hasPrefix(_result?.__copy__(), ("//" : go.GoString))) {
                _result = (((@:checkr _u ?? throw "null pointer dereference").scheme + (":" : go.GoString)?.__copy__() : go.GoString) + _result?.__copy__() : go.GoString)?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1133"
        if (((@:checkr _u ?? throw "null pointer dereference").forceQuery || ((@:checkr _u ?? throw "null pointer dereference").rawQuery != (go.Go.str() : go.GoString)) : Bool)) {
            _result = (_result + ((("?" : go.GoString) + (@:checkr _u ?? throw "null pointer dereference").rawQuery?.__copy__() : go.GoString))?.__copy__() : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1136"
        return _result?.__copy__();
    }
    @:keep
    @:tdfield
    static public function query( _u:go.Ref<go._internal.net.url.Url_url.URL>):go._internal.net.url.Url_values.Values {
        @:recv var _u:go.Ref<go._internal.net.url.Url_url.URL> = _u;
        var __tmp__ = go._internal.net.url.Url_parsequery.parseQuery((@:checkr _u ?? throw "null pointer dereference").rawQuery?.__copy__()), _v:go._internal.net.url.Url_values.Values = __tmp__._0, __0:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1116"
        return _v;
    }
    @:keep
    @:tdfield
    static public function resolveReference( _u:go.Ref<go._internal.net.url.Url_url.URL>, _ref:go.Ref<go._internal.net.url.Url_url.URL>):go.Ref<go._internal.net.url.Url_url.URL> {
        @:recv var _u:go.Ref<go._internal.net.url.Url_url.URL> = _u;
        var _url = ((_ref : go._internal.net.url.Url_url.URL)?.__copy__() : go._internal.net.url.Url_url.URL);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1081"
        if ((@:checkr _ref ?? throw "null pointer dereference").scheme == ((go.Go.str() : go.GoString))) {
            _url.scheme = (@:checkr _u ?? throw "null pointer dereference").scheme?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1084"
        if ((((@:checkr _ref ?? throw "null pointer dereference").scheme != ((go.Go.str() : go.GoString)) || (@:checkr _ref ?? throw "null pointer dereference").host != ((go.Go.str() : go.GoString)) : Bool) || ({
            final value = (@:checkr _ref ?? throw "null pointer dereference").user;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1088"
            _url._setPath(go._internal.net.url.Url__resolvepath._resolvePath(_ref.escapedPath()?.__copy__(), (go.Go.str() : go.GoString)?.__copy__())?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1089"
            return (go.Go.setRef(_url, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL })) : go.Ref<go._internal.net.url.Url_url.URL>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1091"
        if ((@:checkr _ref ?? throw "null pointer dereference").opaque != ((go.Go.str() : go.GoString))) {
            _url.user = null;
            _url.host = (go.Go.str() : go.GoString)?.__copy__();
            _url.path = (go.Go.str() : go.GoString)?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1095"
            return (go.Go.setRef(_url, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL })) : go.Ref<go._internal.net.url.Url_url.URL>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1097"
        if ((((@:checkr _ref ?? throw "null pointer dereference").path == ((go.Go.str() : go.GoString)) && !(@:checkr _ref ?? throw "null pointer dereference").forceQuery : Bool) && ((@:checkr _ref ?? throw "null pointer dereference").rawQuery == (go.Go.str() : go.GoString)) : Bool)) {
            _url.rawQuery = (@:checkr _u ?? throw "null pointer dereference").rawQuery?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1099"
            if ((@:checkr _ref ?? throw "null pointer dereference").fragment == ((go.Go.str() : go.GoString))) {
                _url.fragment = (@:checkr _u ?? throw "null pointer dereference").fragment?.__copy__();
                _url.rawFragment = (@:checkr _u ?? throw "null pointer dereference").rawFragment?.__copy__();
            };
        };
        _url.host = (@:checkr _u ?? throw "null pointer dereference").host?.__copy__();
        _url.user = (@:checkr _u ?? throw "null pointer dereference").user;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1107"
        _url._setPath(go._internal.net.url.Url__resolvepath._resolvePath(_u.escapedPath()?.__copy__(), _ref.escapedPath()?.__copy__())?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1108"
        return (go.Go.setRef(_url, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL })) : go.Ref<go._internal.net.url.Url_url.URL>);
    }
    @:keep
    @:tdfield
    static public function parse( _u:go.Ref<go._internal.net.url.Url_url.URL>, _ref:go.GoString):{ var _0 : go.Ref<go._internal.net.url.Url_url.URL>; var _1 : go.Error; } {
        @:recv var _u:go.Ref<go._internal.net.url.Url_url.URL> = _u;
        var __tmp__ = go._internal.net.url.Url_parse.parse(_ref?.__copy__()), _refURL:go.Ref<go._internal.net.url.Url_url.URL> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1067"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1068"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1070"
        return { _0 : _u.resolveReference(_refURL), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function isAbs( _u:go.Ref<go._internal.net.url.Url_url.URL>):Bool {
        @:recv var _u:go.Ref<go._internal.net.url.Url_url.URL> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L1059"
        return (@:checkr _u ?? throw "null pointer dereference").scheme != ((go.Go.str() : go.GoString));
    }
    @:keep
    @:tdfield
    static public function redacted( _u:go.Ref<go._internal.net.url.Url_url.URL>):go.GoString {
        @:recv var _u:go.Ref<go._internal.net.url.Url_url.URL> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L864"
        if (({
            final value = _u;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L865"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        var _ru = ((_u : go._internal.net.url.Url_url.URL)?.__copy__() : go._internal.net.url.Url_url.URL);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L869"
        {
            var __tmp__ = _ru.user.password(), __0:go.GoString = __tmp__._0, _has:Bool = __tmp__._1;
            if (_has) {
                _ru.user = go._internal.net.url.Url_userpassword.userPassword(_ru.user.username()?.__copy__(), ("xxxxx" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L872"
        return (_ru.string() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function string( _u:go.Ref<go._internal.net.url.Url_url.URL>):go.GoString {
        @:recv var _u:go.Ref<go._internal.net.url.Url_url.URL> = _u;
        var _buf:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L810"
        if ((@:checkr _u ?? throw "null pointer dereference").scheme != ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L811"
            _buf.writeString((@:checkr _u ?? throw "null pointer dereference").scheme?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L812"
            _buf.writeByte((58 : go.GoUInt8));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L814"
        if ((@:checkr _u ?? throw "null pointer dereference").opaque != ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L815"
            _buf.writeString((@:checkr _u ?? throw "null pointer dereference").opaque?.__copy__());
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L817"
            if ((((@:checkr _u ?? throw "null pointer dereference").scheme != ((go.Go.str() : go.GoString)) || (@:checkr _u ?? throw "null pointer dereference").host != ((go.Go.str() : go.GoString)) : Bool) || ({
                final value = (@:checkr _u ?? throw "null pointer dereference").user;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L818"
                if ((((@:checkr _u ?? throw "null pointer dereference").omitHost && (@:checkr _u ?? throw "null pointer dereference").host == ((go.Go.str() : go.GoString)) : Bool) && ({
                    final value = (@:checkr _u ?? throw "null pointer dereference").user;
                    (value == null || (value : Dynamic).__nil__);
                }) : Bool)) {} else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L821"
                    if ((((@:checkr _u ?? throw "null pointer dereference").host != ((go.Go.str() : go.GoString)) || (@:checkr _u ?? throw "null pointer dereference").path != ((go.Go.str() : go.GoString)) : Bool) || ({
                        final value = (@:checkr _u ?? throw "null pointer dereference").user;
                        (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                    }) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L822"
                        _buf.writeString(("//" : go.GoString));
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L824"
                    {
                        var _ui = (@:checkr _u ?? throw "null pointer dereference").user;
                        if (({
                            final value = _ui;
                            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                        })) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L825"
                            _buf.writeString((_ui.string() : go.GoString)?.__copy__());
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L826"
                            _buf.writeByte((64 : go.GoUInt8));
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L828"
                    {
                        var _h = ((@:checkr _u ?? throw "null pointer dereference").host?.__copy__() : go.GoString);
                        if (_h != ((go.Go.str() : go.GoString))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L829"
                            _buf.writeString(go._internal.net.url.Url__escape._escape(_h?.__copy__(), (3 : go._internal.net.url.Url_t_encoding.T_encoding))?.__copy__());
                        };
                    };
                };
            };
            var _path = (_u.escapedPath()?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L834"
            if (((_path != ((go.Go.str() : go.GoString)) && _path[(0 : go.GoInt)] != ((47 : go.GoUInt8)) : Bool) && ((@:checkr _u ?? throw "null pointer dereference").host != (go.Go.str() : go.GoString)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L835"
                _buf.writeByte((47 : go.GoUInt8));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L837"
            if (_buf.len() == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L844"
                {
                    var __tmp__ = go._internal.strings.Strings_cut.cut(_path?.__copy__(), ("/" : go.GoString)), _segment:go.GoString = __tmp__._0, __0:go.GoString = __tmp__._1, __1:Bool = __tmp__._2;
                    if (go._internal.strings.Strings_contains.contains(_segment?.__copy__(), (":" : go.GoString))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L845"
                        _buf.writeString(("./" : go.GoString));
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L848"
            _buf.writeString(_path?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L850"
        if (((@:checkr _u ?? throw "null pointer dereference").forceQuery || ((@:checkr _u ?? throw "null pointer dereference").rawQuery != (go.Go.str() : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L851"
            _buf.writeByte((63 : go.GoUInt8));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L852"
            _buf.writeString((@:checkr _u ?? throw "null pointer dereference").rawQuery?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L854"
        if ((@:checkr _u ?? throw "null pointer dereference").fragment != ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L855"
            _buf.writeByte((35 : go.GoUInt8));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L856"
            _buf.writeString(_u.escapedFragment()?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L858"
        return (_buf.string() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function escapedFragment( _u:go.Ref<go._internal.net.url.Url_url.URL>):go.GoString {
        @:recv var _u:go.Ref<go._internal.net.url.Url_url.URL> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L761"
        if ((((@:checkr _u ?? throw "null pointer dereference").rawFragment != (go.Go.str() : go.GoString)) && go._internal.net.url.Url__validencoded._validEncoded((@:checkr _u ?? throw "null pointer dereference").rawFragment?.__copy__(), (7 : go._internal.net.url.Url_t_encoding.T_encoding)) : Bool)) {
            var __tmp__ = go._internal.net.url.Url__unescape._unescape((@:checkr _u ?? throw "null pointer dereference").rawFragment?.__copy__(), (7 : go._internal.net.url.Url_t_encoding.T_encoding)), _f:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L763"
            if (((_err == null) && (_f == (@:checkr _u ?? throw "null pointer dereference").fragment) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L764"
                return (@:checkr _u ?? throw "null pointer dereference").rawFragment?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L767"
        return go._internal.net.url.Url__escape._escape((@:checkr _u ?? throw "null pointer dereference").fragment?.__copy__(), (7 : go._internal.net.url.Url_t_encoding.T_encoding))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _setFragment( _u:go.Ref<go._internal.net.url.Url_url.URL>, _f:go.GoString):go.Error {
        @:recv var _u:go.Ref<go._internal.net.url.Url_url.URL> = _u;
        var __tmp__ = go._internal.net.url.Url__unescape._unescape(_f?.__copy__(), (7 : go._internal.net.url.Url_t_encoding.T_encoding)), _frag:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L739"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L740"
            return _err;
        };
        (@:checkr _u ?? throw "null pointer dereference").fragment = _frag?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L743"
        {
            var _escf = (go._internal.net.url.Url__escape._escape(_frag?.__copy__(), (7 : go._internal.net.url.Url_t_encoding.T_encoding))?.__copy__() : go.GoString);
            if (_f == (_escf)) {
                (@:checkr _u ?? throw "null pointer dereference").rawFragment = (go.Go.str() : go.GoString)?.__copy__();
            } else {
                (@:checkr _u ?? throw "null pointer dereference").rawFragment = _f?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L749"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function escapedPath( _u:go.Ref<go._internal.net.url.Url_url.URL>):go.GoString {
        @:recv var _u:go.Ref<go._internal.net.url.Url_url.URL> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L698"
        if ((((@:checkr _u ?? throw "null pointer dereference").rawPath != (go.Go.str() : go.GoString)) && go._internal.net.url.Url__validencoded._validEncoded((@:checkr _u ?? throw "null pointer dereference").rawPath?.__copy__(), (1 : go._internal.net.url.Url_t_encoding.T_encoding)) : Bool)) {
            var __tmp__ = go._internal.net.url.Url__unescape._unescape((@:checkr _u ?? throw "null pointer dereference").rawPath?.__copy__(), (1 : go._internal.net.url.Url_t_encoding.T_encoding)), _p:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L700"
            if (((_err == null) && (_p == (@:checkr _u ?? throw "null pointer dereference").path) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L701"
                return (@:checkr _u ?? throw "null pointer dereference").rawPath?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L704"
        if ((@:checkr _u ?? throw "null pointer dereference").path == (("*" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L705"
            return ("*" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L707"
        return go._internal.net.url.Url__escape._escape((@:checkr _u ?? throw "null pointer dereference").path?.__copy__(), (1 : go._internal.net.url.Url_t_encoding.T_encoding))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _setPath( _u:go.Ref<go._internal.net.url.Url_url.URL>, _p:go.GoString):go.Error {
        @:recv var _u:go.Ref<go._internal.net.url.Url_url.URL> = _u;
        var __tmp__ = go._internal.net.url.Url__unescape._unescape(_p?.__copy__(), (1 : go._internal.net.url.Url_t_encoding.T_encoding)), _path:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L675"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L676"
            return _err;
        };
        (@:checkr _u ?? throw "null pointer dereference").path = _path?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L679"
        {
            var _escp = (go._internal.net.url.Url__escape._escape(_path?.__copy__(), (1 : go._internal.net.url.Url_t_encoding.T_encoding))?.__copy__() : go.GoString);
            if (_p == (_escp)) {
                (@:checkr _u ?? throw "null pointer dereference").rawPath = (go.Go.str() : go.GoString)?.__copy__();
            } else {
                (@:checkr _u ?? throw "null pointer dereference").rawPath = _p?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L685"
        return (null : go.Error);
    }
}
