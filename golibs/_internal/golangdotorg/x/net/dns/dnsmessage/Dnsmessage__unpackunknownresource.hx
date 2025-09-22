package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function _unpackUnknownResource(_recordType:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_type_.Type_, _msg:go.Slice<go.GoUInt8>, _off:go.GoInt, _length:go.GoUInt16):{ var _0 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_unknownresource.UnknownResource; var _1 : go.Error; } {
        var _parsed = ({ type : _recordType, data : (new go.Slice<go.GoUInt8>((_length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>) } : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_unknownresource.UnknownResource);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2690"
        {
            var __tmp__ = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage__unpackbytes._unpackBytes(_msg, _off, _parsed.data), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2691"
                return { _0 : (new _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_unknownresource.UnknownResource() : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_unknownresource.UnknownResource), _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L2693"
        return { _0 : _parsed?.__copy__(), _1 : (null : go.Error) };
    }
