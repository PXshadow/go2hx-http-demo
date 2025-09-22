package go._internal.net.http.internal;
import go._internal.errors.Errors;
import go._internal.bufio.Bufio;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.fmt.Fmt;
@:structInit @:using(go._internal.net.http.internal.Internal_flushafterchunkwriter_static_extension.FlushAfterChunkWriter_static_extension) @:using(go._internal.net.http.internal.Internal_flushafterchunkwriter_static_extension.FlushAfterChunkWriter_static_extension) class FlushAfterChunkWriter {
    @:embedded
    public var writer : go.Ref<go._internal.bufio.Bufio_writer.Writer> = (null : go.Ref<go._internal.bufio.Bufio_writer.Writer>);
    public function new(?writer:go.Ref<go._internal.bufio.Bufio_writer.Writer>) {
        if (writer != null) this.writer = writer;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "writer", embedded : true, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter }) }, optional : false }])));
    public var available(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_available():() -> go.GoInt return @:check32 this.writer.available;
    public var availableBuffer(get, never) : () -> go.Slice<go.GoUInt8>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_availableBuffer():() -> go.Slice<go.GoUInt8> return @:check32 this.writer.availableBuffer;
    public var buffered(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_buffered():() -> go.GoInt return @:check32 this.writer.buffered;
    public var flush(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_flush():() -> go.Error return @:check32 this.writer.flush;
    public var readFrom(get, never) : go._internal.io.Io_reader.Reader -> { var _0 : go.GoInt64; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readFrom():go._internal.io.Io_reader.Reader -> { var _0 : go.GoInt64; var _1 : go.Error; } return @:check32 this.writer.readFrom;
    public var reset(get, never) : go._internal.io.Io_writer.Writer -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_reset():go._internal.io.Io_writer.Writer -> Void return @:check32 this.writer.reset;
    public var size(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_size():() -> go.GoInt return @:check32 this.writer.size;
    public var write(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_write():go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this.writer.write;
    public var writeByte(get, never) : go.GoUInt8 -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_writeByte():go.GoUInt8 -> go.Error return @:check32 this.writer.writeByte;
    public var writeRune(get, never) : go.GoInt32 -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_writeRune():go.GoInt32 -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this.writer.writeRune;
    public var writeString(get, never) : go.GoString -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_writeString():go.GoString -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this.writer.writeString;
    public function __copy__() {
        return new FlushAfterChunkWriter(writer);
    }
}
