package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
function newReader(_r:go.Ref<go._internal.bufio.Bufio_reader.Reader>):go.Ref<go._internal.net.textproto.Textproto_reader.Reader> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L33"
        return (go.Go.setRef(({ r : _r } : go._internal.net.textproto.Textproto_reader.Reader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_readerdotreader.__type__godot_internaldotnetdottextprotodotTextproto_readerdotReader })) : go.Ref<go._internal.net.textproto.Textproto_reader.Reader>);
    }
