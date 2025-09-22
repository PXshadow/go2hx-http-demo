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
@:structInit @:using(go._internal.mime.multipart.Multipart_t_partreader_static_extension.T_partReader_static_extension) @:using(go._internal.mime.multipart.Multipart_t_partreader_static_extension.T_partReader_static_extension) class T_partReader {
    public var _p : go.Ref<go._internal.mime.multipart.Multipart_part.Part> = (null : go.Ref<go._internal.mime.multipart.Multipart_part.Part>);
    public function new(?_p:go.Ref<go._internal.mime.multipart.Multipart_part.Part>) {
        if (_p != null) this._p = _p;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_p", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_partdotpart.__type__godot_internaldotmimedotmultipartdotMultipart_partdotPart }) }, optional : false }])));
    public function __copy__() {
        return new T_partReader(_p);
    }
}
