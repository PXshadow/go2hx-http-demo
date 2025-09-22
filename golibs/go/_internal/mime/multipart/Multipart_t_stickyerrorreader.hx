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
@:structInit @:using(go._internal.mime.multipart.Multipart_t_stickyerrorreader_static_extension.T_stickyErrorReader_static_extension) @:using(go._internal.mime.multipart.Multipart_t_stickyerrorreader_static_extension.T_stickyErrorReader_static_extension) class T_stickyErrorReader {
    public var _r : go._internal.io.Io_reader.Reader = (null : go._internal.io.Io_reader.Reader);
    public var _err : go.Error = (null : go.Error);
    public function new(?_r:go._internal.io.Io_reader.Reader, ?_err:go.Error) {
        if (_r != null) this._r = _r;
        if (_err != null) this._err = _err;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_r", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader }, optional : false }, { name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new T_stickyErrorReader(_r, _err);
    }
}
