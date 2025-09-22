package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
@:structInit @:using(go._internal.net.textproto.Textproto_conn_static_extension.Conn_static_extension) @:using(go._internal.net.textproto.Textproto_conn_static_extension.Conn_static_extension) class Conn {
    @:embedded
    public var reader : go._internal.net.textproto.Textproto_reader.Reader = ({} : go._internal.net.textproto.Textproto_reader.Reader);
    @:embedded
    public var writer : go._internal.net.textproto.Textproto_writer.Writer = ({} : go._internal.net.textproto.Textproto_writer.Writer);
    @:embedded
    public var pipeline : go._internal.net.textproto.Textproto_pipeline.Pipeline = ({} : go._internal.net.textproto.Textproto_pipeline.Pipeline);
    public var _conn : go._internal.io.Io_readwritecloser.ReadWriteCloser = (null : go._internal.io.Io_readwritecloser.ReadWriteCloser);
    public function new(?reader:go._internal.net.textproto.Textproto_reader.Reader, ?writer:go._internal.net.textproto.Textproto_writer.Writer, ?pipeline:go._internal.net.textproto.Textproto_pipeline.Pipeline, ?_conn:go._internal.io.Io_readwritecloser.ReadWriteCloser) {
        if (reader != null) this.reader = reader;
        if (writer != null) this.writer = writer;
        if (pipeline != null) this.pipeline = pipeline;
        if (_conn != null) this._conn = _conn;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "reader", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_readerdotreader.__type__godot_internaldotnetdottextprotodotTextproto_readerdotReader }, optional : false }, { name : "writer", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_writerdotwriter.__type__godot_internaldotnetdottextprotodotTextproto_writerdotWriter }, optional : false }, { name : "pipeline", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_pipelinedotpipeline.__type__godot_internaldotnetdottextprotodotTextproto_pipelinedotPipeline }, optional : false }, { name : "_conn", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readwritecloserdotreadwritecloser.__type__godot_internaldotiodotIo_readwritecloserdotReadWriteCloser }, optional : false }])));
    public var dotReader(get, never) : () -> go._internal.io.Io_reader.Reader;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_dotReader():() -> go._internal.io.Io_reader.Reader return @:check32 this.reader.dotReader;
    public var dotWriter(get, never) : () -> go._internal.io.Io_writecloser.WriteCloser;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_dotWriter():() -> go._internal.io.Io_writecloser.WriteCloser return @:check32 this.writer.dotWriter;
    public var endRequest(get, never) : go.GoUInt -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_endRequest():go.GoUInt -> Void return @:check32 this.pipeline.endRequest;
    public var endResponse(get, never) : go.GoUInt -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_endResponse():go.GoUInt -> Void return @:check32 this.pipeline.endResponse;
    public var next(get, never) : () -> go.GoUInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_next():() -> go.GoUInt return @:check32 this.pipeline.next;
    public var printfLine(get, never) : (go.GoString, haxe.Rest<go.AnyInterface>) -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_printfLine():(go.GoString, haxe.Rest<go.AnyInterface>) -> go.Error return @:check32 this.writer.printfLine;
    public var readCodeLine(get, never) : go.GoInt -> { var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readCodeLine():go.GoInt -> { var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } return @:check32 this.reader.readCodeLine;
    public var readContinuedLine(get, never) : () -> { var _0 : go.GoString; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readContinuedLine():() -> { var _0 : go.GoString; var _1 : go.Error; } return @:check32 this.reader.readContinuedLine;
    public var readContinuedLineBytes(get, never) : () -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readContinuedLineBytes():() -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:check32 this.reader.readContinuedLineBytes;
    public var readDotBytes(get, never) : () -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readDotBytes():() -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:check32 this.reader.readDotBytes;
    public var readDotLines(get, never) : () -> { var _0 : go.Slice<go.GoString>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readDotLines():() -> { var _0 : go.Slice<go.GoString>; var _1 : go.Error; } return @:check32 this.reader.readDotLines;
    public var readLine(get, never) : () -> { var _0 : go.GoString; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readLine():() -> { var _0 : go.GoString; var _1 : go.Error; } return @:check32 this.reader.readLine;
    public var readLineBytes(get, never) : () -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readLineBytes():() -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:check32 this.reader.readLineBytes;
    public var readMIMEHeader(get, never) : () -> { var _0 : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readMIMEHeader():() -> { var _0 : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader; var _1 : go.Error; } return @:check32 this.reader.readMIMEHeader;
    public var readResponse(get, never) : go.GoInt -> { var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readResponse():go.GoInt -> { var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } return @:check32 this.reader.readResponse;
    public var startRequest(get, never) : go.GoUInt -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_startRequest():go.GoUInt -> Void return @:check32 this.pipeline.startRequest;
    public var startResponse(get, never) : go.GoUInt -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_startResponse():go.GoUInt -> Void return @:check32 this.pipeline.startResponse;
    public var _readCodeLine(get, never) : go.GoInt -> { var _0 : go.GoInt; var _1 : Bool; var _2 : go.GoString; var _3 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__readCodeLine():go.GoInt -> { var _0 : go.GoInt; var _1 : Bool; var _2 : go.GoString; var _3 : go.Error; } return @:check32 this.reader._readCodeLine;
    public var _readContinuedLineSlice(get, never) : (go.Slice<go.GoUInt8> -> go.Error) -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__readContinuedLineSlice():(go.Slice<go.GoUInt8> -> go.Error) -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:check32 this.reader._readContinuedLineSlice;
    public var _readLineSlice(get, never) : () -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__readLineSlice():() -> { var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:check32 this.reader._readLineSlice;
    public var _skipSpace(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__skipSpace():() -> go.GoInt return @:check32 this.reader._skipSpace;
    public var _upcomingHeaderKeys(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__upcomingHeaderKeys():() -> go.GoInt return @:check32 this.reader._upcomingHeaderKeys;
    public function __copy__() {
        return new Conn(reader, writer, pipeline, _conn);
    }
}
