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
function _sendFile(_c:go.Ref<go._internal.net.Net_t_netfd.T_netFD>, _r:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; var _2 : Bool; } {
        var _n = (0 : go.GoInt64), _err = (null : go.Error), _handled = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/sendfile_stub.go#L12"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; var _2 : Bool; } = { _0 : (0i64 : go.GoInt64), _1 : (null : go.Error), _2 : false };
            _n = __tmp__._0;
            _err = __tmp__._1;
            _handled = __tmp__._2;
            __tmp__;
        };
    }
