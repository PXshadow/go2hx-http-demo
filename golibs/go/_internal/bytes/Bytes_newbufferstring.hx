package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function newBufferString(_s:go.GoString):go.Ref<go._internal.bytes.Bytes_buffer.Buffer> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/buffer.go#L481"
        return (go.Go.setRef(({ _buf : (_s : go.Slice<go.GoUInt8>) } : go._internal.bytes.Bytes_buffer.Buffer), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>);
    }
