package go._internal.internal.poll;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
var closeFunc : go.GoInt -> go.Error = go._internal.syscall.Syscall_close.close;
