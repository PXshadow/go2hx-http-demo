package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _unpackClass(_msg:go.Slice<go.GoUInt8>, _off:go.GoInt):{ var _0 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_class_.Class_; var _1 : go.GoInt; var _2 : go.Error; } {
        var __tmp__ = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__unpackuint16._unpackUint16(_msg, _off), _c:go.GoUInt16 = __tmp__._0, _o:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1824"
        return { _0 : (_c : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_class_.Class_), _1 : _o, _2 : _err };
    }
