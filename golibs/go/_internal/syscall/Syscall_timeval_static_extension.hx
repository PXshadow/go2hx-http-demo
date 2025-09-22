package go._internal.syscall;
@:keep @:allow(go._internal.syscall.Syscall.Timeval_asInterface) class Timeval_static_extension {
    @:keep
    @:tdfield
    static public function nano( _tv:go.Ref<go._internal.syscall.Syscall_timeval.Timeval>):go.GoInt64 throw "Timeval:syscall.nano is not yet implemented";
    @:keep
    @:tdfield
    static public function unix( _tv:go.Ref<go._internal.syscall.Syscall_timeval.Timeval>):{ var _0 : go.GoInt64; var _1 : go.GoInt64; } throw "Timeval:syscall.unix is not yet implemented";
}
