package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
var _errOverflow : go.Error = go._internal.errors.Errors_new_.new_(("binary: varint overflows a 64-bit integer" : go.GoString));
