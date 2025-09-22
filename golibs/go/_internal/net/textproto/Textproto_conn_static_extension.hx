package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
@:keep @:allow(go._internal.net.textproto.Textproto.Conn_asInterface) class Conn_static_extension {
    @:keep
    @:tdfield
    static public function cmd( _c:go.Ref<go._internal.net.textproto.Textproto_conn.Conn>, _format:go.GoString, _args:haxe.Rest<go.AnyInterface>):{ var _0 : go.GoUInt; var _1 : go.Error; } {
        var _args = new go.Slice<go.AnyInterface>(_args.length, 0, ..._args);
        @:recv var _c:go.Ref<go._internal.net.textproto.Textproto_conn.Conn> = _c;
        var _id = (0 : go.GoUInt), _err = (null : go.Error);
        _id = _c.next();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/textproto.go#L114"
        _c.startRequest(_id);
        _err = _c.printfLine(_format?.__copy__(), ...(_args : Array<go.AnyInterface>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/textproto.go#L116"
        _c.endRequest(_id);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/textproto.go#L117"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/textproto.go#L118"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt; var _1 : go.Error; } = { _0 : (0u32 : go.GoUInt), _1 : _err };
                _id = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/textproto.go#L120"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt; var _1 : go.Error; } = { _0 : _id, _1 : (null : go.Error) };
            _id = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function close( _c:go.Ref<go._internal.net.textproto.Textproto_conn.Conn>):go.Error {
        @:recv var _c:go.Ref<go._internal.net.textproto.Textproto_conn.Conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/textproto.go#L75"
        return (@:checkr _c ?? throw "null pointer dereference")._conn.close();
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _upcomingHeaderKeys( __self__:go._internal.net.textproto.Textproto_conn.Conn):go.GoInt return @:_5 __self__._upcomingHeaderKeys();
    @:embedded
    @:embeddededffieldsffun
    public static function _skipSpace( __self__:go._internal.net.textproto.Textproto_conn.Conn):go.GoInt return @:_5 __self__._skipSpace();
    @:embedded
    @:embeddededffieldsffun
    public static function _readLineSlice( __self__:go._internal.net.textproto.Textproto_conn.Conn):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_5 __self__._readLineSlice();
    @:embedded
    @:embeddededffieldsffun
    public static function _readContinuedLineSlice( __self__:go._internal.net.textproto.Textproto_conn.Conn, _0:go.Slice<go.GoUInt8> -> go.Error):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_5 __self__._readContinuedLineSlice(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function _readCodeLine( __self__:go._internal.net.textproto.Textproto_conn.Conn, _0:go.GoInt):{ var _0 : go.GoInt; var _1 : Bool; var _2 : go.GoString; var _3 : go.Error; } return @:_5 __self__._readCodeLine(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function startResponse( __self__:go._internal.net.textproto.Textproto_conn.Conn, _0:go.GoUInt):Void return @:_5 __self__.startResponse(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function startRequest( __self__:go._internal.net.textproto.Textproto_conn.Conn, _0:go.GoUInt):Void return @:_5 __self__.startRequest(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function readResponse( __self__:go._internal.net.textproto.Textproto_conn.Conn, _0:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } return @:_5 __self__.readResponse(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function readMIMEHeader( __self__:go._internal.net.textproto.Textproto_conn.Conn):{ var _0 : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader; var _1 : go.Error; } return @:_5 __self__.readMIMEHeader();
    @:embedded
    @:embeddededffieldsffun
    public static function readLineBytes( __self__:go._internal.net.textproto.Textproto_conn.Conn):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_5 __self__.readLineBytes();
    @:embedded
    @:embeddededffieldsffun
    public static function readLine( __self__:go._internal.net.textproto.Textproto_conn.Conn):{ var _0 : go.GoString; var _1 : go.Error; } return @:_5 __self__.readLine();
    @:embedded
    @:embeddededffieldsffun
    public static function readDotLines( __self__:go._internal.net.textproto.Textproto_conn.Conn):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } return @:_5 __self__.readDotLines();
    @:embedded
    @:embeddededffieldsffun
    public static function readDotBytes( __self__:go._internal.net.textproto.Textproto_conn.Conn):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_5 __self__.readDotBytes();
    @:embedded
    @:embeddededffieldsffun
    public static function readContinuedLineBytes( __self__:go._internal.net.textproto.Textproto_conn.Conn):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_5 __self__.readContinuedLineBytes();
    @:embedded
    @:embeddededffieldsffun
    public static function readContinuedLine( __self__:go._internal.net.textproto.Textproto_conn.Conn):{ var _0 : go.GoString; var _1 : go.Error; } return @:_5 __self__.readContinuedLine();
    @:embedded
    @:embeddededffieldsffun
    public static function readCodeLine( __self__:go._internal.net.textproto.Textproto_conn.Conn, _0:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } return @:_5 __self__.readCodeLine(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function printfLine( __self__:go._internal.net.textproto.Textproto_conn.Conn, _0:go.GoString, _1:haxe.Rest<go.AnyInterface>):go.Error return @:_5 __self__.printfLine(_0, ...[for (i in _1) i]);
    @:embedded
    @:embeddededffieldsffun
    public static function next( __self__:go._internal.net.textproto.Textproto_conn.Conn):go.GoUInt return @:_5 __self__.next();
    @:embedded
    @:embeddededffieldsffun
    public static function endResponse( __self__:go._internal.net.textproto.Textproto_conn.Conn, _0:go.GoUInt):Void return @:_5 __self__.endResponse(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function endRequest( __self__:go._internal.net.textproto.Textproto_conn.Conn, _0:go.GoUInt):Void return @:_5 __self__.endRequest(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function dotWriter( __self__:go._internal.net.textproto.Textproto_conn.Conn):go._internal.io.Io_writecloser.WriteCloser return @:_5 __self__.dotWriter();
    @:embedded
    @:embeddededffieldsffun
    public static function dotReader( __self__:go._internal.net.textproto.Textproto_conn.Conn):go._internal.io.Io_reader.Reader return @:_5 __self__.dotReader();
}
