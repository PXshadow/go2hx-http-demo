package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
function mustNewName(_name:go.GoString):_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name {
        var __tmp__ = _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_newname.newName(_name?.__copy__()), _n:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_name.Name = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1917"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1918"
            throw new go.AnyInterface((("creating name: " : go.GoString) + _err.error()?.__copy__() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/dns/dnsmessage/message.go#L1920"
        return _n?.__copy__();
    }
