package go._internal.mime.quotedprintable;
import go._internal.bufio.Bufio;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
function newWriter(_w:go._internal.io.Io_writer.Writer):go.Ref<go._internal.mime.quotedprintable.Quotedprintable_writer.Writer> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L25"
        return (go.Go.setRef(({ _w : _w } : go._internal.mime.quotedprintable.Quotedprintable_writer.Writer), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotquotedprintabledotquotedprintable_writerdotwriter.__type__godot_internaldotmimedotquotedprintabledotQuotedprintable_writerdotWriter })) : go.Ref<go._internal.mime.quotedprintable.Quotedprintable_writer.Writer>);
    }
