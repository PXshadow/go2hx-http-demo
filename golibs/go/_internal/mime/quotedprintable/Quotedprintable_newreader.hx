package go._internal.mime.quotedprintable;
import go._internal.bufio.Bufio;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
function newReader(_r:go._internal.io.Io_reader.Reader):go.Ref<go._internal.mime.quotedprintable.Quotedprintable_reader.Reader> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L25"
        return (go.Go.setRef(({ _br : go._internal.bufio.Bufio_newreader.newReader(_r) } : go._internal.mime.quotedprintable.Quotedprintable_reader.Reader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotquotedprintabledotquotedprintable_readerdotreader.__type__godot_internaldotmimedotquotedprintabledotQuotedprintable_readerdotReader })) : go.Ref<go._internal.mime.quotedprintable.Quotedprintable_reader.Reader>);
    }
