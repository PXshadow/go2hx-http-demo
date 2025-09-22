package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
function dial(_network:go.GoString, _addr:go.GoString):{ var _0 : go.Ref<go._internal.net.textproto.Textproto_conn.Conn>; var _1 : go.Error; } {
        var __tmp__ = go._internal.net.Net_dial.dial(_network?.__copy__(), _addr?.__copy__()), _c:go._internal.net.Net_conn.Conn = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/textproto.go#L82"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/textproto.go#L83"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/textproto.go#L85"
        return { _0 : go._internal.net.textproto.Textproto_newconn.newConn(_c), _1 : (null : go.Error) };
    }
