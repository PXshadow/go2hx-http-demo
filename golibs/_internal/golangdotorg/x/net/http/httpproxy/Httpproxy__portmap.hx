package _internal.golangdotorg.x.net.http.httpproxy;
import go._internal.os.Os;
import go._internal.net.url.Url;
import go._internal.fmt.Fmt;
import go._internal.net.Net;
import go._internal.strings.Strings;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.errors.Errors;
var _portMap : go.GoMap<go.GoString, go.GoString> = ({
        final x = new go.GoMap.GoStringMap<go.GoString>();
        x.__defaultValue__ = () -> ("" : go.GoString);
        x.set(("http" : go.GoString), ("80" : go.GoString));
x.set(("https" : go.GoString), ("443" : go.GoString));
x.set(("socks5" : go.GoString), ("1080" : go.GoString));
        x;
    } : go.GoMap<go.GoString, go.GoString>);
