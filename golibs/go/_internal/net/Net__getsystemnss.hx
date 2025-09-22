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
function _getSystemNSS():go.Ref<go._internal.net.Net_t_nssconf.T_nssConf> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L34"
        go._internal.net.Net__nssconfig._nssConfig._tryUpdate();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L35"
        go._internal.net.Net__nssconfig._nssConfig._mu.lock();
        var _conf = go._internal.net.Net__nssconfig._nssConfig._nssConf;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L37"
        go._internal.net.Net__nssconfig._nssConfig._mu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L38"
        return _conf;
    }
