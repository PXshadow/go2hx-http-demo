package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
@:structInit @:using(go._internal.bufio.Bufio_readwriter_static_extension.ReadWriter_static_extension) @:using(go._internal.bufio.Bufio_readwriter_static_extension.ReadWriter_static_extension) class ReadWriter {
    @:embedded
    public var reader : go.Ref<go._internal.bufio.Bufio_reader.Reader> = (null : go.Ref<go._internal.bufio.Bufio_reader.Reader>);
    @:embedded
    public var writer : go.Ref<go._internal.bufio.Bufio_writer.Writer> = (null : go.Ref<go._internal.bufio.Bufio_writer.Writer>);
    public function new(?reader:go.Ref<go._internal.bufio.Bufio_reader.Reader>, ?writer:go.Ref<go._internal.bufio.Bufio_writer.Writer>) {
        if (reader != null) this.reader = reader;
        if (writer != null) this.writer = writer;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "reader", embedded : true, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader }) }, optional : false }, { name : "writer", embedded : true, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter }) }, optional : false }])));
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
    public var discard(get, never) : go.GoInt -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_discard():go.GoInt -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this.reader.discard;
    public var flush(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_flush():() -> go.Error return @:check32 this.writer.flush;
    public var peek(get, never) : go.GoInt -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_peek():go.GoInt -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:check32 this.reader.peek;
    public var read(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_read():go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this.reader.read;
    public var readByte(get, never) : () -> { var _0 : go.GoUInt8; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readByte():() -> { var _0 : go.GoUInt8; var _1 : go.Error; } return @:check32 this.reader.readByte;
    public var readBytes(get, never) : go.GoUInt8 -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readBytes():go.GoUInt8 -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:check32 this.reader.readBytes;
    public var readFrom(get, never) : go._internal.io.Io_reader.Reader -> { var _0 : go.GoInt64; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readFrom():go._internal.io.Io_reader.Reader -> { var _0 : go.GoInt64; var _1 : go.Error; } return @:check32 this.writer.readFrom;
    public var readLine(get, never) : () -> { var _0 : go.Slice<go.GoUInt8>; var _1 : Bool; var _2 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readLine():() -> { var _0 : go.Slice<go.GoUInt8>; var _1 : Bool; var _2 : go.Error; } return @:check32 this.reader.readLine;
    public var readRune(get, never) : () -> { var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readRune():() -> { var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } return @:check32 this.reader.readRune;
    public var readSlice(get, never) : go.GoUInt8 -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readSlice():go.GoUInt8 -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:check32 this.reader.readSlice;
    public var readString(get, never) : go.GoUInt8 -> { var _0 : go.GoString; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readString():go.GoUInt8 -> { var _0 : go.GoString; var _1 : go.Error; } return @:check32 this.reader.readString;
    public var unreadByte(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_unreadByte():() -> go.Error return @:check32 this.reader.unreadByte;
    public var unreadRune(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_unreadRune():() -> go.Error return @:check32 this.reader.unreadRune;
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
    public var writeTo(get, never) : go._internal.io.Io_writer.Writer -> { var _0 : go.GoInt64; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_writeTo():go._internal.io.Io_writer.Writer -> { var _0 : go.GoInt64; var _1 : go.Error; } return @:check32 this.reader.writeTo;
    public var _collectFragments(get, never) : go.GoUInt8 -> { var _0 : go.Slice<go.Slice<go.GoUInt8>>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.GoInt; var _3 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__collectFragments():go.GoUInt8 -> { var _0 : go.Slice<go.Slice<go.GoUInt8>>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.GoInt; var _3 : go.Error; } return @:check32 this.reader._collectFragments;
    public var _fill(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__fill():() -> Void return @:check32 this.reader._fill;
    public var _readErr(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__readErr():() -> go.Error return @:check32 this.reader._readErr;
    public var _reset(get, never) : (go.Slice<go.GoUInt8>, go._internal.io.Io_reader.Reader) -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__reset():(go.Slice<go.GoUInt8>, go._internal.io.Io_reader.Reader) -> Void return @:check32 this.reader._reset;
    public var _writeBuf(get, never) : go._internal.io.Io_writer.Writer -> { var _0 : go.GoInt64; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__writeBuf():go._internal.io.Io_writer.Writer -> { var _0 : go.GoInt64; var _1 : go.Error; } return @:check32 this.reader._writeBuf;
    public function __copy__() {
        return new ReadWriter(reader, writer);
    }
}
