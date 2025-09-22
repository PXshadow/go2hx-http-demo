package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
@:structInit @:using(go._internal.net.textproto.Textproto_writer_static_extension.Writer_static_extension) @:using(go._internal.net.textproto.Textproto_writer_static_extension.Writer_static_extension) class Writer {
    public var w : go.Ref<go._internal.bufio.Bufio_writer.Writer> = (null : go.Ref<go._internal.bufio.Bufio_writer.Writer>);
    public var _dot : go.Ref<go._internal.net.textproto.Textproto_t_dotwriter.T_dotWriter> = (null : go.Ref<go._internal.net.textproto.Textproto_t_dotwriter.T_dotWriter>);
    public function new(?w:go.Ref<go._internal.bufio.Bufio_writer.Writer>, ?_dot:go.Ref<go._internal.net.textproto.Textproto_t_dotwriter.T_dotWriter>) {
        if (w != null) this.w = w;
        if (_dot != null) this._dot = _dot;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "w", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter }) }, optional : false }, { name : "_dot", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_t_dotwriterdott_dotwriter.__type__godot_internaldotnetdottextprotodotTextproto_t_dotwriterdotT_dotWriter }) }, optional : false }])));
    public function __copy__() {
        return new Writer(w, _dot);
    }
}
