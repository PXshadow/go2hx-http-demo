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
@:using(go._internal.net.Net_haxelistener_static_extension.HaxeListener_static_extension) @:using(go._internal.net.Net_haxelistener_static_extension.HaxeListener_static_extension) class HaxeListener {
    @:local
    private var _socket = #if sys {
        (null : sys.net.Socket);
    } #else null #end;
    @:local
    private var _addr = null;
    @:local
    private var _closed = false;
    public function new(addr, socket) {
        this._addr = addr;
        this._socket = socket;
    }
    public dynamic function accept():{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } {
        #if sys {
            if (_closed) return { _0 : null, _1 : go._internal.net.Net_errclosed.errClosed };
            final s = _socket.accept();
            if (_closed) return { _0 : null, _1 : go._internal.net.Net_errclosed.errClosed };
            return { _0 : new go._internal.net.Net_haxeconn.HaxeConn(this._addr, s), _1 : null };
        } #else null #end;
        return { _0 : null, _1 : null };
    }
    public dynamic function close():go.Error {
        if (_closed) return go._internal.net.Net_errclosed.errClosed;
        #if sys {
            _socket.close();
        } #else null #end;
        _closed = true;
        return null;
    }
    public dynamic function addr():go._internal.net.Net_addr.Addr {
        return this._addr;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(invalidType));
}
