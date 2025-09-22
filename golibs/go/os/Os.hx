package go.os;
/**
    * Exactly one of O_RDONLY, O_WRONLY, or O_RDWR must be specified.
    
    * open the file read-only.
**/
var o_RDONLY : go.GoInt = 0;
/**
    * Flags to OpenFile wrapping those of the underlying system. Not all
    * flags may be implemented on a given system.
    
    * open the file write-only.
**/
var o_WRONLY : go.GoInt = 1;
/**
    * Flags to OpenFile wrapping those of the underlying system. Not all
    * flags may be implemented on a given system.
    
    * open the file read-write.
**/
var o_RDWR : go.GoInt = 2;
/**
    * The remaining values may be or'ed in to control behavior.
    
    * append data to the file when writing.
**/
var o_APPEND : go.GoInt = 8;
/**
    * Flags to OpenFile wrapping those of the underlying system. Not all
    * flags may be implemented on a given system.
    
    * create a new file if none exists.
**/
var o_CREATE : go.GoInt = 512;
/**
    * Flags to OpenFile wrapping those of the underlying system. Not all
    * flags may be implemented on a given system.
    
    * used with O_CREATE, file must not exist.
**/
var o_EXCL : go.GoInt = 2048;
/**
    * Flags to OpenFile wrapping those of the underlying system. Not all
    * flags may be implemented on a given system.
    
    * open for synchronous I/O.
**/
var o_SYNC : go.GoInt = 128;
/**
    * Flags to OpenFile wrapping those of the underlying system. Not all
    * flags may be implemented on a given system.
    
    * truncate regular writable file when opened.
**/
var o_TRUNC : go.GoInt = 1024;
/**
    * Seek whence values.
    * 
    * Deprecated: Use io.SeekStart, io.SeekCurrent, and io.SeekEnd.
    
    * seek relative to the origin of the file
**/
var sEEK_SET : go.GoInt = (0 : go.GoInt);
/**
    * Seek whence values.
    * 
    * Deprecated: Use io.SeekStart, io.SeekCurrent, and io.SeekEnd.
    
    * seek relative to the current offset
**/
var sEEK_CUR : go.GoInt = (0 : go.GoInt);
/**
    * Seek whence values.
    * 
    * Deprecated: Use io.SeekStart, io.SeekCurrent, and io.SeekEnd.
    
    * seek relative to the end
**/
var sEEK_END : go.GoInt = (0 : go.GoInt);
/**
    * DevNull is the name of the operating system's “null device.”
    * On Unix-like systems, it is "/dev/null"; on Windows, "NUL".
    
    
**/
var devNull : go.GoString = ("" : go.GoString);
/**
    
    
    * OS-specific path separator
**/
var pathSeparator : go.GoInt32 = (0 : go.GoInt32);
/**
    
    
    * OS-specific path list separator
**/
var pathListSeparator : go.GoInt32 = (0 : go.GoInt32);
/**
    * Args hold the command-line arguments, starting with the program name.
    
    
**/
var args(get, set) : go.Slice<go.GoString>;
private function get_args():go.Slice<go.GoString> return go._internal.os.Os_args.args;
private function set_args(v:go.Slice<go.GoString>):go.Slice<go.GoString> {
    go._internal.os.Os_args.args = v;
    return v;
}
/**
    * The single letters are the abbreviations
    * used by the String method's formatting.
    
    * d: is a directory
**/
var modeDir : go._internal.io.fs.Fs_filemode.FileMode = ((0 : go.GoUInt32) : go._internal.io.fs.Fs_filemode.FileMode);
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * a: append-only
**/
var modeAppend : go._internal.io.fs.Fs_filemode.FileMode = ((0 : go.GoUInt32) : go._internal.io.fs.Fs_filemode.FileMode);
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * l: exclusive use
**/
var modeExclusive : go._internal.io.fs.Fs_filemode.FileMode = ((0 : go.GoUInt32) : go._internal.io.fs.Fs_filemode.FileMode);
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * T: temporary file; Plan 9 only
**/
var modeTemporary : go._internal.io.fs.Fs_filemode.FileMode = ((0 : go.GoUInt32) : go._internal.io.fs.Fs_filemode.FileMode);
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * L: symbolic link
**/
var modeSymlink : go._internal.io.fs.Fs_filemode.FileMode = ((0 : go.GoUInt32) : go._internal.io.fs.Fs_filemode.FileMode);
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * D: device file
**/
var modeDevice : go._internal.io.fs.Fs_filemode.FileMode = ((0 : go.GoUInt32) : go._internal.io.fs.Fs_filemode.FileMode);
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * p: named pipe (FIFO)
**/
var modeNamedPipe : go._internal.io.fs.Fs_filemode.FileMode = ((0 : go.GoUInt32) : go._internal.io.fs.Fs_filemode.FileMode);
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * S: Unix domain socket
**/
var modeSocket : go._internal.io.fs.Fs_filemode.FileMode = ((0 : go.GoUInt32) : go._internal.io.fs.Fs_filemode.FileMode);
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * u: setuid
**/
var modeSetuid : go._internal.io.fs.Fs_filemode.FileMode = ((0 : go.GoUInt32) : go._internal.io.fs.Fs_filemode.FileMode);
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * g: setgid
**/
var modeSetgid : go._internal.io.fs.Fs_filemode.FileMode = ((0 : go.GoUInt32) : go._internal.io.fs.Fs_filemode.FileMode);
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * c: Unix character device, when ModeDevice is set
**/
var modeCharDevice : go._internal.io.fs.Fs_filemode.FileMode = ((0 : go.GoUInt32) : go._internal.io.fs.Fs_filemode.FileMode);
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * t: sticky
**/
var modeSticky : go._internal.io.fs.Fs_filemode.FileMode = ((0 : go.GoUInt32) : go._internal.io.fs.Fs_filemode.FileMode);
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * ?: non-regular file; nothing else is known about this file
**/
var modeIrregular : go._internal.io.fs.Fs_filemode.FileMode = ((0 : go.GoUInt32) : go._internal.io.fs.Fs_filemode.FileMode);
/**
    * Mask for the type bits. For regular files, none will be set.
    
    
**/
var modeType : go._internal.io.fs.Fs_filemode.FileMode = ((0 : go.GoUInt32) : go._internal.io.fs.Fs_filemode.FileMode);
/**
    * The defined file mode bits are the most significant bits of the FileMode.
    * The nine least-significant bits are the standard Unix rwxrwxrwx permissions.
    * The values of these bits should be considered part of the public API and
    * may be used in wire protocols or disk representations: they must not be
    * changed, although new bits might be added.
    
    * Unix permission bits, 0o777
**/
var modePerm : go._internal.io.fs.Fs_filemode.FileMode = ((0 : go.GoUInt32) : go._internal.io.fs.Fs_filemode.FileMode);
/**
    * ErrInvalid indicates an invalid argument.
    * Methods on File will return this error when the receiver is nil.
    
    * "invalid argument"
**/
var errInvalid(get, set) : go.Error;
private function get_errInvalid():go.Error return go._internal.os.Os_errinvalid.errInvalid;
private function set_errInvalid(v:go.Error):go.Error {
    go._internal.os.Os_errinvalid.errInvalid = v;
    return v;
}
/**
    * Portable analogs of some common system call errors.
    * 
    * Errors returned from this package may be tested against these errors
    * with errors.Is.
    
    * "permission denied"
**/
var errPermission(get, set) : go.Error;
private function get_errPermission():go.Error return go._internal.os.Os_errpermission.errPermission;
private function set_errPermission(v:go.Error):go.Error {
    go._internal.os.Os_errpermission.errPermission = v;
    return v;
}
/**
    * Portable analogs of some common system call errors.
    * 
    * Errors returned from this package may be tested against these errors
    * with errors.Is.
    
    * "file already exists"
**/
var errExist(get, set) : go.Error;
private function get_errExist():go.Error return go._internal.os.Os_errexist.errExist;
private function set_errExist(v:go.Error):go.Error {
    go._internal.os.Os_errexist.errExist = v;
    return v;
}
/**
    * Portable analogs of some common system call errors.
    * 
    * Errors returned from this package may be tested against these errors
    * with errors.Is.
    
    * "file does not exist"
**/
var errNotExist(get, set) : go.Error;
private function get_errNotExist():go.Error return go._internal.os.Os_errnotexist.errNotExist;
private function set_errNotExist(v:go.Error):go.Error {
    go._internal.os.Os_errnotexist.errNotExist = v;
    return v;
}
/**
    * Portable analogs of some common system call errors.
    * 
    * Errors returned from this package may be tested against these errors
    * with errors.Is.
    
    * "file already closed"
**/
var errClosed(get, set) : go.Error;
private function get_errClosed():go.Error return go._internal.os.Os_errclosed.errClosed;
private function set_errClosed(v:go.Error):go.Error {
    go._internal.os.Os_errclosed.errClosed = v;
    return v;
}
/**
    * Portable analogs of some common system call errors.
    * 
    * Errors returned from this package may be tested against these errors
    * with errors.Is.
    
    * "file type does not support deadline"
**/
var errNoDeadline(get, set) : go.Error;
private function get_errNoDeadline():go.Error return go._internal.os.Os_errnodeadline.errNoDeadline;
private function set_errNoDeadline(v:go.Error):go.Error {
    go._internal.os.Os_errnodeadline.errNoDeadline = v;
    return v;
}
/**
    * Portable analogs of some common system call errors.
    * 
    * Errors returned from this package may be tested against these errors
    * with errors.Is.
    
    * "i/o timeout"
**/
var errDeadlineExceeded(get, set) : go.Error;
private function get_errDeadlineExceeded():go.Error return go._internal.os.Os_errdeadlineexceeded.errDeadlineExceeded;
private function set_errDeadlineExceeded(v:go.Error):go.Error {
    go._internal.os.Os_errdeadlineexceeded.errDeadlineExceeded = v;
    return v;
}
/**
    * ErrProcessDone indicates a Process has finished.
    
    
**/
var errProcessDone(get, set) : go.Error;
private function get_errProcessDone():go.Error return go._internal.os.Os_errprocessdone.errProcessDone;
private function set_errProcessDone(v:go.Error):go.Error {
    go._internal.os.Os_errprocessdone.errProcessDone = v;
    return v;
}
/**
    * The only signal values guaranteed to be present in the os package on all
    * systems are os.Interrupt (send the process an interrupt) and os.Kill (force
    * the process to exit). On Windows, sending os.Interrupt to a process with
    * os.Process.Signal is not implemented; it will return an error instead of
    * sending a signal.
    
    
**/
var interrupt(get, set) : Signal;
private function get_interrupt():Signal return go._internal.os.Os_interrupt.interrupt;
private function set_interrupt(v:Signal):go._internal.os.Os_signal.Signal {
    go._internal.os.Os_interrupt.interrupt = v;
    return v;
}
/**
    * The only signal values guaranteed to be present in the os package on all
    * systems are os.Interrupt (send the process an interrupt) and os.Kill (force
    * the process to exit). On Windows, sending os.Interrupt to a process with
    * os.Process.Signal is not implemented; it will return an error instead of
    * sending a signal.
    
    
**/
var kill(get, set) : Signal;
private function get_kill():Signal return go._internal.os.Os_kill.kill;
private function set_kill(v:Signal):go._internal.os.Os_signal.Signal {
    go._internal.os.Os_kill.kill = v;
    return v;
}
/**
    * Stdin, Stdout, and Stderr are open Files pointing to the standard input,
    * standard output, and standard error file descriptors.
    * 
    * Note that the Go runtime writes to standard error for panics and crashes;
    * closing Stderr may cause those messages to go elsewhere, perhaps
    * to a file opened later.
    
    
**/
var stdin(get, set) : go.Ref<go._internal.os.Os_file.File>;
private function get_stdin():go.Ref<go._internal.os.Os_file.File> return go._internal.os.Os_stdin.stdin;
private function set_stdin(v:go.Ref<go._internal.os.Os_file.File>):go.Ref<go._internal.os.Os_file.File> {
    go._internal.os.Os_stdin.stdin = v;
    return v;
}
/**
    * Stdin, Stdout, and Stderr are open Files pointing to the standard input,
    * standard output, and standard error file descriptors.
    * 
    * Note that the Go runtime writes to standard error for panics and crashes;
    * closing Stderr may cause those messages to go elsewhere, perhaps
    * to a file opened later.
    
    
**/
var stdout(get, set) : go.Ref<go._internal.os.Os_file.File>;
private function get_stdout():go.Ref<go._internal.os.Os_file.File> return go._internal.os.Os_stdout.stdout;
private function set_stdout(v:go.Ref<go._internal.os.Os_file.File>):go.Ref<go._internal.os.Os_file.File> {
    go._internal.os.Os_stdout.stdout = v;
    return v;
}
/**
    * Stdin, Stdout, and Stderr are open Files pointing to the standard input,
    * standard output, and standard error file descriptors.
    * 
    * Note that the Go runtime writes to standard error for panics and crashes;
    * closing Stderr may cause those messages to go elsewhere, perhaps
    * to a file opened later.
    
    
**/
var stderr(get, set) : go.Ref<go._internal.os.Os_file.File>;
private function get_stderr():go.Ref<go._internal.os.Os_file.File> return go._internal.os.Os_stderr.stderr;
private function set_stderr(v:go.Ref<go._internal.os.Os_file.File>):go.Ref<go._internal.os.Os_file.File> {
    go._internal.os.Os_stderr.stderr = v;
    return v;
}
/**
    * A Signal represents an operating system signal.
    * The usual underlying implementation is operating system-dependent:
    * on Unix it is syscall.Signal.
    
    
    * @see https://pkg.go.dev/os/#Signal
**/
@:eager typedef Signal = go._internal.os.Os_signal.Signal;
/**
    * SyscallError records an error from a specific system call.
    
    
    * @see https://pkg.go.dev/os/#SyscallError
**/
@:eager typedef SyscallError = go._internal.os.Os_syscallerror.SyscallError;
/**
    * Process stores the information about a process created by StartProcess.
    
    
    * @see https://pkg.go.dev/os/#Process
**/
@:eager typedef Process = go._internal.os.Os_process.Process;
/**
    * ProcAttr holds the attributes that will be applied to a new process
    * started by StartProcess.
    
    
    * @see https://pkg.go.dev/os/#ProcAttr
**/
@:eager typedef ProcAttr = go._internal.os.Os_procattr.ProcAttr;
/**
    * ProcessState stores information about a process, as reported by Wait.
    
    
    * @see https://pkg.go.dev/os/#ProcessState
**/
@:eager typedef ProcessState = go._internal.os.Os_processstate.ProcessState;
/**
    * LinkError records an error during a link or symlink or rename
    * system call and the paths that caused it.
    
    
    * @see https://pkg.go.dev/os/#LinkError
**/
@:eager typedef LinkError = go._internal.os.Os_linkerror.LinkError;
/**
    * File represents an open file descriptor.
    
    
    * @see https://pkg.go.dev/os/#File
**/
@:eager typedef File = go._internal.os.Os_file.File;
/**
    * A DirEntry is an entry read from a directory
    * (using the ReadDir function or a File's ReadDir method).
    * @see https://pkg.go.dev/os/#DirEntry
**/
@:eager typedef DirEntry = go._internal.os.Os_direntry.DirEntry;
/**
    * PathError records an error and the operation and file path that caused it.
    * @see https://pkg.go.dev/os/#PathError
**/
@:eager typedef PathError = go._internal.os.Os_patherror.PathError;
/**
    * A FileInfo describes a file and is returned by Stat and Lstat.
    * @see https://pkg.go.dev/os/#FileInfo
**/
@:eager typedef FileInfo = go._internal.os.Os_fileinfo.FileInfo;
/**
    * A FileMode represents a file's mode and permission bits.
    * The bits have the same definition on all systems, so that
    * information about files can be moved from one system
    * to another portably. Not all bits apply to all systems.
    * The only required bit is ModeDir for directories.
    * @see https://pkg.go.dev/os/#FileMode
**/
@:eager typedef FileMode = go._internal.os.Os_filemode.FileMode;
@:eager typedef JsOutput = go._internal.os.Os_jsoutput.JsOutput;
@:eager typedef SyscallError_asInterface = go._internal.os.Os_syscallerror_asinterface.SyscallError_asInterface;
@:eager typedef SyscallErrorPointer = go._internal.os.Os_syscallerrorpointer.SyscallErrorPointer;
@:eager typedef Process_asInterface = go._internal.os.Os_process_asinterface.Process_asInterface;
@:eager typedef ProcessPointer = go._internal.os.Os_processpointer.ProcessPointer;
@:eager typedef ProcAttr_asInterface = go._internal.os.Os_procattr_asinterface.ProcAttr_asInterface;
@:eager typedef ProcAttrPointer = go._internal.os.Os_procattrpointer.ProcAttrPointer;
@:eager typedef ProcessState_asInterface = go._internal.os.Os_processstate_asinterface.ProcessState_asInterface;
@:eager typedef ProcessStatePointer = go._internal.os.Os_processstatepointer.ProcessStatePointer;
@:eager typedef LinkError_asInterface = go._internal.os.Os_linkerror_asinterface.LinkError_asInterface;
@:eager typedef LinkErrorPointer = go._internal.os.Os_linkerrorpointer.LinkErrorPointer;
@:eager typedef File_asInterface = go._internal.os.Os_file_asinterface.File_asInterface;
@:eager typedef FilePointer = go._internal.os.Os_filepointer.FilePointer;
@:eager typedef DirEntry_asInterface = go._internal.os.Os_direntry_asinterface.DirEntry_asInterface;
@:eager typedef DirEntryPointer = go._internal.os.Os_direntrypointer.DirEntryPointer;
@:eager typedef PathError_asInterface = go._internal.os.Os_patherror_asinterface.PathError_asInterface;
@:eager typedef PathErrorPointer = go._internal.os.Os_patherrorpointer.PathErrorPointer;
@:eager typedef FileInfo_asInterface = go._internal.os.Os_fileinfo_asinterface.FileInfo_asInterface;
@:eager typedef FileInfoPointer = go._internal.os.Os_fileinfopointer.FileInfoPointer;
@:eager typedef FileMode_asInterface = go._internal.os.Os_filemode_asinterface.FileMode_asInterface;
@:eager typedef FileModePointer = go._internal.os.Os_filemodepointer.FileModePointer;
@:eager typedef JsOutput_asInterface = go._internal.os.Os_jsoutput_asinterface.JsOutput_asInterface;
@:eager typedef JsOutputPointer = go._internal.os.Os_jsoutputpointer.JsOutputPointer;
@:eager typedef SyscallErrorPointer_asInterface = go._internal.os.Os_syscallerrorpointer_asinterface.SyscallErrorPointer_asInterface;
@:eager typedef SyscallErrorPointerPointer = go._internal.os.Os_syscallerrorpointerpointer.SyscallErrorPointerPointer;
@:eager typedef ProcessPointer_asInterface = go._internal.os.Os_processpointer_asinterface.ProcessPointer_asInterface;
@:eager typedef ProcessPointerPointer = go._internal.os.Os_processpointerpointer.ProcessPointerPointer;
@:eager typedef ProcAttrPointer_asInterface = go._internal.os.Os_procattrpointer_asinterface.ProcAttrPointer_asInterface;
@:eager typedef ProcAttrPointerPointer = go._internal.os.Os_procattrpointerpointer.ProcAttrPointerPointer;
@:eager typedef ProcessStatePointer_asInterface = go._internal.os.Os_processstatepointer_asinterface.ProcessStatePointer_asInterface;
@:eager typedef ProcessStatePointerPointer = go._internal.os.Os_processstatepointerpointer.ProcessStatePointerPointer;
@:eager typedef LinkErrorPointer_asInterface = go._internal.os.Os_linkerrorpointer_asinterface.LinkErrorPointer_asInterface;
@:eager typedef LinkErrorPointerPointer = go._internal.os.Os_linkerrorpointerpointer.LinkErrorPointerPointer;
@:eager typedef FilePointer_asInterface = go._internal.os.Os_filepointer_asinterface.FilePointer_asInterface;
@:eager typedef FilePointerPointer = go._internal.os.Os_filepointerpointer.FilePointerPointer;
@:eager typedef DirEntryPointer_asInterface = go._internal.os.Os_direntrypointer_asinterface.DirEntryPointer_asInterface;
@:eager typedef DirEntryPointerPointer = go._internal.os.Os_direntrypointerpointer.DirEntryPointerPointer;
@:eager typedef PathErrorPointer_asInterface = go._internal.os.Os_patherrorpointer_asinterface.PathErrorPointer_asInterface;
@:eager typedef PathErrorPointerPointer = go._internal.os.Os_patherrorpointerpointer.PathErrorPointerPointer;
@:eager typedef FileInfoPointer_asInterface = go._internal.os.Os_fileinfopointer_asinterface.FileInfoPointer_asInterface;
@:eager typedef FileInfoPointerPointer = go._internal.os.Os_fileinfopointerpointer.FileInfoPointerPointer;
@:eager typedef FileModePointer_asInterface = go._internal.os.Os_filemodepointer_asinterface.FileModePointer_asInterface;
@:eager typedef FileModePointerPointer = go._internal.os.Os_filemodepointerpointer.FileModePointerPointer;
@:eager typedef JsOutputPointer_asInterface = go._internal.os.Os_jsoutputpointer_asinterface.JsOutputPointer_asInterface;
@:eager typedef JsOutputPointerPointer = go._internal.os.Os_jsoutputpointerpointer.JsOutputPointerPointer;
/**
    * Package os provides a platform-independent interface to operating system
    * functionality. The design is Unix-like, although the error handling is
    * Go-like; failing calls return values of type error rather than error numbers.
    * Often, more information is available within the error. For example,
    * if a call that takes a file name fails, such as Open or Stat, the error
    * will include the failing file name when printed and will be of type
    * *PathError, which may be unpacked for more information.
    * 
    * The os interface is intended to be uniform across all operating systems.
    * Features not generally available appear in the system-specific package syscall.
    * 
    * Here is a simple example, opening a file and reading some of it.
    * 
    * 	file, err := os.Open("file.go") // For read access.
    * 	if err != nil {
    * 		log.Fatal(err)
    * 	}
    * 
    * If the open fails, the error string will be self-explanatory, like
    * 
    * 	open file.go: no such file or directory
    * 
    * The file's data can then be read into a slice of bytes. Read and
    * Write take their byte counts from the length of the argument slice.
    * 
    * 	data := make([]byte, 100)
    * 	count, err := file.Read(data)
    * 	if err != nil {
    * 		log.Fatal(err)
    * 	}
    * 	fmt.Printf("read %d bytes: %q\n", count, data[:count])
    * 
    * Note: The maximum number of concurrent operations on a File may be limited by
    * the OS or the system. The number should be high, but exceeding it may degrade
    * performance or cause other issues.
**/
class Os {
    /**
        * ReadDir reads the named directory,
        * returning all its directory entries sorted by filename.
        * If an error occurs reading the directory,
        * ReadDir returns the entries it was able to read before the error,
        * along with the error.
        * @see https://pkg.go.dev/os/#ReadDir
    **/
    static public inline function readDir(_name:go.GoString):{ var _0 : go.Slice<go._internal.io.fs.Fs_direntry.DirEntry>; var _1 : go.Error; } return go._internal.os.Os_readdir.readDir(_name);
    /**
        * Expand replaces ${var} or $var in the string based on the mapping function.
        * For example, os.ExpandEnv(s) is equivalent to os.Expand(s, os.Getenv).
        * @see https://pkg.go.dev/os/#Expand
    **/
    static public inline function expand(_s:go.GoString, _mapping:go.GoString -> go.GoString):go.GoString return go._internal.os.Os_expand.expand(_s, _mapping);
    /**
        * ExpandEnv replaces ${var} or $var in the string according to the values
        * of the current environment variables. References to undefined
        * variables are replaced by the empty string.
        * @see https://pkg.go.dev/os/#ExpandEnv
    **/
    static public inline function expandEnv(_s:go.GoString):go.GoString return go._internal.os.Os_expandenv.expandEnv(_s);
    /**
        * Getenv retrieves the value of the environment variable named by the key.
        * It returns the value, which will be empty if the variable is not present.
        * To distinguish between an empty value and an unset value, use LookupEnv.
        * @see https://pkg.go.dev/os/#Getenv
    **/
    static public inline function getenv(_key:go.GoString):go.GoString return go._internal.os.Os_getenv.getenv(_key);
    /**
        * LookupEnv retrieves the value of the environment variable named
        * by the key. If the variable is present in the environment the
        * value (which may be empty) is returned and the boolean is true.
        * Otherwise the returned value will be empty and the boolean will
        * be false.
        * @see https://pkg.go.dev/os/#LookupEnv
    **/
    static public inline function lookupEnv(_key:go.GoString):{ var _0 : go.GoString; var _1 : Bool; } return go._internal.os.Os_lookupenv.lookupEnv(_key);
    /**
        * Setenv sets the value of the environment variable named by the key.
        * It returns an error, if any.
        * @see https://pkg.go.dev/os/#Setenv
    **/
    static public inline function setenv(_key:go.GoString, _value:go.GoString):go.Error return go._internal.os.Os_setenv.setenv(_key, _value);
    /**
        * Unsetenv unsets a single environment variable.
        * @see https://pkg.go.dev/os/#Unsetenv
    **/
    static public inline function unsetenv(_key:go.GoString):go.Error return go._internal.os.Os_unsetenv.unsetenv(_key);
    /**
        * Clearenv deletes all environment variables.
        * @see https://pkg.go.dev/os/#Clearenv
    **/
    static public inline function clearenv():Void go._internal.os.Os_clearenv.clearenv();
    /**
        * Environ returns a copy of strings representing the environment,
        * in the form "key=value".
        * @see https://pkg.go.dev/os/#Environ_
    **/
    static public inline function environ_():go.Slice<go.GoString> return go._internal.os.Os_environ_.environ_();
    /**
        * NewSyscallError returns, as an error, a new SyscallError
        * with the given system call name and error details.
        * As a convenience, if err is nil, NewSyscallError returns nil.
        * @see https://pkg.go.dev/os/#NewSyscallError
    **/
    static public inline function newSyscallError(_syscall:go.GoString, _err:go.Error):go.Error return go._internal.os.Os_newsyscallerror.newSyscallError(_syscall, _err);
    /**
        * IsExist returns a boolean indicating whether the error is known to report
        * that a file or directory already exists. It is satisfied by ErrExist as
        * well as some syscall errors.
        * 
        * This function predates errors.Is. It only supports errors returned by
        * the os package. New code should use errors.Is(err, fs.ErrExist).
        * @see https://pkg.go.dev/os/#IsExist
    **/
    static public inline function isExist(_err:go.Error):Bool return go._internal.os.Os_isexist.isExist(_err);
    /**
        * IsNotExist returns a boolean indicating whether the error is known to
        * report that a file or directory does not exist. It is satisfied by
        * ErrNotExist as well as some syscall errors.
        * 
        * This function predates errors.Is. It only supports errors returned by
        * the os package. New code should use errors.Is(err, fs.ErrNotExist).
        * @see https://pkg.go.dev/os/#IsNotExist
    **/
    static public inline function isNotExist(_err:go.Error):Bool return go._internal.os.Os_isnotexist.isNotExist(_err);
    /**
        * IsPermission returns a boolean indicating whether the error is known to
        * report that permission is denied. It is satisfied by ErrPermission as well
        * as some syscall errors.
        * 
        * This function predates errors.Is. It only supports errors returned by
        * the os package. New code should use errors.Is(err, fs.ErrPermission).
        * @see https://pkg.go.dev/os/#IsPermission
    **/
    static public inline function isPermission(_err:go.Error):Bool return go._internal.os.Os_ispermission.isPermission(_err);
    /**
        * IsTimeout returns a boolean indicating whether the error is known
        * to report that a timeout occurred.
        * 
        * This function predates errors.Is, and the notion of whether an
        * error indicates a timeout can be ambiguous. For example, the Unix
        * error EWOULDBLOCK sometimes indicates a timeout and sometimes does not.
        * New code should use errors.Is with a value appropriate to the call
        * returning the error, such as os.ErrDeadlineExceeded.
        * @see https://pkg.go.dev/os/#IsTimeout
    **/
    static public inline function isTimeout(_err:go.Error):Bool return go._internal.os.Os_istimeout.isTimeout(_err);
    /**
        * Getpid returns the process id of the caller.
        * @see https://pkg.go.dev/os/#Getpid
    **/
    static public inline function getpid():go.GoInt return go._internal.os.Os_getpid.getpid();
    /**
        * Getppid returns the process id of the caller's parent.
        * @see https://pkg.go.dev/os/#Getppid
    **/
    static public inline function getppid():go.GoInt return go._internal.os.Os_getppid.getppid();
    /**
        * FindProcess looks for a running process by its pid.
        * 
        * The Process it returns can be used to obtain information
        * about the underlying operating system process.
        * 
        * On Unix systems, FindProcess always succeeds and returns a Process
        * for the given pid, regardless of whether the process exists. To test whether
        * the process actually exists, see whether p.Signal(syscall.Signal(0)) reports
        * an error.
        * @see https://pkg.go.dev/os/#FindProcess
    **/
    static public inline function findProcess(_pid:go.GoInt):{ var _0 : go.Ref<go._internal.os.Os_process.Process>; var _1 : go.Error; } return go._internal.os.Os_findprocess.findProcess(_pid);
    /**
        * StartProcess starts a new process with the program, arguments and attributes
        * specified by name, argv and attr. The argv slice will become os.Args in the
        * new process, so it normally starts with the program name.
        * 
        * If the calling goroutine has locked the operating system thread
        * with runtime.LockOSThread and modified any inheritable OS-level
        * thread state (for example, Linux or Plan 9 name spaces), the new
        * process will inherit the caller's thread state.
        * 
        * StartProcess is a low-level interface. The os/exec package provides
        * higher-level interfaces.
        * 
        * If there is an error, it will be of type *PathError.
        * @see https://pkg.go.dev/os/#StartProcess
    **/
    static public inline function startProcess(_name:go.GoString, _argv:go.Slice<go.GoString>, _attr:go.Ref<go._internal.os.Os_procattr.ProcAttr>):{ var _0 : go.Ref<go._internal.os.Os_process.Process>; var _1 : go.Error; } return go._internal.os.Os_startprocess.startProcess(_name, _argv, _attr);
    /**
        * Executable returns the path name for the executable that started
        * the current process. There is no guarantee that the path is still
        * pointing to the correct executable. If a symlink was used to start
        * the process, depending on the operating system, the result might
        * be the symlink or the path it pointed to. If a stable result is
        * needed, path/filepath.EvalSymlinks might help.
        * 
        * Executable returns an absolute path unless an error occurred.
        * 
        * The main use case is finding resources located relative to an
        * executable.
        * @see https://pkg.go.dev/os/#Executable
    **/
    static public inline function executable():{ var _0 : go.GoString; var _1 : go.Error; } return go._internal.os.Os_executable.executable();
    /**
        * Mkdir creates a new directory with the specified name and permission
        * bits (before umask).
        * If there is an error, it will be of type *PathError.
        * @see https://pkg.go.dev/os/#Mkdir
    **/
    static public inline function mkdir(_name:go.GoString, _perm:go._internal.io.fs.Fs_filemode.FileMode):go.Error return go._internal.os.Os_mkdir.mkdir(_name, _perm);
    /**
        * Chdir changes the current working directory to the named directory.
        * If there is an error, it will be of type *PathError.
        * @see https://pkg.go.dev/os/#Chdir
    **/
    static public inline function chdir(_dir:go.GoString):go.Error return go._internal.os.Os_chdir.chdir(_dir);
    /**
        * Open opens the named file for reading. If successful, methods on
        * the returned file can be used for reading; the associated file
        * descriptor has mode O_RDONLY.
        * If there is an error, it will be of type *PathError.
        * @see https://pkg.go.dev/os/#Open
    **/
    static public inline function open(_name:go.GoString):{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } return go._internal.os.Os_open.open(_name);
    /**
        * Create creates or truncates the named file. If the file already exists,
        * it is truncated. If the file does not exist, it is created with mode 0666
        * (before umask). If successful, methods on the returned File can
        * be used for I/O; the associated file descriptor has mode O_RDWR.
        * If there is an error, it will be of type *PathError.
        * @see https://pkg.go.dev/os/#Create
    **/
    static public inline function create(_name:go.GoString):{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } return go._internal.os.Os_create.create(_name);
    /**
        * OpenFile is the generalized open call; most users will use Open
        * or Create instead. It opens the named file with specified flag
        * (O_RDONLY etc.). If the file does not exist, and the O_CREATE flag
        * is passed, it is created with mode perm (before umask). If successful,
        * methods on the returned File can be used for I/O.
        * If there is an error, it will be of type *PathError.
        * @see https://pkg.go.dev/os/#OpenFile
    **/
    static public inline function openFile(_name:go.GoString, _flag:go.GoInt, _perm:go._internal.io.fs.Fs_filemode.FileMode):{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } return go._internal.os.Os_openfile.openFile(_name, _flag, _perm);
    /**
        * Rename renames (moves) oldpath to newpath.
        * If newpath already exists and is not a directory, Rename replaces it.
        * OS-specific restrictions may apply when oldpath and newpath are in different directories.
        * Even within the same directory, on non-Unix platforms Rename is not an atomic operation.
        * If there is an error, it will be of type *LinkError.
        * @see https://pkg.go.dev/os/#Rename
    **/
    static public inline function rename(_oldpath:go.GoString, _newpath:go.GoString):go.Error return go._internal.os.Os_rename.rename(_oldpath, _newpath);
    /**
        * TempDir returns the default directory to use for temporary files.
        * 
        * On Unix systems, it returns $TMPDIR if non-empty, else /tmp.
        * On Windows, it uses GetTempPath, returning the first non-empty
        * value from %TMP%, %TEMP%, %USERPROFILE%, or the Windows directory.
        * On Plan 9, it returns /tmp.
        * 
        * The directory is neither guaranteed to exist nor have accessible
        * permissions.
        * @see https://pkg.go.dev/os/#TempDir
    **/
    static public inline function tempDir():go.GoString return go._internal.os.Os_tempdir.tempDir();
    /**
        * UserCacheDir returns the default root directory to use for user-specific
        * cached data. Users should create their own application-specific subdirectory
        * within this one and use that.
        * 
        * On Unix systems, it returns $XDG_CACHE_HOME as specified by
        * https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html if
        * non-empty, else $HOME/.cache.
        * On Darwin, it returns $HOME/Library/Caches.
        * On Windows, it returns %LocalAppData%.
        * On Plan 9, it returns $home/lib/cache.
        * 
        * If the location cannot be determined (for example, $HOME is not defined),
        * then it will return an error.
        * @see https://pkg.go.dev/os/#UserCacheDir
    **/
    static public inline function userCacheDir():{ var _0 : go.GoString; var _1 : go.Error; } return go._internal.os.Os_usercachedir.userCacheDir();
    /**
        * UserConfigDir returns the default root directory to use for user-specific
        * configuration data. Users should create their own application-specific
        * subdirectory within this one and use that.
        * 
        * On Unix systems, it returns $XDG_CONFIG_HOME as specified by
        * https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html if
        * non-empty, else $HOME/.config.
        * On Darwin, it returns $HOME/Library/Application Support.
        * On Windows, it returns %AppData%.
        * On Plan 9, it returns $home/lib.
        * 
        * If the location cannot be determined (for example, $HOME is not defined),
        * then it will return an error.
        * @see https://pkg.go.dev/os/#UserConfigDir
    **/
    static public inline function userConfigDir():{ var _0 : go.GoString; var _1 : go.Error; } return go._internal.os.Os_userconfigdir.userConfigDir();
    /**
        * UserHomeDir returns the current user's home directory.
        * 
        * On Unix, including macOS, it returns the $HOME environment variable.
        * On Windows, it returns %USERPROFILE%.
        * On Plan 9, it returns the $home environment variable.
        * 
        * If the expected variable is not set in the environment, UserHomeDir
        * returns either a platform-specific default value or a non-nil error.
        * @see https://pkg.go.dev/os/#UserHomeDir
    **/
    static public inline function userHomeDir():{ var _0 : go.GoString; var _1 : go.Error; } return go._internal.os.Os_userhomedir.userHomeDir();
    /**
        * Chmod changes the mode of the named file to mode.
        * If the file is a symbolic link, it changes the mode of the link's target.
        * If there is an error, it will be of type *PathError.
        * 
        * A different subset of the mode bits are used, depending on the
        * operating system.
        * 
        * On Unix, the mode's permission bits, ModeSetuid, ModeSetgid, and
        * ModeSticky are used.
        * 
        * On Windows, only the 0200 bit (owner writable) of mode is used; it
        * controls whether the file's read-only attribute is set or cleared.
        * The other bits are currently unused. For compatibility with Go 1.12
        * and earlier, use a non-zero mode. Use mode 0400 for a read-only
        * file and 0600 for a readable+writable file.
        * 
        * On Plan 9, the mode's permission bits, ModeAppend, ModeExclusive,
        * and ModeTemporary are used.
        * @see https://pkg.go.dev/os/#Chmod
    **/
    static public inline function chmod(_name:go.GoString, _mode:go._internal.io.fs.Fs_filemode.FileMode):go.Error return go._internal.os.Os_chmod.chmod(_name, _mode);
    /**
        * DirFS returns a file system (an fs.FS) for the tree of files rooted at the directory dir.
        * 
        * Note that DirFS("/prefix") only guarantees that the Open calls it makes to the
        * operating system will begin with "/prefix": DirFS("/prefix").Open("file") is the
        * same as os.Open("/prefix/file"). So if /prefix/file is a symbolic link pointing outside
        * the /prefix tree, then using DirFS does not stop the access any more than using
        * os.Open does. Additionally, the root of the fs.FS returned for a relative path,
        * DirFS("prefix"), will be affected by later calls to Chdir. DirFS is therefore not
        * a general substitute for a chroot-style security mechanism when the directory tree
        * contains arbitrary content.
        * 
        * The directory dir must not be "".
        * 
        * The result implements [io/fs.StatFS], [io/fs.ReadFileFS] and
        * [io/fs.ReadDirFS].
        * @see https://pkg.go.dev/os/#DirFS
    **/
    static public inline function dirFS(_dir:go.GoString):go._internal.io.fs.Fs_fs.FS return go._internal.os.Os_dirfs.dirFS(_dir);
    /**
        * ReadFile reads the named file and returns the contents.
        * A successful call returns err == nil, not err == EOF.
        * Because ReadFile reads the whole file, it does not treat an EOF from Read
        * as an error to be reported.
        * @see https://pkg.go.dev/os/#ReadFile
    **/
    static public inline function readFile(_name:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.os.Os_readfile.readFile(_name);
    /**
        * WriteFile writes data to the named file, creating it if necessary.
        * If the file does not exist, WriteFile creates it with permissions perm (before umask);
        * otherwise WriteFile truncates it before writing, without changing permissions.
        * Since WriteFile requires multiple system calls to complete, a failure mid-operation
        * can leave the file in a partially written state.
        * @see https://pkg.go.dev/os/#WriteFile
    **/
    static public inline function writeFile(_name:go.GoString, _data:go.Slice<go.GoUInt8>, _perm:go._internal.io.fs.Fs_filemode.FileMode):go.Error return go._internal.os.Os_writefile.writeFile(_name, _data, _perm);
    /**
        * Chown changes the numeric uid and gid of the named file.
        * If the file is a symbolic link, it changes the uid and gid of the link's target.
        * A uid or gid of -1 means to not change that value.
        * If there is an error, it will be of type *PathError.
        * 
        * On Windows or Plan 9, Chown always returns the syscall.EWINDOWS or
        * EPLAN9 error, wrapped in *PathError.
        * @see https://pkg.go.dev/os/#Chown
    **/
    static public inline function chown(_name:go.GoString, _uid:go.GoInt, _gid:go.GoInt):go.Error return go._internal.os.Os_chown.chown(_name, _uid, _gid);
    /**
        * Lchown changes the numeric uid and gid of the named file.
        * If the file is a symbolic link, it changes the uid and gid of the link itself.
        * If there is an error, it will be of type *PathError.
        * 
        * On Windows, it always returns the syscall.EWINDOWS error, wrapped
        * in *PathError.
        * @see https://pkg.go.dev/os/#Lchown
    **/
    static public inline function lchown(_name:go.GoString, _uid:go.GoInt, _gid:go.GoInt):go.Error return go._internal.os.Os_lchown.lchown(_name, _uid, _gid);
    /**
        * Chtimes changes the access and modification times of the named
        * file, similar to the Unix utime() or utimes() functions.
        * A zero time.Time value will leave the corresponding file time unchanged.
        * 
        * The underlying filesystem may truncate or round the values to a
        * less precise time unit.
        * If there is an error, it will be of type *PathError.
        * @see https://pkg.go.dev/os/#Chtimes
    **/
    static public inline function chtimes(_name:go.GoString, _atime:go._internal.time.Time_time.Time, _mtime:go._internal.time.Time_time.Time):go.Error return go._internal.os.Os_chtimes.chtimes(_name, _atime, _mtime);
    /**
        * NewFile returns a new File with the given file descriptor and
        * name. The returned value will be nil if fd is not a valid file
        * descriptor. On Unix systems, if the file descriptor is in
        * non-blocking mode, NewFile will attempt to return a pollable File
        * (one for which the SetDeadline methods work).
        * 
        * After passing it to NewFile, fd may become invalid under the same
        * conditions described in the comments of the Fd method, and the same
        * constraints apply.
        * @see https://pkg.go.dev/os/#NewFile
    **/
    static public inline function newFile(_fd:go.GoUIntptr, _name:go.GoString):go.Ref<go._internal.os.Os_file.File> return go._internal.os.Os_newfile.newFile(_fd, _name);
    /**
        * Truncate changes the size of the named file.
        * If the file is a symbolic link, it changes the size of the link's target.
        * If there is an error, it will be of type *PathError.
        * @see https://pkg.go.dev/os/#Truncate
    **/
    static public inline function truncate(_name:go.GoString, _size:go.GoInt64):go.Error return go._internal.os.Os_truncate.truncate(_name, _size);
    /**
        * Remove removes the named file or (empty) directory.
        * If there is an error, it will be of type *PathError.
        * @see https://pkg.go.dev/os/#Remove
    **/
    static public inline function remove(_name:go.GoString):go.Error return go._internal.os.Os_remove.remove(_name);
    /**
        * Link creates newname as a hard link to the oldname file.
        * If there is an error, it will be of type *LinkError.
        * @see https://pkg.go.dev/os/#Link
    **/
    static public inline function link(_oldname:go.GoString, _newname:go.GoString):go.Error return go._internal.os.Os_link.link(_oldname, _newname);
    /**
        * Symlink creates newname as a symbolic link to oldname.
        * On Windows, a symlink to a non-existent oldname creates a file symlink;
        * if oldname is later created as a directory the symlink will not work.
        * If there is an error, it will be of type *LinkError.
        * @see https://pkg.go.dev/os/#Symlink
    **/
    static public inline function symlink(_oldname:go.GoString, _newname:go.GoString):go.Error return go._internal.os.Os_symlink.symlink(_oldname, _newname);
    /**
        * Readlink returns the destination of the named symbolic link.
        * If there is an error, it will be of type *PathError.
        * @see https://pkg.go.dev/os/#Readlink
    **/
    static public inline function readlink(_name:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } return go._internal.os.Os_readlink.readlink(_name);
    /**
        * Getwd returns a rooted path name corresponding to the
        * current directory. If the current directory can be
        * reached via multiple paths (due to symbolic links),
        * Getwd may return any one of them.
        * @see https://pkg.go.dev/os/#Getwd
    **/
    static public inline function getwd():{ var _0 : go.GoString; var _1 : go.Error; } return go._internal.os.Os_getwd.getwd();
    /**
        * MkdirAll creates a directory named path,
        * along with any necessary parents, and returns nil,
        * or else returns an error.
        * The permission bits perm (before umask) are used for all
        * directories that MkdirAll creates.
        * If path is already a directory, MkdirAll does nothing
        * and returns nil.
        * @see https://pkg.go.dev/os/#MkdirAll
    **/
    static public inline function mkdirAll(_path:go.GoString, _perm:go._internal.io.fs.Fs_filemode.FileMode):go.Error return go._internal.os.Os_mkdirall.mkdirAll(_path, _perm);
    /**
        * RemoveAll removes path and any children it contains.
        * It removes everything it can but returns the first error
        * it encounters. If the path does not exist, RemoveAll
        * returns nil (no error).
        * If there is an error, it will be of type *PathError.
        * @see https://pkg.go.dev/os/#RemoveAll
    **/
    static public inline function removeAll(_path:go.GoString):go.Error return go._internal.os.Os_removeall.removeAll(_path);
    /**
        * IsPathSeparator reports whether c is a directory separator character.
        * @see https://pkg.go.dev/os/#IsPathSeparator
    **/
    static public inline function isPathSeparator(_c:go.GoUInt8):Bool return go._internal.os.Os_ispathseparator.isPathSeparator(_c);
    /**
        * Pipe returns a connected pair of Files; reads from r return bytes written to w.
        * It returns the files and an error, if any.
        * @see https://pkg.go.dev/os/#Pipe
    **/
    static public inline function pipe():{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Ref<go._internal.os.Os_file.File>; var _2 : go.Error; } return go._internal.os.Os_pipe.pipe();
    /**
        * Getuid returns the numeric user id of the caller.
        * 
        * On Windows, it returns -1.
        * @see https://pkg.go.dev/os/#Getuid
    **/
    static public inline function getuid():go.GoInt return go._internal.os.Os_getuid.getuid();
    /**
        * Geteuid returns the numeric effective user id of the caller.
        * 
        * On Windows, it returns -1.
        * @see https://pkg.go.dev/os/#Geteuid
    **/
    static public inline function geteuid():go.GoInt return go._internal.os.Os_geteuid.geteuid();
    /**
        * Getgid returns the numeric group id of the caller.
        * 
        * On Windows, it returns -1.
        * @see https://pkg.go.dev/os/#Getgid
    **/
    static public inline function getgid():go.GoInt return go._internal.os.Os_getgid.getgid();
    /**
        * Getegid returns the numeric effective group id of the caller.
        * 
        * On Windows, it returns -1.
        * @see https://pkg.go.dev/os/#Getegid
    **/
    static public inline function getegid():go.GoInt return go._internal.os.Os_getegid.getegid();
    /**
        * Getgroups returns a list of the numeric ids of groups that the caller belongs to.
        * 
        * On Windows, it returns syscall.EWINDOWS. See the os/user package
        * for a possible alternative.
        * @see https://pkg.go.dev/os/#Getgroups
    **/
    static public inline function getgroups():{ var _0 : go.Slice<go.GoInt>; var _1 : go.Error; } return go._internal.os.Os_getgroups.getgroups();
    /**
        * Exit causes the current program to exit with the given status code.
        * Conventionally, code zero indicates success, non-zero an error.
        * The program terminates immediately; deferred functions are not run.
        * 
        * For portability, the status code should be in the range [0, 125].
        * @see https://pkg.go.dev/os/#Exit
    **/
    static public inline function exit(_code:go.GoInt):Void go._internal.os.Os_exit.exit(_code);
    /**
        * Stat returns a FileInfo describing the named file.
        * If there is an error, it will be of type *PathError.
        * @see https://pkg.go.dev/os/#Stat
    **/
    static public inline function stat(_name:go.GoString):{ var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; } return go._internal.os.Os_stat.stat(_name);
    /**
        * Lstat returns a FileInfo describing the named file.
        * If the file is a symbolic link, the returned FileInfo
        * describes the symbolic link. Lstat makes no attempt to follow the link.
        * If there is an error, it will be of type *PathError.
        * @see https://pkg.go.dev/os/#Lstat
    **/
    static public inline function lstat(_name:go.GoString):{ var _0 : go._internal.io.fs.Fs_fileinfo.FileInfo; var _1 : go.Error; } return go._internal.os.Os_lstat.lstat(_name);
    /**
        * Hostname returns the host name reported by the kernel.
        * @see https://pkg.go.dev/os/#Hostname
    **/
    static public inline function hostname():{ var _0 : go.GoString; var _1 : go.Error; } return go._internal.os.Os_hostname.hostname();
    /**
        * CreateTemp creates a new temporary file in the directory dir,
        * opens the file for reading and writing, and returns the resulting file.
        * The filename is generated by taking pattern and adding a random string to the end.
        * If pattern includes a "*", the random string replaces the last "*".
        * If dir is the empty string, CreateTemp uses the default directory for temporary files, as returned by TempDir.
        * Multiple programs or goroutines calling CreateTemp simultaneously will not choose the same file.
        * The caller can use the file's Name method to find the pathname of the file.
        * It is the caller's responsibility to remove the file when it is no longer needed.
        * @see https://pkg.go.dev/os/#CreateTemp
    **/
    static public inline function createTemp(_dir:go.GoString, _pattern:go.GoString):{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } return go._internal.os.Os_createtemp.createTemp(_dir, _pattern);
    /**
        * MkdirTemp creates a new temporary directory in the directory dir
        * and returns the pathname of the new directory.
        * The new directory's name is generated by adding a random string to the end of pattern.
        * If pattern includes a "*", the random string replaces the last "*" instead.
        * If dir is the empty string, MkdirTemp uses the default directory for temporary files, as returned by TempDir.
        * Multiple programs or goroutines calling MkdirTemp simultaneously will not choose the same directory.
        * It is the caller's responsibility to remove the directory when it is no longer needed.
        * @see https://pkg.go.dev/os/#MkdirTemp
    **/
    static public inline function mkdirTemp(_dir:go.GoString, _pattern:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } return go._internal.os.Os_mkdirtemp.mkdirTemp(_dir, _pattern);
    /**
        * Getpagesize returns the underlying system's memory page size.
        * @see https://pkg.go.dev/os/#Getpagesize
    **/
    static public inline function getpagesize():go.GoInt return go._internal.os.Os_getpagesize.getpagesize();
    /**
        * SameFile reports whether fi1 and fi2 describe the same file.
        * For example, on Unix this means that the device and inode fields
        * of the two underlying structures are identical; on other systems
        * the decision may be based on the path names.
        * SameFile only applies to results returned by this package's Stat.
        * It returns false in other cases.
        * @see https://pkg.go.dev/os/#SameFile
    **/
    static public inline function sameFile(_fi1:go._internal.io.fs.Fs_fileinfo.FileInfo, _fi2:go._internal.io.fs.Fs_fileinfo.FileInfo):Bool return go._internal.os.Os_samefile.sameFile(_fi1, _fi2);
}
