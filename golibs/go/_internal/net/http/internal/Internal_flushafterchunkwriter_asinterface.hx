package go._internal.net.http.internal;
import go._internal.errors.Errors;
import go._internal.bufio.Bufio;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.fmt.Fmt;
class FlushAfterChunkWriter_asInterface {
    @:embedded
    @:embeddededffieldsffun
    public dynamic function writeString(_0:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.writeString(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function writeRune(_0:go.GoInt32):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.writeRune(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function writeByte(_0:go.GoUInt8):go.Error return @:_0 __self__.value.writeByte(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function write(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function size():go.GoInt return @:_0 __self__.value.size();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function reset(_0:go._internal.io.Io_writer.Writer):Void @:_0 __self__.value.reset(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function readFrom(_0:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value.readFrom(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function flush():go.Error return @:_0 __self__.value.flush();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function buffered():go.GoInt return @:_0 __self__.value.buffered();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function availableBuffer():go.Slice<go.GoUInt8> return @:_0 __self__.value.availableBuffer();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function available():go.GoInt return @:_0 __self__.value.available();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.internal.Internal_flushafterchunkwriterpointer.FlushAfterChunkWriterPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
