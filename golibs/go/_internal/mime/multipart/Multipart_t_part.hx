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
@:structInit @:using(go._internal.mime.multipart.Multipart_t_part_static_extension.T_part_static_extension) @:using(go._internal.mime.multipart.Multipart_t_part_static_extension.T_part_static_extension) class T_part {
    public var _mw : go.Ref<go._internal.mime.multipart.Multipart_writer.Writer> = (null : go.Ref<go._internal.mime.multipart.Multipart_writer.Writer>);
    public var _closed : Bool = false;
    public var _we : go.Error = (null : go.Error);
    public function new(?_mw:go.Ref<go._internal.mime.multipart.Multipart_writer.Writer>, ?_closed:Bool, ?_we:go.Error) {
        if (_mw != null) this._mw = _mw;
        if (_closed != null) this._closed = _closed;
        if (_we != null) this._we = _we;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_mw", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_writerdotwriter.__type__godot_internaldotmimedotmultipartdotMultipart_writerdotWriter }) }, optional : false }, { name : "_closed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_we", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new T_part(_mw, _closed, _we);
    }
}
