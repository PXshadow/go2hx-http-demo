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
@:structInit @:using(go._internal.mime.multipart.Multipart_writer_static_extension.Writer_static_extension) @:using(go._internal.mime.multipart.Multipart_writer_static_extension.Writer_static_extension) class Writer {
    public var _w : go._internal.io.Io_writer.Writer = (null : go._internal.io.Io_writer.Writer);
    public var _boundary : go.GoString = "";
    public var _lastpart : go.Ref<go._internal.mime.multipart.Multipart_t_part.T_part> = (null : go.Ref<go._internal.mime.multipart.Multipart_t_part.T_part>);
    public function new(?_w:go._internal.io.Io_writer.Writer, ?_boundary:go.GoString, ?_lastpart:go.Ref<go._internal.mime.multipart.Multipart_t_part.T_part>) {
        if (_w != null) this._w = _w;
        if (_boundary != null) this._boundary = _boundary;
        if (_lastpart != null) this._lastpart = _lastpart;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_w", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter }, optional : false }, { name : "_boundary", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_lastpart", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_t_partdott_part.__type__godot_internaldotmimedotmultipartdotMultipart_t_partdotT_part }) }, optional : false }])));
    public function __copy__() {
        return new Writer(_w, _boundary, _lastpart);
    }
}
