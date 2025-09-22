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
function _parsePort(_service:go.GoString):{ var _0 : go.GoInt; var _1 : Bool; } {
        var _port = (0 : go.GoInt), _needsLookup = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/port.go#L16"
        if (_service == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/port.go#L19"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (0 : go.GoInt), _1 : false };
                _port = __tmp__._0;
                _needsLookup = __tmp__._1;
                __tmp__;
            };
        };
        {};
        var _neg = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/port.go#L26"
        if (_service[(0 : go.GoInt)] == ((43 : go.GoUInt8))) {
            _service = (_service.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        } else if (_service[(0 : go.GoInt)] == ((45 : go.GoUInt8))) {
            _neg = true;
            _service = (_service.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        };
        var _n:go.GoUInt32 = (0 : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/port.go#L33"
        if (_service != null) for (__3 => _d in _service) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/port.go#L34"
            if ((((48 : go.GoInt32) <= _d : Bool) && (_d <= (57 : go.GoInt32) : Bool) : Bool)) {
                _d = (_d - ((48 : go.GoInt32)) : go.GoInt32);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/port.go#L37"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : (0 : go.GoInt), _1 : true };
                    _port = __tmp__._0;
                    _needsLookup = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/port.go#L39"
            if ((_n >= (1073741824u32 : go.GoUInt32) : Bool)) {
                _n = (-1u32 : go.GoUInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/port.go#L41"
                break;
            };
            _n = (_n * ((10u32 : go.GoUInt32)) : go.GoUInt32);
            var _nn = (_n + (_d : go.GoUInt32) : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/port.go#L45"
            if (((_nn < _n : Bool) || (_nn > (-1u32 : go.GoUInt32) : Bool) : Bool)) {
                _n = (-1u32 : go.GoUInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/port.go#L47"
                break;
            };
            _n = _nn;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/port.go#L51"
        if ((!_neg && (_n >= (1073741824u32 : go.GoUInt32) : Bool) : Bool)) {
            _port = ((1073741823u32 : go.GoUInt32) : go.GoInt);
        } else if ((_neg && (_n > (1073741824u32 : go.GoUInt32) : Bool) : Bool)) {
            _port = ((1073741824u32 : go.GoUInt32) : go.GoInt);
        } else {
            _port = (_n : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/port.go#L58"
        if (_neg) {
            _port = -_port;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/port.go#L61"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : Bool; } = { _0 : _port, _1 : false };
            _port = __tmp__._0;
            _needsLookup = __tmp__._1;
            __tmp__;
        };
    }
