package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
@:named @:using(go._internal.bufio.Bufio_splitfunc_static_extension.SplitFunc_static_extension) @:using(go._internal.bufio.Bufio_splitfunc_static_extension.SplitFunc_static_extension) typedef SplitFunc = (go.Slice<go.GoUInt8>, Bool) -> { var _0 : go.GoInt; var _1 : go.Slice<go.GoUInt8>; var _2 : go.Error; };
