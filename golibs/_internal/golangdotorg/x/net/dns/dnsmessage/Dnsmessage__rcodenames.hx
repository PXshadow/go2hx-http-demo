package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
var _rCodeNames : go.GoMap<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcode.RCode, go.GoString> = ({
        final x = new go.GoMap.GoIntMap<go.GoString>();
        x.__defaultValue__ = () -> ("" : go.GoString);
        x.set((0 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcode.RCode), ("RCodeSuccess" : go.GoString));
x.set((1 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcode.RCode), ("RCodeFormatError" : go.GoString));
x.set((2 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcode.RCode), ("RCodeServerFailure" : go.GoString));
x.set((3 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcode.RCode), ("RCodeNameError" : go.GoString));
x.set((4 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcode.RCode), ("RCodeNotImplemented" : go.GoString));
x.set((5 : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcode.RCode), ("RCodeRefused" : go.GoString));
        x;
    } : go.GoMap<_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcode.RCode, go.GoString>);
