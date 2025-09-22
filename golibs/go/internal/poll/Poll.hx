package go.internal.poll;
/**
    * ErrNetClosing is returned when a network descriptor is used after
    * it has been closed.
    
    
**/
var errNetClosing(get, set) : go._internal.internal.poll.Poll_t_errnetclosing.T_errNetClosing;
private function get_errNetClosing():go._internal.internal.poll.Poll_t_errnetclosing.T_errNetClosing return go._internal.internal.poll.Poll_errnetclosing.errNetClosing;
private function set_errNetClosing(v:go._internal.internal.poll.Poll_t_errnetclosing.T_errNetClosing):go._internal.internal.poll.Poll_t_errnetclosing.T_errNetClosing {
    go._internal.internal.poll.Poll_errnetclosing.errNetClosing = v;
    return v;
}
/**
    * ErrFileClosing is returned when a file descriptor is used after it
    * has been closed.
    
    
**/
var errFileClosing(get, set) : go.Error;
private function get_errFileClosing():go.Error return go._internal.internal.poll.Poll_errfileclosing.errFileClosing;
private function set_errFileClosing(v:go.Error):go.Error {
    go._internal.internal.poll.Poll_errfileclosing.errFileClosing = v;
    return v;
}
/**
    * ErrNoDeadline is returned when a request is made to set a deadline
    * on a file type that does not use the poller.
    
    
**/
var errNoDeadline(get, set) : go.Error;
private function get_errNoDeadline():go.Error return go._internal.internal.poll.Poll_errnodeadline.errNoDeadline;
private function set_errNoDeadline(v:go.Error):go.Error {
    go._internal.internal.poll.Poll_errnodeadline.errNoDeadline = v;
    return v;
}
/**
    * ErrDeadlineExceeded is returned for an expired deadline.
    * This is exported by the os package as os.ErrDeadlineExceeded.
    
    
**/
var errDeadlineExceeded(get, set) : go.Error;
private function get_errDeadlineExceeded():go.Error return go._internal.internal.poll.Poll_errdeadlineexceeded.errDeadlineExceeded;
private function set_errDeadlineExceeded(v:go.Error):go.Error {
    go._internal.internal.poll.Poll_errdeadlineexceeded.errDeadlineExceeded = v;
    return v;
}
/**
    * ErrNotPollable is returned when the file or socket is not suitable
    * for event notification.
    
    
**/
var errNotPollable(get, set) : go.Error;
private function get_errNotPollable():go.Error return go._internal.internal.poll.Poll_errnotpollable.errNotPollable;
private function set_errNotPollable(v:go.Error):go.Error {
    go._internal.internal.poll.Poll_errnotpollable.errNotPollable = v;
    return v;
}
/**
    * TestHookDidWritev is a hook for testing writev.
    
    
**/
var testHookDidWritev(get, set) : go.GoInt -> Void;
private function get_testHookDidWritev():go.GoInt -> Void return go._internal.internal.poll.Poll_testhookdidwritev.testHookDidWritev;
private function set_testHookDidWritev(v:go.GoInt -> Void):go.GoInt -> Void {
    go._internal.internal.poll.Poll_testhookdidwritev.testHookDidWritev = v;
    return v;
}
/**
    * CloseFunc is used to hook the close call.
    
    
**/
var closeFunc(get, set) : go.GoInt -> go.Error;
private function get_closeFunc():go.GoInt -> go.Error return go._internal.internal.poll.Poll_closefunc.closeFunc;
private function set_closeFunc(v:go.GoInt -> go.Error):go.GoInt -> go.Error {
    go._internal.internal.poll.Poll_closefunc.closeFunc = v;
    return v;
}
/**
    * AcceptFunc is used to hook the accept call.
    
    
**/
var acceptFunc(get, set) : go.GoInt -> go.Tuple.Tuple3<go.GoInt, go._internal.syscall.Syscall_sockaddr.Sockaddr, go.Error>;
private function get_acceptFunc():go.GoInt -> go.Tuple.Tuple3<go.GoInt, go._internal.syscall.Syscall_sockaddr.Sockaddr, go.Error> return go._internal.internal.poll.Poll_acceptfunc.acceptFunc;
private function set_acceptFunc(v:go.GoInt -> go.Tuple.Tuple3<go.GoInt, go._internal.syscall.Syscall_sockaddr.Sockaddr, go.Error>):go.GoInt -> { var _0 : go.GoInt; var _1 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _2 : go.Error; } {
    go._internal.internal.poll.Poll_acceptfunc.acceptFunc = v;
    return v;
}
/**
    * DeadlineExceededError is returned for an expired deadline.
    
    
    * @see https://pkg.go.dev/internal/poll/#DeadlineExceededError
**/
@:eager typedef DeadlineExceededError = go._internal.internal.poll.Poll_deadlineexceedederror.DeadlineExceededError;
/**
    * FD is a file descriptor. The net and os packages use this type as a
    * field of a larger type representing a network connection or OS file.
    
    
    * @see https://pkg.go.dev/internal/poll/#FD
**/
@:eager typedef FD = go._internal.internal.poll.Poll_fd.FD;
/**
    
    
    
    * @see https://pkg.go.dev/internal/poll/#SysFile
**/
@:eager typedef SysFile = go._internal.internal.poll.Poll_sysfile.SysFile;
@:eager typedef DeadlineExceededError_asInterface = go._internal.internal.poll.Poll_deadlineexceedederror_asinterface.DeadlineExceededError_asInterface;
@:eager typedef DeadlineExceededErrorPointer = go._internal.internal.poll.Poll_deadlineexceedederrorpointer.DeadlineExceededErrorPointer;
@:eager typedef FD_asInterface = go._internal.internal.poll.Poll_fd_asinterface.FD_asInterface;
@:eager typedef FDPointer = go._internal.internal.poll.Poll_fdpointer.FDPointer;
@:eager typedef SysFile_asInterface = go._internal.internal.poll.Poll_sysfile_asinterface.SysFile_asInterface;
@:eager typedef SysFilePointer = go._internal.internal.poll.Poll_sysfilepointer.SysFilePointer;
@:eager typedef DeadlineExceededErrorPointer_asInterface = go._internal.internal.poll.Poll_deadlineexceedederrorpointer_asinterface.DeadlineExceededErrorPointer_asInterface;
@:eager typedef DeadlineExceededErrorPointerPointer = go._internal.internal.poll.Poll_deadlineexceedederrorpointerpointer.DeadlineExceededErrorPointerPointer;
@:eager typedef FDPointer_asInterface = go._internal.internal.poll.Poll_fdpointer_asinterface.FDPointer_asInterface;
@:eager typedef FDPointerPointer = go._internal.internal.poll.Poll_fdpointerpointer.FDPointerPointer;
@:eager typedef SysFilePointer_asInterface = go._internal.internal.poll.Poll_sysfilepointer_asinterface.SysFilePointer_asInterface;
@:eager typedef SysFilePointerPointer = go._internal.internal.poll.Poll_sysfilepointerpointer.SysFilePointerPointer;
/**
    * Package poll supports non-blocking I/O on file descriptors with polling.
    * This supports I/O operations that block only a goroutine, not a thread.
    * This is used by the net and os packages.
    * It uses a poller built into the runtime, with support from the
    * runtime scheduler.
**/
class Poll {
    /**
        * IsPollDescriptor reports whether fd is the descriptor being used by the poller.
        * This is only used for testing.
        * @see https://pkg.go.dev/internal/poll/#IsPollDescriptor
    **/
    static public inline function isPollDescriptor(_fd:go.GoUIntptr):Bool return go._internal.internal.poll.Poll_ispolldescriptor.isPollDescriptor(_fd);
    /**
        * DupCloseOnExec dups fd and marks it close-on-exec.
        * @see https://pkg.go.dev/internal/poll/#DupCloseOnExec
    **/
    static public inline function dupCloseOnExec(_fd:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } return go._internal.internal.poll.Poll_dupcloseonexec.dupCloseOnExec(_fd);
}
