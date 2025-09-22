package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function newReader(_b:go.Slice<go.GoUInt8>):go.Ref<go._internal.bytes.Bytes_reader.Reader> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/reader.go#L159"
        return (go.Go.setRef((new go._internal.bytes.Bytes_reader.Reader(_b, (0i64 : go.GoInt64), (-1 : go.GoInt)) : go._internal.bytes.Bytes_reader.Reader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_readerdotreader.__type__godot_internaldotbytesdotBytes_readerdotReader })) : go.Ref<go._internal.bytes.Bytes_reader.Reader>);
    }
