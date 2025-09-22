package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
@:structInit @:using(go._internal.net.textproto.Textproto_t_dotwriter_static_extension.T_dotWriter_static_extension) @:using(go._internal.net.textproto.Textproto_t_dotwriter_static_extension.T_dotWriter_static_extension) class T_dotWriter {
    public var _w : go.Ref<go._internal.net.textproto.Textproto_writer.Writer> = (null : go.Ref<go._internal.net.textproto.Textproto_writer.Writer>);
    public var _state : go.GoInt = 0;
    public function new(?_w:go.Ref<go._internal.net.textproto.Textproto_writer.Writer>, ?_state:go.GoInt) {
        if (_w != null) this._w = _w;
        if (_state != null) this._state = _state;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_w", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_writerdotwriter.__type__godot_internaldotnetdottextprotodotTextproto_writerdotWriter }) }, optional : false }, { name : "_state", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new T_dotWriter(_w, _state);
    }
}
