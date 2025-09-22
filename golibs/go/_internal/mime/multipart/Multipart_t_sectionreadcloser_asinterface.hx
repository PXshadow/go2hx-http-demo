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
class T_sectionReadCloser_asInterface {
    @:keep
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function size():go.GoInt64 return @:_0 __self__.value.size();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function seek(_0:go.GoInt64, _1:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value.seek(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function readAt(_0:go.Slice<go.GoUInt8>, _1:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.readAt(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function read(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_0);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.mime.multipart.Multipart_t_sectionreadcloserpointer.T_sectionReadCloserPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
