package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _unpackPTRResource(_msg:go.Slice<go.GoUInt8>, _off:go.GoInt):{ var _0 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_ptrresource.PTRResource; var _1 : go.Error; } {
        var _ptr:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name = ({} : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2337"
        {
            var __tmp__ = _ptr._unpack(_msg, _off), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2338"
                return { _0 : (new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_ptrresource.PTRResource() : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_ptrresource.PTRResource), _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2340"
        return { _0 : (new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_ptrresource.PTRResource(_ptr?.__copy__()) : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_ptrresource.PTRResource), _1 : (null : go.Error) };
    }
