package go._internal.internal.poll;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
var acceptFunc : go.GoInt -> { var _0 : go.GoInt; var _1 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _2 : go.Error; } = go._internal.syscall.Syscall_accept.accept;
