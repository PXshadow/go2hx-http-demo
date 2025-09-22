package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
class T_sequencer_asInterface {
    @:keep
    public dynamic function end(_id:go.GoUInt):Void @:_0 __self__.value.end(_id);
    @:keep
    public dynamic function start(_id:go.GoUInt):Void @:_0 __self__.value.start(_id);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.textproto.Textproto_t_sequencerpointer.T_sequencerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
