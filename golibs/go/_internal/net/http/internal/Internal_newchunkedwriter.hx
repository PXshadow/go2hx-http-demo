package go._internal.net.http.internal;
import go._internal.errors.Errors;
import go._internal.bufio.Bufio;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.fmt.Fmt;
function newChunkedWriter(_w:go._internal.io.Io_writer.Writer):go._internal.io.Io_writecloser.WriteCloser {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L191"
        return go.Go.asInterface((go.Go.setRef((new go._internal.net.http.internal.Internal_t_chunkedwriter.T_chunkedWriter(_w) : go._internal.net.http.internal.Internal_t_chunkedwriter.T_chunkedWriter), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdotinternaldotinternal_t_chunkedwriterdott_chunkedwriter.__type__godot_internaldotnetdothttpdotinternaldotInternal_t_chunkedwriterdotT_chunkedWriter })) : go.Ref<go._internal.net.http.internal.Internal_t_chunkedwriter.T_chunkedWriter>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdotinternaldotinternal_t_chunkedwriterdott_chunkedwriter.__type__godot_internaldotnetdothttpdotinternaldotInternal_t_chunkedwriterdotT_chunkedWriter }));
    }
