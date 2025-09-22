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
function _isDomainName(_s:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L77"
        if (_s == (("." : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L78"
            return true;
        };
        var _l = (_s.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L90"
        if (((_l == ((0 : go.GoInt)) || (_l > (254 : go.GoInt) : Bool) : Bool) || (_l == ((254 : go.GoInt)) && _s[(_l - (1 : go.GoInt) : go.GoInt)] != ((46 : go.GoUInt8)) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L91"
            return false;
        };
        var _last = ((46 : go.GoUInt8) : go.GoUInt8);
        var _nonNumeric = (false : Bool);
        var _partlen = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L97"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (_s.length) : Bool)) {
                var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L99"
                if ((((((97 : go.GoUInt8) <= _c : Bool) && (_c <= (122 : go.GoUInt8) : Bool) : Bool) || (((65 : go.GoUInt8) <= _c : Bool) && (_c <= (90 : go.GoUInt8) : Bool) : Bool) : Bool) || (_c == (95 : go.GoUInt8)) : Bool)) {
                    _nonNumeric = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L104"
                    _partlen++;
                } else if ((((48 : go.GoUInt8) <= _c : Bool) && (_c <= (57 : go.GoUInt8) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L107"
                    _partlen++;
                } else if (_c == ((45 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L110"
                    if (_last == ((46 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L111"
                        return false;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L113"
                    _partlen++;
                    _nonNumeric = true;
                } else if (_c == ((46 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L117"
                    if (((_last == (46 : go.GoUInt8)) || (_last == (45 : go.GoUInt8)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L118"
                        return false;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L120"
                    if (((_partlen > (63 : go.GoInt) : Bool) || (_partlen == (0 : go.GoInt)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L121"
                        return false;
                    };
                    _partlen = (0 : go.GoInt);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L101"
                    return false;
                };
_last = _c;
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L127"
        if (((_last == (45 : go.GoUInt8)) || (_partlen > (63 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L128"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dnsclient.go#L131"
        return _nonNumeric;
    }
