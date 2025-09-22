package go.internal.syscall.unix;
/**
    * UTIME_OMIT is the sentinel value to indicate that a time value should not
    * be changed. It is useful for example to indicate for example with UtimesNano
    * to avoid changing AccessTime or ModifiedTime.
    * Its value must match syscall/fs_js.go
    
    
**/
var uTIME_OMIT : go.GoUInt64 = -2i64;
class Unix {
    /**
        
        * @see https://pkg.go.dev/internal/syscall/unix/#Fcntl
    **/
    static public inline function fcntl(_fd:go.GoInt, _cmd:go.GoInt, _arg:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.internal.syscall.unix.Unix_fcntl.fcntl(_fd, _cmd, _arg);
    /**
        
        * @see https://pkg.go.dev/internal/syscall/unix/#KernelVersion
    **/
    static public inline function kernelVersion():{ var _0 : go.GoInt; var _1 : go.GoInt; } return go._internal.internal.syscall.unix.Unix_kernelversion.kernelVersion();
    /**
        
        * @see https://pkg.go.dev/internal/syscall/unix/#RecvfromInet4
    **/
    static public inline function recvfromInet4(_fd:go.GoInt, _p:go.Slice<go.GoUInt8>, _flags:go.GoInt, _from:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.internal.syscall.unix.Unix_recvfrominet4.recvfromInet4(_fd, _p, _flags, _from);
    /**
        
        * @see https://pkg.go.dev/internal/syscall/unix/#RecvfromInet6
    **/
    static public inline function recvfromInet6(_fd:go.GoInt, _p:go.Slice<go.GoUInt8>, _flags:go.GoInt, _from:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.internal.syscall.unix.Unix_recvfrominet6.recvfromInet6(_fd, _p, _flags, _from);
    /**
        
        * @see https://pkg.go.dev/internal/syscall/unix/#SendtoInet4
    **/
    static public inline function sendtoInet4(_fd:go.GoInt, _p:go.Slice<go.GoUInt8>, _flags:go.GoInt, _to:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):go.Error return go._internal.internal.syscall.unix.Unix_sendtoinet4.sendtoInet4(_fd, _p, _flags, _to);
    /**
        
        * @see https://pkg.go.dev/internal/syscall/unix/#SendtoInet6
    **/
    static public inline function sendtoInet6(_fd:go.GoInt, _p:go.Slice<go.GoUInt8>, _flags:go.GoInt, _to:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):go.Error return go._internal.internal.syscall.unix.Unix_sendtoinet6.sendtoInet6(_fd, _p, _flags, _to);
    /**
        
        * @see https://pkg.go.dev/internal/syscall/unix/#SendmsgNInet4
    **/
    static public inline function sendmsgNInet4(_fd:go.GoInt, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _to:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>, _flags:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.internal.syscall.unix.Unix_sendmsgninet4.sendmsgNInet4(_fd, _p, _oob, _to, _flags);
    /**
        
        * @see https://pkg.go.dev/internal/syscall/unix/#SendmsgNInet6
    **/
    static public inline function sendmsgNInet6(_fd:go.GoInt, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _to:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>, _flags:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.internal.syscall.unix.Unix_sendmsgninet6.sendmsgNInet6(_fd, _p, _oob, _to, _flags);
    /**
        
        * @see https://pkg.go.dev/internal/syscall/unix/#RecvmsgInet4
    **/
    static public inline function recvmsgInet4(_fd:go.GoInt, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _flags:go.GoInt, _from:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } return go._internal.internal.syscall.unix.Unix_recvmsginet4.recvmsgInet4(_fd, _p, _oob, _flags, _from);
    /**
        
        * @see https://pkg.go.dev/internal/syscall/unix/#RecvmsgInet6
    **/
    static public inline function recvmsgInet6(_fd:go.GoInt, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _flags:go.GoInt, _from:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } return go._internal.internal.syscall.unix.Unix_recvmsginet6.recvmsgInet6(_fd, _p, _oob, _flags, _from);
    /**
        
        * @see https://pkg.go.dev/internal/syscall/unix/#IsNonblock
    **/
    static public inline function isNonblock(_fd:go.GoInt):{ var _0 : Bool; var _1 : go.Error; } return go._internal.internal.syscall.unix.Unix_isnonblock.isNonblock(_fd);
    /**
        
        * @see https://pkg.go.dev/internal/syscall/unix/#HasNonblockFlag
    **/
    static public inline function hasNonblockFlag(_flag:go.GoInt):Bool return go._internal.internal.syscall.unix.Unix_hasnonblockflag.hasNonblockFlag(_flag);
}
