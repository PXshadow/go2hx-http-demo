package go._internal.syscall;
@:keep @:allow(go._internal.syscall.Syscall.Errno_asInterface) class Errno_static_extension {
    @:keep
    @:tdfield
    static public function timeout( _e:go._internal.syscall.Syscall_errno.Errno):Bool throw "Errno:syscall.timeout is not yet implemented";
    @:keep
    @:tdfield
    static public function temporary( _e:go._internal.syscall.Syscall_errno.Errno):Bool throw "Errno:syscall.temporary is not yet implemented";
    @:keep
    @:tdfield
    static public function is_( _e:go._internal.syscall.Syscall_errno.Errno, _target:go.Error):Bool throw "Errno:syscall.is_ is not yet implemented";
    @:keep
    @:tdfield
    static public function error( _e:go._internal.syscall.Syscall_errno.Errno):go.GoString throw "Errno:syscall.error is not yet implemented";
}
