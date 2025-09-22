package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function newBuilder(_buf:go.Slice<go.GoUInt8>, _h:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_header.Header):_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_builder.Builder {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1230"
        if (_buf == null) {
            _buf = (new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (512 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>);
        };
        var _b = ({ _msg : _buf, _start : (_buf.length) } : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_builder.Builder);
        {
            var __tmp__ = _h._pack();
            _b._header._id = @:tmpset0 __tmp__._0;
            _b._header._bits = @:tmpset0 __tmp__._1;
        };
        var _hb:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(12, 12).__setNumber32__();
        _b._msg = (_b._msg.__append__(...((_hb.__slice__(0) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        _b._section = (1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_t_section.T_section);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1238"
        return _b?.__copy__();
    }
