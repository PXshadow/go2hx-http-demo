package go._internal.internal.poll;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
@:structInit @:using(go._internal.internal.poll.Poll_t_polldesc_static_extension.T_pollDesc_static_extension) @:using(go._internal.internal.poll.Poll_t_polldesc_static_extension.T_pollDesc_static_extension) class T_pollDesc {
    public var _fd : go.Ref<go._internal.internal.poll.Poll_fd.FD> = (null : go.Ref<go._internal.internal.poll.Poll_fd.FD>);
    public var _closing : Bool = false;
    public function new(?_fd:go.Ref<go._internal.internal.poll.Poll_fd.FD>, ?_closing:Bool) {
        if (_fd != null) this._fd = _fd;
        if (_closing != null) this._closing = _closing;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_fd", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotpolldotpoll_fddotfd.__type__godot_internaldotinternaldotpolldotPoll_fddotFD }) }, optional : false }, { name : "_closing", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_pollDesc(_fd, _closing);
    }
}
