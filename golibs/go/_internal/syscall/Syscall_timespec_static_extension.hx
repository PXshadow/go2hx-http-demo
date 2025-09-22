package go._internal.syscall;
@:keep @:allow(go._internal.syscall.Syscall.Timespec_asInterface) class Timespec_static_extension {
    @:keep
    @:tdfield
    static public function nano( _ts:go.Ref<go._internal.syscall.Syscall_timespec.Timespec>):go.GoInt64 throw "Timespec:syscall.nano is not yet implemented";
    @:keep
    @:tdfield
    static public function unix( _ts:go.Ref<go._internal.syscall.Syscall_timespec.Timespec>):{ var _0 : go.GoInt64; var _1 : go.GoInt64; } throw "Timespec:syscall.unix is not yet implemented";
}
