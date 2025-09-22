package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
function newWriter(_w:go.Ref<go._internal.bufio.Bufio_writer.Writer>):go.Ref<go._internal.net.textproto.Textproto_writer.Writer> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/writer.go#L22"
        return (go.Go.setRef(({ w : _w } : go._internal.net.textproto.Textproto_writer.Writer), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_writerdotwriter.__type__godot_internaldotnetdottextprotodotTextproto_writerdotWriter })) : go.Ref<go._internal.net.textproto.Textproto_writer.Writer>);
    }
