package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
@:keep @:allow(go._internal.net.textproto.Textproto.ProtocolError_asInterface) class ProtocolError_static_extension {
    @:keep
    @:tdfield
    static public function error( _p:go._internal.net.textproto.Textproto_protocolerror.ProtocolError):go.GoString {
        @:recv var _p:go._internal.net.textproto.Textproto_protocolerror.ProtocolError = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/textproto.go#L49"
        return (_p : go.GoString)?.__copy__();
    }
}
