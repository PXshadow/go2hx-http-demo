package go._internal.mime.multipart;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.strings.Strings;
import go._internal.bufio.Bufio;
import go._internal.mime.quotedprintable.Quotedprintable;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.rand.Rand;
import go._internal.fmt.Fmt;
import go._internal.os.Os;
import go._internal.path.filepath.Filepath;
import go._internal.mime.Mime;
import go._internal.net.textproto.Textproto;
import go._internal.sort.Sort;
class Reader_asInterface {
    @:keep
    public dynamic function _isBoundaryDelimiterLine(_line:go.Slice<go.GoUInt8>):Bool return @:_0 __self__.value._isBoundaryDelimiterLine(_line);
    @:keep
    public dynamic function _isFinalBoundary(_line:go.Slice<go.GoUInt8>):Bool return @:_0 __self__.value._isFinalBoundary(_line);
    @:keep
    public dynamic function _nextPart(_rawPart:Bool, _maxMIMEHeaderSize:go.GoInt64, _maxMIMEHeaders:go.GoInt64):{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_part.Part>; var _1 : go.Error; } return @:_0 __self__.value._nextPart(_rawPart, _maxMIMEHeaderSize, _maxMIMEHeaders);
    @:keep
    public dynamic function nextRawPart():{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_part.Part>; var _1 : go.Error; } return @:_0 __self__.value.nextRawPart();
    @:keep
    public dynamic function nextPart():{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_part.Part>; var _1 : go.Error; } return @:_0 __self__.value.nextPart();
    @:keep
    public dynamic function _readForm(_maxMemory:go.GoInt64):{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } return @:_0 __self__.value._readForm(_maxMemory);
    @:keep
    public dynamic function readForm(_maxMemory:go.GoInt64):{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } return @:_0 __self__.value.readForm(_maxMemory);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.mime.multipart.Multipart_readerpointer.ReaderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
