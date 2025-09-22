package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
class Reader_asInterface {
    @:keep
    public dynamic function _upcomingHeaderKeys():go.GoInt return @:_0 __self__.value._upcomingHeaderKeys();
    @:keep
    public dynamic function readMIMEHeader():{ var _0 : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader; var _1 : go.Error; } return @:_0 __self__.value.readMIMEHeader();
    @:keep
    public dynamic function readDotLines():{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } return @:_0 __self__.value.readDotLines();
    @:keep
    public dynamic function readDotBytes():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.readDotBytes();
    @:keep
    public dynamic function _closeDot():Void @:_0 __self__.value._closeDot();
    @:keep
    public dynamic function dotReader():go._internal.io.Io_reader.Reader return @:_0 __self__.value.dotReader();
    @:keep
    public dynamic function readResponse(_expectCode:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } return @:_0 __self__.value.readResponse(_expectCode);
    @:keep
    public dynamic function readCodeLine(_expectCode:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } return @:_0 __self__.value.readCodeLine(_expectCode);
    @:keep
    public dynamic function _readCodeLine(_expectCode:go.GoInt):{ var _0 : go.GoInt; var _1 : Bool; var _2 : go.GoString; var _3 : go.Error; } return @:_0 __self__.value._readCodeLine(_expectCode);
    @:keep
    public dynamic function _skipSpace():go.GoInt return @:_0 __self__.value._skipSpace();
    @:keep
    public dynamic function _readContinuedLineSlice(_validateFirstLine:go.Slice<go.GoUInt8> -> go.Error):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value._readContinuedLineSlice(_validateFirstLine);
    @:keep
    public dynamic function readContinuedLineBytes():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.readContinuedLineBytes();
    @:keep
    public dynamic function readContinuedLine():{ var _0 : go.GoString; var _1 : go.Error; } return @:_0 __self__.value.readContinuedLine();
    @:keep
    public dynamic function _readLineSlice():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value._readLineSlice();
    @:keep
    public dynamic function readLineBytes():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.readLineBytes();
    @:keep
    public dynamic function readLine():{ var _0 : go.GoString; var _1 : go.Error; } return @:_0 __self__.value.readLine();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.textproto.Textproto_readerpointer.ReaderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
