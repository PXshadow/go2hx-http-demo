package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
function newConn(_conn:go._internal.io.Io_readwritecloser.ReadWriteCloser):go.Ref<go._internal.net.textproto.Textproto_conn.Conn> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/textproto.go#L66"
        return (go.Go.setRef(({ reader : ({ r : go._internal.bufio.Bufio_newreader.newReader(_conn) } : go._internal.net.textproto.Textproto_reader.Reader), writer : ({ w : go._internal.bufio.Bufio_newwriter.newWriter(_conn) } : go._internal.net.textproto.Textproto_writer.Writer), _conn : _conn } : go._internal.net.textproto.Textproto_conn.Conn), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_conndotconn.__type__godot_internaldotnetdottextprotodotTextproto_conndotConn })) : go.Ref<go._internal.net.textproto.Textproto_conn.Conn>);
    }
