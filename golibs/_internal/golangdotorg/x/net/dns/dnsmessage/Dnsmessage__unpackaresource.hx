package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _unpackAResource(_msg:go.Slice<go.GoUInt8>, _off:go.GoInt):{ var _0 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aresource.AResource; var _1 : go.Error; } {
        var _a:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(4, 4).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2554"
        {
            var __tmp__ = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__unpackbytes._unpackBytes(_msg, _off, (_a.__slice__(0) : go.Slice<go.GoUInt8>)), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2555"
                return { _0 : (new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aresource.AResource() : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aresource.AResource), _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2557"
        return { _0 : (new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aresource.AResource(_a?.__copy__()) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_aresource.AResource), _1 : (null : go.Error) };
    }
