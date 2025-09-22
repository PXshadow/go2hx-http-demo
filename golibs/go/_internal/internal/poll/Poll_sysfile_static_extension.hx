package go._internal.internal.poll;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
@:keep @:allow(go._internal.internal.poll.Poll.SysFile_asInterface) class SysFile_static_extension {
    @:keep
    @:tdfield
    static public function _destroy( _s:go.Ref<go._internal.internal.poll.Poll_sysfile.SysFile>, _fd:go.GoInt):go.Error {
        @:recv var _s:go.Ref<go._internal.internal.poll.Poll_sysfile.SysFile> = _s;
        trace("funclit");
        throw "not implemented: _destroy";
    }
    @:keep
    @:tdfield
    static public function _init( _s:go.Ref<go._internal.internal.poll.Poll_sysfile.SysFile>):Void {
        @:recv var _s:go.Ref<go._internal.internal.poll.Poll_sysfile.SysFile> = _s;
    }
}
