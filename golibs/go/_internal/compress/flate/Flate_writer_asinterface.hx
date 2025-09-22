package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
class Writer_asInterface {
    @:keep
    public dynamic function reset(_dst:go._internal.io.Io_writer.Writer):Void @:_0 __self__.value.reset(_dst);
    @:keep
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    @:keep
    public dynamic function flush():go.Error return @:_0 __self__.value.flush();
    @:keep
    public dynamic function write(_data:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_data);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.compress.flate.Flate_writerpointer.WriterPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
