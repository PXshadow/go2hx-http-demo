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
@:structInit @:using(go._internal.mime.multipart.Multipart_t_sectionreadcloser_static_extension.T_sectionReadCloser_static_extension) @:using(go._internal.mime.multipart.Multipart_t_sectionreadcloser_static_extension.T_sectionReadCloser_static_extension) class T_sectionReadCloser {
    @:embedded
    public var sectionReader : go.Ref<go._internal.io.Io_sectionreader.SectionReader> = (null : go.Ref<go._internal.io.Io_sectionreader.SectionReader>);
    @:embedded
    public var closer : go._internal.io.Io_closer.Closer = (null : go._internal.io.Io_closer.Closer);
    public function new(?sectionReader:go.Ref<go._internal.io.Io_sectionreader.SectionReader>, ?closer:go._internal.io.Io_closer.Closer) {
        if (sectionReader != null) this.sectionReader = sectionReader;
        if (closer != null) this.closer = closer;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "sectionReader", embedded : true, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_sectionreaderdotsectionreader.__type__godot_internaldotiodotIo_sectionreaderdotSectionReader }) }, optional : false }, { name : "closer", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_closerdotcloser.__type__godot_internaldotiodotIo_closerdotCloser }, optional : false }])));
    public var read(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_read():go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this.sectionReader.read;
    public var readAt(get, never) : (go.Slice<go.GoUInt8>, go.GoInt64) -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_readAt():(go.Slice<go.GoUInt8>, go.GoInt64) -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check32 this.sectionReader.readAt;
    public var seek(get, never) : (go.GoInt64, go.GoInt) -> { var _0 : go.GoInt64; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_seek():(go.GoInt64, go.GoInt) -> { var _0 : go.GoInt64; var _1 : go.Error; } return @:check32 this.sectionReader.seek;
    public var size(get, never) : () -> go.GoInt64;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_size():() -> go.GoInt64 return @:check32 this.sectionReader.size;
    public function __copy__() {
        return new T_sectionReadCloser(sectionReader, closer);
    }
}
