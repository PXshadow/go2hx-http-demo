package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
@:structInit @:using(go._internal.net.textproto.Textproto_reader_static_extension.Reader_static_extension) @:using(go._internal.net.textproto.Textproto_reader_static_extension.Reader_static_extension) class Reader {
    public var r : go.Ref<go._internal.bufio.Bufio_reader.Reader> = (null : go.Ref<go._internal.bufio.Bufio_reader.Reader>);
    public var _dot : go.Ref<go._internal.net.textproto.Textproto_t_dotreader.T_dotReader> = (null : go.Ref<go._internal.net.textproto.Textproto_t_dotreader.T_dotReader>);
    public var _buf : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?r:go.Ref<go._internal.bufio.Bufio_reader.Reader>, ?_dot:go.Ref<go._internal.net.textproto.Textproto_t_dotreader.T_dotReader>, ?_buf:go.Slice<go.GoUInt8>) {
        if (r != null) this.r = r;
        if (_dot != null) this._dot = _dot;
        if (_buf != null) this._buf = _buf;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "r", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader }) }, optional : false }, { name : "_dot", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_t_dotreaderdott_dotreader.__type__godot_internaldotnetdottextprotodotTextproto_t_dotreaderdotT_dotReader }) }, optional : false }, { name : "_buf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new Reader(r, _dot, _buf);
    }
}
