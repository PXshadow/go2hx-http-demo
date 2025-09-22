package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
@:keep @:follow @:using(go._internal.bytes.Bytes_buffer_static_extension.Buffer_static_extension) @:using(go._internal.bytes.Bytes_bufferpointer_static_extension.BufferPointer_static_extension) typedef BufferPointer = go.Pointer<go._internal.bytes.Bytes_buffer.Buffer>;
