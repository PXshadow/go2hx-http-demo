package go._internal.os;
@:keep @:allow(go._internal.os.Os.SyscallError_asInterface) class SyscallError_static_extension {
    @:keep
    @:tdfield
    static public function timeout( _e:go.Ref<go._internal.os.Os_syscallerror.SyscallError>):Bool throw "SyscallError:os.timeout is not yet implemented";
    @:keep
    @:tdfield
    static public function unwrap( _e:go.Ref<go._internal.os.Os_syscallerror.SyscallError>):go.Error throw "SyscallError:os.unwrap is not yet implemented";
    @:keep
    @:tdfield
    static public function error( _e:go.Ref<go._internal.os.Os_syscallerror.SyscallError>):go.GoString throw "SyscallError:os.error is not yet implemented";
}
