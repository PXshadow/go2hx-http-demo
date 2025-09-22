package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
@:structInit @:using(go._internal.net.textproto.Textproto_t_dotreader_static_extension.T_dotReader_static_extension) @:using(go._internal.net.textproto.Textproto_t_dotreader_static_extension.T_dotReader_static_extension) class T_dotReader {
    public var _r : go.Ref<go._internal.net.textproto.Textproto_reader.Reader> = (null : go.Ref<go._internal.net.textproto.Textproto_reader.Reader>);
    public var _state : go.GoInt = 0;
    public function new(?_r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader>, ?_state:go.GoInt) {
        if (_r != null) this._r = _r;
        if (_state != null) this._state = _state;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_r", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_readerdotreader.__type__godot_internaldotnetdottextprotodotTextproto_readerdotReader }) }, optional : false }, { name : "_state", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new T_dotReader(_r, _state);
    }
}
