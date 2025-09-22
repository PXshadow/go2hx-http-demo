package go._internal.internal.poll;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
@:structInit @:using(go._internal.internal.poll.Poll_sysfile_static_extension.SysFile_static_extension) @:using(go._internal.internal.poll.Poll_sysfile_static_extension.SysFile_static_extension) class SysFile {
    public var _iovecs : go.Ref<go.Slice<go._internal.syscall.Syscall_iovec.Iovec>> = (null : go.Ref<go.Slice<go._internal.syscall.Syscall_iovec.Iovec>>);
    public function new(?_iovecs:go.Ref<go.Slice<go._internal.syscall.Syscall_iovec.Iovec>>) {
        if (_iovecs != null) this._iovecs = _iovecs;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_iovecs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_iovecdotiovec.__type__godot_internaldotsyscalldotSyscall_iovecdotIovec }) }) }, optional : false }])));
    public function __copy__() {
        return new SysFile(_iovecs);
    }
}
