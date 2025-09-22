package go._internal.net.http.internal;
import go._internal.errors.Errors;
import go._internal.bufio.Bufio;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.fmt.Fmt;
var errLineTooLong : go.Error = go._internal.errors.Errors_new_.new_(("header line too long" : go.GoString));
