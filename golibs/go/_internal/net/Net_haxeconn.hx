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
@:using(go._internal.net.Net_haxeconn_static_extension.HaxeConn_static_extension) @:using(go._internal.net.Net_haxeconn_static_extension.HaxeConn_static_extension) class HaxeConn {
    @:local
    private var _socket = #if sys {
        (null : sys.net.Socket);
    } #else null #end;
    @:local
    private var _addr = null;
    @:local
    private var _closed = false;
    public function new(addr, socket) {
        this._socket = socket;
        this._addr = addr;
    }
    public dynamic function read(_b:go.Slice<go.GoByte>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        #if sys {
            final b = _b.toBytes();
            var i = 0;
            try {
                i = @:privateAccess _socket.input.readBytes(b, 0, b.length);
            } catch(_) {
                return { _0 : 0, _1 : go._internal.io.Io_eof.eOF };
            };
            final data = b.getData();
            for (pos in 0 ... i) {
                (_b : go.GoArray.GoArrayData<go.GoByte>).vector[pos] = haxe.io.Bytes.fastGet(data, pos);
            };
            return { _0 : i, _1 : null };
        } #else null #end;
        return { _0 : 0, _1 : null };
    }
    public dynamic function write(_b:go.Slice<go.GoByte>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        #if sys {
            final b = _b.toBytes();
            final i = _socket.output.writeBytes(b, 0, b.length);
            @:privateAccess _b.__bytes__ = b;
            return { _0 : i, _1 : null };
        } #else null #end;
        return { _0 : 0, _1 : null };
    }
    public dynamic function close():go.Error {
        if (_closed) return go._internal.net.Net_errclosed.errClosed;
        #if sys {
            _socket.close();
        } #else null #end;
        _closed = true;
        return null;
    }
    public dynamic function localAddr():go._internal.net.Net_addr.Addr {
        if (_closed) return null;
        if (_socket == null) return null;
        final obj = _socket.host();
        final addr = new go._internal.net.Net_haxeaddr.HaxeAddr(@:privateAccess _addr._network, obj.host.toString(), obj.port);
        return addr;
    }
    public dynamic function remoteAddr():go._internal.net.Net_addr.Addr {
        if (_closed) return null;
        if (_socket == null) return null;
        final obj = _socket.peer();
        final addr = new go._internal.net.Net_haxeaddr.HaxeAddr(@:privateAccess _addr._network, obj.host.toString(), obj.port);
        return addr;
    }
    public dynamic function setDeadline(t:go._internal.time.Time_time.Time):go.Error {
        return null;
    }
    public dynamic function setReadDeadline(t:go._internal.time.Time_time.Time):go.Error {
        return null;
    }
    public dynamic function setWriteDeadline(t:go._internal.time.Time_time.Time):go.Error {
        return null;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(invalidType));
}
