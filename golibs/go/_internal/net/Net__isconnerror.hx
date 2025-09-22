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
function _isConnError(_err:go.Error):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/error_unix.go#L12"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) : go._internal.syscall.Syscall_errno.Errno), _1 : true };
            } catch(__exception__) {
                { _0 : (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno), _1 : false };
            }, _se = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/error_unix.go#L13"
                return ((_se == (new go.GoUIntptr(104) : go._internal.syscall.Syscall_errno.Errno)) || (_se == (new go.GoUIntptr(103) : go._internal.syscall.Syscall_errno.Errno)) : Bool);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/error_unix.go#L15"
        return false;
    }
