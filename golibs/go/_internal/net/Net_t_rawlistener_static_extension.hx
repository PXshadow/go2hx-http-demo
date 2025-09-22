package go._internal.net;
import go._internal.net.netip.Netip;
import go._internal.internal.godebug.Godebug;
import go._internal.os.Os;
import go._internal.syscall.Syscall;
import go._internal.errors.Errors;
import go._internal.time.Time;
import go._internal.internal.poll.Poll;
import go._internal.sort.Sort;
import go._internal.context.Context;
import go._internal.internal.itoa.Itoa;
import go._internal.internal.bytealg.Bytealg;
import go._internal.io.fs.Fs;
import go._internal.io.Io;
import go._internal.sync.atomic_.Atomic_;
import _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage;
import go._internal.runtime.Runtime;
@:keep @:allow(go._internal.net.Net.T_rawListener_asInterface) class T_rawListener_static_extension {
    @:keep
    @:tdfield
    static public function write( _l:go.Ref<go._internal.net.Net_t_rawlistener.T_rawListener>, _0:go.GoUIntptr -> Bool):go.Error {
        @:recv var _l:go.Ref<go._internal.net.Net_t_rawlistener.T_rawListener> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L91"
        return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
    }
    @:keep
    @:tdfield
    static public function read( _l:go.Ref<go._internal.net.Net_t_rawlistener.T_rawListener>, _0:go.GoUIntptr -> Bool):go.Error {
        @:recv var _l:go.Ref<go._internal.net.Net_t_rawlistener.T_rawListener> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L87"
        return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _ok( __self__:go._internal.net.Net_t_rawlistener.T_rawListener):Bool return @:_5 __self__._ok();
    @:embedded
    @:embeddededffieldsffun
    public static function pollFD( __self__:go._internal.net.Net_t_rawlistener.T_rawListener):go.Ref<go._internal.internal.poll.Poll_fd.FD> return @:_5 __self__.pollFD();
    @:embedded
    @:embeddededffieldsffun
    public static function control( __self__:go._internal.net.Net_t_rawlistener.T_rawListener, _0:go.GoUIntptr -> Void):go.Error return @:_5 __self__.control(_0);
}
