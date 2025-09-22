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
function _parseCriteria(_x:go.GoString):{ var _0 : go.Slice<go._internal.net.Net_t_nsscriterion.T_nssCriterion>; var _1 : go.Error; } {
        var _c = (null : go.Slice<go._internal.net.Net_t_nsscriterion.T_nssCriterion>), _err = (null : go.Error);
        _err = go._internal.net.Net__foreachfield._foreachField(_x?.__copy__(), function(_f:go.GoString):go.Error {
            var _not = (false : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L225"
            if ((((_f.length) > (0 : go.GoInt) : Bool) && (_f[(0 : go.GoInt)] == (33 : go.GoUInt8)) : Bool)) {
                _not = true;
                _f = (_f.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L229"
            if (((_f.length) < (3 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L230"
                return go._internal.errors.Errors_new_.new_(("criterion too short" : go.GoString));
            };
            var _eq = (go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_f?.__copy__(), (61 : go.GoUInt8)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L233"
            if (_eq == ((-1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L234"
                return go._internal.errors.Errors_new_.new_(("criterion lacks equal sign" : go.GoString));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L236"
            if (go._internal.net.Net__hasuppercase._hasUpperCase(_f?.__copy__())) {
                var _lower = (_f : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L238"
                go._internal.net.Net__lowerasciibytes._lowerASCIIBytes(_lower);
                _f = (_lower : go.GoString)?.__copy__();
            };
            _c = (_c.__append__(({ _negate : _not, _status : (_f.__slice__(0, _eq) : go.GoString)?.__copy__(), _action : (_f.__slice__((_eq + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__() } : go._internal.net.Net_t_nsscriterion.T_nssCriterion)) : go.Slice<go._internal.net.Net_t_nsscriterion.T_nssCriterion>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L246"
            return (null : go.Error);
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/nss.go#L248"
        return { _0 : _c, _1 : _err };
    }
