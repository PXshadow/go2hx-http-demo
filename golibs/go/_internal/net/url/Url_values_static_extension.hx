package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.net.url.Url.Values_asInterface) class Values_static_extension {
    @:keep
    @:tdfield
    static public function encode( _v:go._internal.net.url.Url_values.Values):go.GoString {
        @:recv var _v:go._internal.net.url.Url_values.Values = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L966"
        if (_v == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L967"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        var _buf:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder);
        var _keys = (new go.Slice<go.GoString>((0 : go.GoInt).toBasic(), (_v.length)).__setString__() : go.Slice<go.GoString>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L971"
        if (_v != null) for (_k => _ in _v) {
            _keys = (_keys.__append__(_k?.__copy__()) : go.Slice<go.GoString>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L974"
        go._internal.sort.Sort_strings.strings(_keys);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L975"
        if (_keys != null) for (__0 => _k in _keys) {
            var _vs = (_v[_k] ?? (null : go.Slice<go.GoString>));
            var _keyEscaped = (go._internal.net.url.Url_queryescape.queryEscape(_k?.__copy__())?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L978"
            if (_vs != null) for (__1 => _v in _vs) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L979"
                if ((_buf.len() > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L980"
                    _buf.writeByte((38 : go.GoUInt8));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L982"
                _buf.writeString(_keyEscaped?.__copy__());
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L983"
                _buf.writeByte((61 : go.GoUInt8));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L984"
                _buf.writeString(go._internal.net.url.Url_queryescape.queryEscape(_v?.__copy__())?.__copy__());
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L987"
        return (_buf.string() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function has( _v:go._internal.net.url.Url_values.Values, _key:go.GoString):Bool {
        @:recv var _v:go._internal.net.url.Url_values.Values = _v;
        var __tmp__ = (_v != null && _v.__exists__(_key?.__copy__()) ? { _0 : _v[_key?.__copy__()], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), __0:go.Slice<go.GoString> = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L913"
        return _ok;
    }
    @:keep
    @:tdfield
    static public function del( _v:go._internal.net.url.Url_values.Values, _key:go.GoString):Void {
        @:recv var _v:go._internal.net.url.Url_values.Values = _v;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L907"
        if (_v != null) _v.__remove__(_key);
    }
    @:keep
    @:tdfield
    static public function add( _v:go._internal.net.url.Url_values.Values, _key:go.GoString, _value:go.GoString):Void {
        @:recv var _v:go._internal.net.url.Url_values.Values = _v;
        _v[_key] = ((_v[_key] ?? (null : go.Slice<go.GoString>)).__append__(_value?.__copy__()) : go.Slice<go.GoString>);
    }
    @:keep
    @:tdfield
    static public function set( _v:go._internal.net.url.Url_values.Values, _key:go.GoString, _value:go.GoString):Void {
        @:recv var _v:go._internal.net.url.Url_values.Values = _v;
        _v[_key] = (new go.Slice<go.GoString>(1, 1, ...[_value?.__copy__()]).__setString__() : go.Slice<go.GoString>);
    }
    @:keep
    @:tdfield
    static public function get( _v:go._internal.net.url.Url_values.Values, _key:go.GoString):go.GoString {
        @:recv var _v:go._internal.net.url.Url_values.Values = _v;
        var _vs = (_v[_key] ?? (null : go.Slice<go.GoString>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L887"
        if ((_vs.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L888"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/url/url.go#L890"
        return _vs[(0 : go.GoInt)]?.__copy__();
    }
}
