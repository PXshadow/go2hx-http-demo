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
@:structInit @:using(go._internal.mime.multipart.Multipart_t__readform___localname___writeronly_5240_static_extension.T__readForm___localname___writerOnly_5240_static_extension) class T__readForm___localname___writerOnly_5240 {
    @:embedded
    public var writer : go._internal.io.Io_writer.Writer = (null : go._internal.io.Io_writer.Writer);
    public function new(?writer:go._internal.io.Io_writer.Writer) {
        if (writer != null) this.writer = writer;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "writer", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter }, optional : false }])));
    public var write(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    public function get_write():go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check31 (this.writer ?? throw "null pointer dereference").write;
    public function __copy__() {
        return new T__readForm___localname___writerOnly_5240(writer);
    }
}
