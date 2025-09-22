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
class Writer_asInterface {
    @:keep
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    @:keep
    public dynamic function writeField(_fieldname:go.GoString, _value:go.GoString):go.Error return @:_0 __self__.value.writeField(_fieldname, _value);
    @:keep
    public dynamic function createFormField(_fieldname:go.GoString):{ var _0 : go._internal.io.Io_writer.Writer; var _1 : go.Error; } return @:_0 __self__.value.createFormField(_fieldname);
    @:keep
    public dynamic function createFormFile(_fieldname:go.GoString, _filename:go.GoString):{ var _0 : go._internal.io.Io_writer.Writer; var _1 : go.Error; } return @:_0 __self__.value.createFormFile(_fieldname, _filename);
    @:keep
    public dynamic function createPart(_header:go._internal.net.textproto.Textproto_mimeheader.MIMEHeader):{ var _0 : go._internal.io.Io_writer.Writer; var _1 : go.Error; } return @:_0 __self__.value.createPart(_header);
    @:keep
    public dynamic function formDataContentType():go.GoString return @:_0 __self__.value.formDataContentType();
    @:keep
    public dynamic function setBoundary(_boundary:go.GoString):go.Error return @:_0 __self__.value.setBoundary(_boundary);
    @:keep
    public dynamic function boundary():go.GoString return @:_0 __self__.value.boundary();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.mime.multipart.Multipart_writerpointer.WriterPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
