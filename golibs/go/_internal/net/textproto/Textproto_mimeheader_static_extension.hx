package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
@:keep @:allow(go._internal.net.textproto.Textproto.MIMEHeader_asInterface) class MIMEHeader_static_extension {
    @:keep
    @:tdfield
    static public function del( _h:go._internal.net.textproto.Textproto_mimeheader.MIMEHeader, _key:go.GoString):Void {
        @:recv var _h:go._internal.net.textproto.Textproto_mimeheader.MIMEHeader = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/header.go#L55"
        if (_h != null) _h.__remove__(go._internal.net.textproto.Textproto_canonicalmimeheaderkey.canonicalMIMEHeaderKey(_key?.__copy__()));
    }
    @:keep
    @:tdfield
    static public function values( _h:go._internal.net.textproto.Textproto_mimeheader.MIMEHeader, _key:go.GoString):go.Slice<go.GoString> {
        @:recv var _h:go._internal.net.textproto.Textproto_mimeheader.MIMEHeader = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/header.go#L47"
        if (_h == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/header.go#L48"
            return (null : go.Slice<go.GoString>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/header.go#L50"
        return (_h[go._internal.net.textproto.Textproto_canonicalmimeheaderkey.canonicalMIMEHeaderKey(_key?.__copy__())] ?? (null : go.Slice<go.GoString>));
    }
    @:keep
    @:tdfield
    static public function get( _h:go._internal.net.textproto.Textproto_mimeheader.MIMEHeader, _key:go.GoString):go.GoString {
        @:recv var _h:go._internal.net.textproto.Textproto_mimeheader.MIMEHeader = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/header.go#L31"
        if (_h == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/header.go#L32"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        var _v = (_h[go._internal.net.textproto.Textproto_canonicalmimeheaderkey.canonicalMIMEHeaderKey(_key?.__copy__())] ?? (null : go.Slice<go.GoString>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/header.go#L35"
        if ((_v.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/header.go#L36"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/header.go#L38"
        return _v[(0 : go.GoInt)]?.__copy__();
    }
    @:keep
    @:tdfield
    static public function set( _h:go._internal.net.textproto.Textproto_mimeheader.MIMEHeader, _key:go.GoString, _value:go.GoString):Void {
        @:recv var _h:go._internal.net.textproto.Textproto_mimeheader.MIMEHeader = _h;
        _h[go._internal.net.textproto.Textproto_canonicalmimeheaderkey.canonicalMIMEHeaderKey(_key?.__copy__())] = (new go.Slice<go.GoString>(1, 1, ...[_value?.__copy__()]).__setString__() : go.Slice<go.GoString>);
    }
    @:keep
    @:tdfield
    static public function add( _h:go._internal.net.textproto.Textproto_mimeheader.MIMEHeader, _key:go.GoString, _value:go.GoString):Void {
        @:recv var _h:go._internal.net.textproto.Textproto_mimeheader.MIMEHeader = _h;
        _key = go._internal.net.textproto.Textproto_canonicalmimeheaderkey.canonicalMIMEHeaderKey(_key?.__copy__())?.__copy__();
        _h[_key] = ((_h[_key] ?? (null : go.Slice<go.GoString>)).__append__(_value?.__copy__()) : go.Slice<go.GoString>);
    }
}
