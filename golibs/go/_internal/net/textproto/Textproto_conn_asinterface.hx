package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
class Conn_asInterface {
    @:keep
    public dynamic function cmd(_format:go.GoString, _args:haxe.Rest<go.AnyInterface>):{ var _0 : go.GoUInt; var _1 : go.Error; } return @:_0 __self__.value.cmd(_format, ..._args);
    @:keep
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _upcomingHeaderKeys():go.GoInt return @:_0 __self__.value._upcomingHeaderKeys();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _skipSpace():go.GoInt return @:_0 __self__.value._skipSpace();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _readLineSlice():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value._readLineSlice();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _readContinuedLineSlice(_0:go.Slice<go.GoUInt8> -> go.Error):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value._readContinuedLineSlice(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _readCodeLine(_0:go.GoInt):{ var _0 : go.GoInt; var _1 : Bool; var _2 : go.GoString; var _3 : go.Error; } return @:_0 __self__.value._readCodeLine(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function startResponse(_0:go.GoUInt):Void @:_0 __self__.value.startResponse(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function startRequest(_0:go.GoUInt):Void @:_0 __self__.value.startRequest(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function readResponse(_0:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } return @:_0 __self__.value.readResponse(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function readMIMEHeader():{ var _0 : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader; var _1 : go.Error; } return @:_0 __self__.value.readMIMEHeader();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function readLineBytes():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.readLineBytes();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function readLine():{ var _0 : go.GoString; var _1 : go.Error; } return @:_0 __self__.value.readLine();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function readDotLines():{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } return @:_0 __self__.value.readDotLines();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function readDotBytes():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.readDotBytes();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function readContinuedLineBytes():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.readContinuedLineBytes();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function readContinuedLine():{ var _0 : go.GoString; var _1 : go.Error; } return @:_0 __self__.value.readContinuedLine();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function readCodeLine(_0:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } return @:_0 __self__.value.readCodeLine(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function printfLine(_0:go.GoString, _1:haxe.Rest<go.AnyInterface>):go.Error return @:_0 __self__.value.printfLine(_0, ..._1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function next():go.GoUInt return @:_0 __self__.value.next();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function endResponse(_0:go.GoUInt):Void @:_0 __self__.value.endResponse(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function endRequest(_0:go.GoUInt):Void @:_0 __self__.value.endRequest(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function dotWriter():go._internal.io.Io_writecloser.WriteCloser return @:_0 __self__.value.dotWriter();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function dotReader():go._internal.io.Io_reader.Reader return @:_0 __self__.value.dotReader();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.textproto.Textproto_connpointer.ConnPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
