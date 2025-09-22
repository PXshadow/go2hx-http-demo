package go.syscall;
/**
    
    
    
**/
var aF_UNSPEC : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var aF_UNIX : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var aF_INET : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var aF_INET6 : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var sOCK_STREAM : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var sOCK_DGRAM : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var sOCK_RAW : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var sOCK_SEQPACKET : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var iPPROTO_IP : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var iPPROTO_IPV4 : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var iPPROTO_IPV6 : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var iPPROTO_TCP : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var iPPROTO_UDP : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var iPV6_V6ONLY : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var sOMAXCONN : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var sO_ERROR : go.GoUInt64 = (0 : go.GoUInt64);
/**
    * Misc constants expected by package net but not supported.
    
    
**/
var f_DUPFD_CLOEXEC : go.GoUInt64 = (0 : go.GoUInt64);
/**
    * Misc constants expected by package net but not supported.
    
    * unsupported
**/
var sYS_FCNTL : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var pathMax : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var sIGCHLD : Signal = ((0 : go.GoInt) : go._internal.syscall.Syscall_signal.Signal);
/**
    
    
    
**/
var sIGINT : Signal = ((0 : go.GoInt) : go._internal.syscall.Syscall_signal.Signal);
/**
    
    
    
**/
var sIGKILL : Signal = ((0 : go.GoInt) : go._internal.syscall.Syscall_signal.Signal);
/**
    
    
    
**/
var sIGTRAP : Signal = ((0 : go.GoInt) : go._internal.syscall.Syscall_signal.Signal);
/**
    
    
    
**/
var sIGQUIT : Signal = ((0 : go.GoInt) : go._internal.syscall.Syscall_signal.Signal);
/**
    
    
    
**/
var sIGTERM : Signal = ((0 : go.GoInt) : go._internal.syscall.Syscall_signal.Signal);
/**
    
    
    
**/
var stdin : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var stdout : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var stderr : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var o_RDONLY : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var o_WRONLY : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var o_RDWR : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var o_CREAT : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var o_CREATE : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var o_TRUNC : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var o_APPEND : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var o_EXCL : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var o_SYNC : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var o_CLOEXEC : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var f_DUPFD : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var f_GETFD : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var f_SETFD : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var f_GETFL : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var f_SETFL : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var f_GETOWN : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var f_SETOWN : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var f_GETLK : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var f_SETLK : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var f_SETLKW : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var f_RGETLK : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var f_RSETLK : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var f_CNVT : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var f_RSETLKW : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var f_RDLCK : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var f_WRLCK : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var f_UNLCK : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var f_UNLKSYS : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IFMT : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IFSHM_SYSV : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IFSEMA : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IFCOND : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IFMUTEX : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IFSHM : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IFBOUNDSOCK : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IFSOCKADDR : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IFDSOCK : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IFSOCK : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IFLNK : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IFREG : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IFBLK : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IFDIR : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IFCHR : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IFIFO : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_UNSUP : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_ISUID : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_ISGID : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_ISVTX : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IREAD : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IWRITE : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IEXEC : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IRWXU : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IRUSR : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IWUSR : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IXUSR : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IRWXG : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IRGRP : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IWGRP : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IXGRP : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IRWXO : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IROTH : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IWOTH : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var s_IXOTH : go.GoUInt64 = (0 : go.GoUInt64);
/**
    
    
    
**/
var forkLock(get, set) : go._internal.sync.Sync_rwmutex.RWMutex;
private function get_forkLock():go._internal.sync.Sync_rwmutex.RWMutex return go._internal.syscall.Syscall_forklock.forkLock;
private function set_forkLock(v:go._internal.sync.Sync_rwmutex.RWMutex):go._internal.sync.Sync_rwmutex.RWMutex {
    go._internal.syscall.Syscall_forklock.forkLock = v;
    return v;
}
/**
    
    
    
**/
var implementsGetwd : Bool = false;
/**
    * native_client/src/trusted/service_runtime/include/sys/errno.h
    * The errors are mainly copied from Linux.
    
    *  Operation not permitted 
**/
var ePERM : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  No such file or directory 
**/
var eNOENT : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  No such process 
**/
var eSRCH : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Interrupted system call 
**/
var eINTR : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  I/O error 
**/
var eIO : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  No such device or address 
**/
var eNXIO : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Argument list too long 
**/
var e2BIG : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Exec format error 
**/
var eNOEXEC : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Bad file number 
**/
var eBADF : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  No child processes 
**/
var eCHILD : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Try again 
**/
var eAGAIN : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Out of memory 
**/
var eNOMEM : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Permission denied 
**/
var eACCES : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Bad address 
**/
var eFAULT : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Device or resource busy 
**/
var eBUSY : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  File exists 
**/
var eEXIST : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Cross-device link 
**/
var eXDEV : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  No such device 
**/
var eNODEV : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Not a directory 
**/
var eNOTDIR : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Is a directory 
**/
var eISDIR : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Invalid argument 
**/
var eINVAL : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  File table overflow 
**/
var eNFILE : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Too many open files 
**/
var eMFILE : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Not a typewriter 
**/
var eNOTTY : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  File too large 
**/
var eFBIG : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  No space left on device 
**/
var eNOSPC : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Illegal seek 
**/
var eSPIPE : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Read-only file system 
**/
var eROFS : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Too many links 
**/
var eMLINK : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Broken pipe 
**/
var ePIPE : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  File name too long 
**/
var eNAMETOOLONG : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Function not implemented 
**/
var eNOSYS : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Quota exceeded 
**/
var eDQUOT : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Math arg out of domain of func 
**/
var eDOM : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Math result not representable 
**/
var eRANGE : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Deadlock condition 
**/
var eDEADLK : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  No record locks available 
**/
var eNOLCK : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Directory not empty 
**/
var eNOTEMPTY : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Too many symbolic links 
**/
var eLOOP : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  No message of desired type 
**/
var eNOMSG : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Identifier removed 
**/
var eIDRM : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Channel number out of range 
**/
var eCHRNG : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Level 2 not synchronized 
**/
var eL2NSYNC : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Level 3 halted 
**/
var eL3HLT : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Level 3 reset 
**/
var eL3RST : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Link number out of range 
**/
var eLNRNG : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Protocol driver not attached 
**/
var eUNATCH : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  No CSI structure available 
**/
var eNOCSI : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Level 2 halted 
**/
var eL2HLT : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Invalid exchange 
**/
var eBADE : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Invalid request descriptor 
**/
var eBADR : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Exchange full 
**/
var eXFULL : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  No anode 
**/
var eNOANO : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Invalid request code 
**/
var eBADRQC : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Invalid slot 
**/
var eBADSLT : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  File locking deadlock error 
**/
var eDEADLOCK : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Bad font file fmt 
**/
var eBFONT : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Device not a stream 
**/
var eNOSTR : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  No data (for no delay io) 
**/
var eNODATA : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Timer expired 
**/
var eTIME : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Out of streams resources 
**/
var eNOSR : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Machine is not on the network 
**/
var eNONET : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Package not installed 
**/
var eNOPKG : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  The object is remote 
**/
var eREMOTE : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  The link has been severed 
**/
var eNOLINK : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Advertise error 
**/
var eADV : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Srmount error 
**/
var eSRMNT : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Communication error on send 
**/
var eCOMM : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Protocol error 
**/
var ePROTO : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Multihop attempted 
**/
var eMULTIHOP : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Cross mount point (not really error) 
**/
var eDOTDOT : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Trying to read unreadable message 
**/
var eBADMSG : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Value too large for defined data type 
**/
var eOVERFLOW : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Given log. name not unique 
**/
var eNOTUNIQ : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  f.d. invalid for this operation 
**/
var eBADFD : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Remote address changed 
**/
var eREMCHG : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Can't access a needed shared lib 
**/
var eLIBACC : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Accessing a corrupted shared lib 
**/
var eLIBBAD : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  .lib section in a.out corrupted 
**/
var eLIBSCN : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Attempting to link in too many libs 
**/
var eLIBMAX : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Attempting to exec a shared library 
**/
var eLIBEXEC : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    
**/
var eILSEQ : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    
**/
var eUSERS : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Socket operation on non-socket 
**/
var eNOTSOCK : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Destination address required 
**/
var eDESTADDRREQ : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Message too long 
**/
var eMSGSIZE : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Protocol wrong type for socket 
**/
var ePROTOTYPE : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Protocol not available 
**/
var eNOPROTOOPT : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Unknown protocol 
**/
var ePROTONOSUPPORT : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Socket type not supported 
**/
var eSOCKTNOSUPPORT : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Operation not supported on transport endpoint 
**/
var eOPNOTSUPP : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Protocol family not supported 
**/
var ePFNOSUPPORT : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Address family not supported by protocol family 
**/
var eAFNOSUPPORT : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Address already in use 
**/
var eADDRINUSE : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Address not available 
**/
var eADDRNOTAVAIL : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Network interface is not configured 
**/
var eNETDOWN : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Network is unreachable 
**/
var eNETUNREACH : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    
**/
var eNETRESET : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Connection aborted 
**/
var eCONNABORTED : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Connection reset by peer 
**/
var eCONNRESET : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  No buffer space available 
**/
var eNOBUFS : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Socket is already connected 
**/
var eISCONN : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Socket is not connected 
**/
var eNOTCONN : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Can't send after socket shutdown 
**/
var eSHUTDOWN : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    
**/
var eTOOMANYREFS : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Connection timed out 
**/
var eTIMEDOUT : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Connection refused 
**/
var eCONNREFUSED : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Host is down 
**/
var eHOSTDOWN : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Host is unreachable 
**/
var eHOSTUNREACH : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Socket already connected 
**/
var eALREADY : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Connection already in progress 
**/
var eINPROGRESS : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    
**/
var eSTALE : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Not supported 
**/
var eNOTSUP : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  No medium (in tape drive) 
**/
var eNOMEDIUM : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Operation canceled. 
**/
var eCANCELED : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Inode is remote (not really error) 
**/
var eLBIN : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Inappropriate file type or format 
**/
var eFTYPE : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  No more files 
**/
var eNMFILE : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    
**/
var ePROCLIM : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  No such host or network path 
**/
var eNOSHARE : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Filename exists with different case 
**/
var eCASECLASH : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * TODO: Auto-generate some day. (Hard-coded in binaries so not likely to change.)
    
    *  Operation would block 
**/
var eWOULDBLOCK : Errno = (new go.GoUIntptr(0) : go._internal.syscall.Syscall_errno.Errno);
/**
    * A RawConn is a raw network connection.
    
    
    * @see https://pkg.go.dev/syscall/#RawConn
**/
@:eager typedef RawConn = go._internal.syscall.Syscall_rawconn.RawConn;
/**
    * Conn is implemented by some types in the net and os packages to provide
    * access to the underlying file descriptor or handle.
    
    
    * @see https://pkg.go.dev/syscall/#Conn
**/
@:eager typedef Conn = go._internal.syscall.Syscall_conn.Conn;
/**
    
    
    
    * @see https://pkg.go.dev/syscall/#SockaddrInet4
**/
@:eager typedef SockaddrInet4 = go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4;
/**
    
    
    
    * @see https://pkg.go.dev/syscall/#SockaddrInet6
**/
@:eager typedef SockaddrInet6 = go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6;
/**
    
    
    
    * @see https://pkg.go.dev/syscall/#SockaddrUnix
**/
@:eager typedef SockaddrUnix = go._internal.syscall.Syscall_sockaddrunix.SockaddrUnix;
/**
    
    
    
    * @see https://pkg.go.dev/syscall/#Dirent
**/
@:eager typedef Dirent = go._internal.syscall.Syscall_dirent.Dirent;
/**
    
    
    
    * @see https://pkg.go.dev/syscall/#Stat_t
**/
@:eager typedef Stat_t = go._internal.syscall.Syscall_stat_t.Stat_t;
/**
    * XXX made up
    
    
    * @see https://pkg.go.dev/syscall/#Rusage
**/
@:eager typedef Rusage = go._internal.syscall.Syscall_rusage.Rusage;
/**
    * XXX made up
    
    
    * @see https://pkg.go.dev/syscall/#ProcAttr
**/
@:eager typedef ProcAttr = go._internal.syscall.Syscall_procattr.ProcAttr;
/**
    
    
    
    * @see https://pkg.go.dev/syscall/#SysProcAttr
**/
@:eager typedef SysProcAttr = go._internal.syscall.Syscall_sysprocattr.SysProcAttr;
/**
    
    
    * dummy
    * @see https://pkg.go.dev/syscall/#Iovec
**/
@:eager typedef Iovec = go._internal.syscall.Syscall_iovec.Iovec;
/**
    
    
    
    * @see https://pkg.go.dev/syscall/#Timespec
**/
@:eager typedef Timespec = go._internal.syscall.Syscall_timespec.Timespec;
/**
    
    
    
    * @see https://pkg.go.dev/syscall/#Timeval
**/
@:eager typedef Timeval = go._internal.syscall.Syscall_timeval.Timeval;
/**
    
    * @see https://pkg.go.dev/syscall/#Sockaddr
**/
@:eager typedef Sockaddr = go._internal.syscall.Syscall_sockaddr.Sockaddr;
/**
    * An Errno is an unsigned number describing an error condition.
    * It implements the error interface. The zero Errno is by convention
    * a non-error, so code to convert from Errno to error should use:
    * 
    * 	err = nil
    * 	if errno != 0 {
    * 		err = errno
    * 	}
    * 
    * Errno values can be tested against error values using errors.Is.
    * For example:
    * 
    * 	_, _, err := syscall.Syscall(...)
    * 	if errors.Is(err, fs.ErrNotExist) ...
    * @see https://pkg.go.dev/syscall/#Errno
**/
@:eager typedef Errno = go._internal.syscall.Syscall_errno.Errno;
/**
    * A Signal is a number describing a process signal.
    * It implements the os.Signal interface.
    * @see https://pkg.go.dev/syscall/#Signal
**/
@:eager typedef Signal = go._internal.syscall.Syscall_signal.Signal;
/**
    
    * @see https://pkg.go.dev/syscall/#WaitStatus
**/
@:eager typedef WaitStatus = go._internal.syscall.Syscall_waitstatus.WaitStatus;
@:eager typedef SockaddrInet4_asInterface = go._internal.syscall.Syscall_sockaddrinet4_asinterface.SockaddrInet4_asInterface;
@:eager typedef SockaddrInet4Pointer = go._internal.syscall.Syscall_sockaddrinet4pointer.SockaddrInet4Pointer;
@:eager typedef SockaddrInet6_asInterface = go._internal.syscall.Syscall_sockaddrinet6_asinterface.SockaddrInet6_asInterface;
@:eager typedef SockaddrInet6Pointer = go._internal.syscall.Syscall_sockaddrinet6pointer.SockaddrInet6Pointer;
@:eager typedef SockaddrUnix_asInterface = go._internal.syscall.Syscall_sockaddrunix_asinterface.SockaddrUnix_asInterface;
@:eager typedef SockaddrUnixPointer = go._internal.syscall.Syscall_sockaddrunixpointer.SockaddrUnixPointer;
@:eager typedef Dirent_asInterface = go._internal.syscall.Syscall_dirent_asinterface.Dirent_asInterface;
@:eager typedef DirentPointer = go._internal.syscall.Syscall_direntpointer.DirentPointer;
@:eager typedef Stat_t_asInterface = go._internal.syscall.Syscall_stat_t_asinterface.Stat_t_asInterface;
@:eager typedef Stat_tPointer = go._internal.syscall.Syscall_stat_tpointer.Stat_tPointer;
@:eager typedef Rusage_asInterface = go._internal.syscall.Syscall_rusage_asinterface.Rusage_asInterface;
@:eager typedef RusagePointer = go._internal.syscall.Syscall_rusagepointer.RusagePointer;
@:eager typedef ProcAttr_asInterface = go._internal.syscall.Syscall_procattr_asinterface.ProcAttr_asInterface;
@:eager typedef ProcAttrPointer = go._internal.syscall.Syscall_procattrpointer.ProcAttrPointer;
@:eager typedef SysProcAttr_asInterface = go._internal.syscall.Syscall_sysprocattr_asinterface.SysProcAttr_asInterface;
@:eager typedef SysProcAttrPointer = go._internal.syscall.Syscall_sysprocattrpointer.SysProcAttrPointer;
@:eager typedef Iovec_asInterface = go._internal.syscall.Syscall_iovec_asinterface.Iovec_asInterface;
@:eager typedef IovecPointer = go._internal.syscall.Syscall_iovecpointer.IovecPointer;
@:eager typedef Timespec_asInterface = go._internal.syscall.Syscall_timespec_asinterface.Timespec_asInterface;
@:eager typedef TimespecPointer = go._internal.syscall.Syscall_timespecpointer.TimespecPointer;
@:eager typedef Timeval_asInterface = go._internal.syscall.Syscall_timeval_asinterface.Timeval_asInterface;
@:eager typedef TimevalPointer = go._internal.syscall.Syscall_timevalpointer.TimevalPointer;
@:eager typedef Sockaddr_asInterface = go._internal.syscall.Syscall_sockaddr_asinterface.Sockaddr_asInterface;
@:eager typedef SockaddrPointer = go._internal.syscall.Syscall_sockaddrpointer.SockaddrPointer;
@:eager typedef Errno_asInterface = go._internal.syscall.Syscall_errno_asinterface.Errno_asInterface;
@:eager typedef ErrnoPointer = go._internal.syscall.Syscall_errnopointer.ErrnoPointer;
@:eager typedef Signal_asInterface = go._internal.syscall.Syscall_signal_asinterface.Signal_asInterface;
@:eager typedef SignalPointer = go._internal.syscall.Syscall_signalpointer.SignalPointer;
@:eager typedef WaitStatus_asInterface = go._internal.syscall.Syscall_waitstatus_asinterface.WaitStatus_asInterface;
@:eager typedef WaitStatusPointer = go._internal.syscall.Syscall_waitstatuspointer.WaitStatusPointer;
@:eager typedef SockaddrInet4Pointer_asInterface = go._internal.syscall.Syscall_sockaddrinet4pointer_asinterface.SockaddrInet4Pointer_asInterface;
@:eager typedef SockaddrInet4PointerPointer = go._internal.syscall.Syscall_sockaddrinet4pointerpointer.SockaddrInet4PointerPointer;
@:eager typedef SockaddrInet6Pointer_asInterface = go._internal.syscall.Syscall_sockaddrinet6pointer_asinterface.SockaddrInet6Pointer_asInterface;
@:eager typedef SockaddrInet6PointerPointer = go._internal.syscall.Syscall_sockaddrinet6pointerpointer.SockaddrInet6PointerPointer;
@:eager typedef SockaddrUnixPointer_asInterface = go._internal.syscall.Syscall_sockaddrunixpointer_asinterface.SockaddrUnixPointer_asInterface;
@:eager typedef SockaddrUnixPointerPointer = go._internal.syscall.Syscall_sockaddrunixpointerpointer.SockaddrUnixPointerPointer;
@:eager typedef DirentPointer_asInterface = go._internal.syscall.Syscall_direntpointer_asinterface.DirentPointer_asInterface;
@:eager typedef DirentPointerPointer = go._internal.syscall.Syscall_direntpointerpointer.DirentPointerPointer;
@:eager typedef Stat_tPointer_asInterface = go._internal.syscall.Syscall_stat_tpointer_asinterface.Stat_tPointer_asInterface;
@:eager typedef Stat_tPointerPointer = go._internal.syscall.Syscall_stat_tpointerpointer.Stat_tPointerPointer;
@:eager typedef RusagePointer_asInterface = go._internal.syscall.Syscall_rusagepointer_asinterface.RusagePointer_asInterface;
@:eager typedef RusagePointerPointer = go._internal.syscall.Syscall_rusagepointerpointer.RusagePointerPointer;
@:eager typedef ProcAttrPointer_asInterface = go._internal.syscall.Syscall_procattrpointer_asinterface.ProcAttrPointer_asInterface;
@:eager typedef ProcAttrPointerPointer = go._internal.syscall.Syscall_procattrpointerpointer.ProcAttrPointerPointer;
@:eager typedef SysProcAttrPointer_asInterface = go._internal.syscall.Syscall_sysprocattrpointer_asinterface.SysProcAttrPointer_asInterface;
@:eager typedef SysProcAttrPointerPointer = go._internal.syscall.Syscall_sysprocattrpointerpointer.SysProcAttrPointerPointer;
@:eager typedef IovecPointer_asInterface = go._internal.syscall.Syscall_iovecpointer_asinterface.IovecPointer_asInterface;
@:eager typedef IovecPointerPointer = go._internal.syscall.Syscall_iovecpointerpointer.IovecPointerPointer;
@:eager typedef TimespecPointer_asInterface = go._internal.syscall.Syscall_timespecpointer_asinterface.TimespecPointer_asInterface;
@:eager typedef TimespecPointerPointer = go._internal.syscall.Syscall_timespecpointerpointer.TimespecPointerPointer;
@:eager typedef TimevalPointer_asInterface = go._internal.syscall.Syscall_timevalpointer_asinterface.TimevalPointer_asInterface;
@:eager typedef TimevalPointerPointer = go._internal.syscall.Syscall_timevalpointerpointer.TimevalPointerPointer;
@:eager typedef SockaddrPointer_asInterface = go._internal.syscall.Syscall_sockaddrpointer_asinterface.SockaddrPointer_asInterface;
@:eager typedef SockaddrPointerPointer = go._internal.syscall.Syscall_sockaddrpointerpointer.SockaddrPointerPointer;
@:eager typedef ErrnoPointer_asInterface = go._internal.syscall.Syscall_errnopointer_asinterface.ErrnoPointer_asInterface;
@:eager typedef ErrnoPointerPointer = go._internal.syscall.Syscall_errnopointerpointer.ErrnoPointerPointer;
@:eager typedef SignalPointer_asInterface = go._internal.syscall.Syscall_signalpointer_asinterface.SignalPointer_asInterface;
@:eager typedef SignalPointerPointer = go._internal.syscall.Syscall_signalpointerpointer.SignalPointerPointer;
@:eager typedef WaitStatusPointer_asInterface = go._internal.syscall.Syscall_waitstatuspointer_asinterface.WaitStatusPointer_asInterface;
@:eager typedef WaitStatusPointerPointer = go._internal.syscall.Syscall_waitstatuspointerpointer.WaitStatusPointerPointer;
/**
    * Package syscall contains an interface to the low-level operating system
    * primitives. The details vary depending on the underlying system, and
    * by default, godoc will display the syscall documentation for the current
    * system. If you want godoc to display syscall documentation for another
    * system, set $GOOS and $GOARCH to the desired system. For example, if
    * you want to view documentation for freebsd/arm on linux/amd64, set $GOOS
    * to freebsd and $GOARCH to arm.
    * The primary use of syscall is inside other packages that provide a more
    * portable interface to the system, such as "os", "time" and "net".  Use
    * those packages rather than this one if you can.
    * For details of the functions and data types in this package consult
    * the manuals for the appropriate operating system.
    * These calls return err == nil to indicate success; otherwise
    * err is an operating system error describing the failure.
    * On most systems, that error has type syscall.Errno.
    * 
    * Deprecated: this package is locked down. Callers should use the
    * corresponding package in the golang.org/x/sys repository instead.
    * That is also where updates required by new systems or versions
    * should be applied. See https://golang.org/s/go1.4-syscall for more
    * information.
**/
class Syscall {
    /**
        * ParseDirent parses up to max directory entries in buf,
        * appending the names to names. It returns the number of
        * bytes consumed from buf, the number of entries added
        * to names, and the new names slice.
        * @see https://pkg.go.dev/syscall/#ParseDirent
    **/
    static public inline function parseDirent(_buf:go.Slice<go.GoUInt8>, _max:go.GoInt, _names:go.Slice<go.GoString>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Slice<go.GoString>; } return go._internal.syscall.Syscall_parsedirent.parseDirent(_buf, _max, _names);
    /**
        
        * @see https://pkg.go.dev/syscall/#Unsetenv
    **/
    static public inline function unsetenv(_key:go.GoString):go.Error return go._internal.syscall.Syscall_unsetenv.unsetenv(_key);
    /**
        
        * @see https://pkg.go.dev/syscall/#Getenv
    **/
    static public inline function getenv(_key:go.GoString):{ var _0 : go.GoString; var _1 : Bool; } return go._internal.syscall.Syscall_getenv.getenv(_key);
    /**
        
        * @see https://pkg.go.dev/syscall/#Setenv
    **/
    static public inline function setenv(_key:go.GoString, _value:go.GoString):go.Error return go._internal.syscall.Syscall_setenv.setenv(_key, _value);
    /**
        
        * @see https://pkg.go.dev/syscall/#Clearenv
    **/
    static public inline function clearenv():Void go._internal.syscall.Syscall_clearenv.clearenv();
    /**
        
        * @see https://pkg.go.dev/syscall/#Environ_
    **/
    static public inline function environ_():go.Slice<go.GoString> return go._internal.syscall.Syscall_environ_.environ_();
    /**
        
        * @see https://pkg.go.dev/syscall/#Open
    **/
    static public inline function open(_path:go.GoString, _openmode:go.GoInt, _perm:go.GoUInt32):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.syscall.Syscall_open.open(_path, _openmode, _perm);
    /**
        
        * @see https://pkg.go.dev/syscall/#Close
    **/
    static public inline function close(_fd:go.GoInt):go.Error return go._internal.syscall.Syscall_close.close(_fd);
    /**
        
        * @see https://pkg.go.dev/syscall/#CloseOnExec
    **/
    static public inline function closeOnExec(_fd:go.GoInt):Void go._internal.syscall.Syscall_closeonexec.closeOnExec(_fd);
    /**
        
        * @see https://pkg.go.dev/syscall/#Mkdir
    **/
    static public inline function mkdir(_path:go.GoString, _perm:go.GoUInt32):go.Error return go._internal.syscall.Syscall_mkdir.mkdir(_path, _perm);
    /**
        
        * @see https://pkg.go.dev/syscall/#ReadDirent
    **/
    static public inline function readDirent(_fd:go.GoInt, _buf:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.syscall.Syscall_readdirent.readDirent(_fd, _buf);
    /**
        
        * @see https://pkg.go.dev/syscall/#Stat
    **/
    static public inline function stat(_path:go.GoString, _st:go.Ref<go._internal.syscall.Syscall_stat_t.Stat_t>):go.Error return go._internal.syscall.Syscall_stat.stat(_path, _st);
    /**
        
        * @see https://pkg.go.dev/syscall/#Lstat
    **/
    static public inline function lstat(_path:go.GoString, _st:go.Ref<go._internal.syscall.Syscall_stat_t.Stat_t>):go.Error return go._internal.syscall.Syscall_lstat.lstat(_path, _st);
    /**
        
        * @see https://pkg.go.dev/syscall/#Fstat
    **/
    static public inline function fstat(_fd:go.GoInt, _st:go.Ref<go._internal.syscall.Syscall_stat_t.Stat_t>):go.Error return go._internal.syscall.Syscall_fstat.fstat(_fd, _st);
    /**
        
        * @see https://pkg.go.dev/syscall/#Unlink
    **/
    static public inline function unlink(_path:go.GoString):go.Error return go._internal.syscall.Syscall_unlink.unlink(_path);
    /**
        
        * @see https://pkg.go.dev/syscall/#Rmdir
    **/
    static public inline function rmdir(_path:go.GoString):go.Error return go._internal.syscall.Syscall_rmdir.rmdir(_path);
    /**
        
        * @see https://pkg.go.dev/syscall/#Chmod
    **/
    static public inline function chmod(_path:go.GoString, _mode:go.GoUInt32):go.Error return go._internal.syscall.Syscall_chmod.chmod(_path, _mode);
    /**
        
        * @see https://pkg.go.dev/syscall/#Fchmod
    **/
    static public inline function fchmod(_fd:go.GoInt, _mode:go.GoUInt32):go.Error return go._internal.syscall.Syscall_fchmod.fchmod(_fd, _mode);
    /**
        
        * @see https://pkg.go.dev/syscall/#Chown
    **/
    static public inline function chown(_path:go.GoString, _uid:go.GoInt, _gid:go.GoInt):go.Error return go._internal.syscall.Syscall_chown.chown(_path, _uid, _gid);
    /**
        
        * @see https://pkg.go.dev/syscall/#Fchown
    **/
    static public inline function fchown(_fd:go.GoInt, _uid:go.GoInt, _gid:go.GoInt):go.Error return go._internal.syscall.Syscall_fchown.fchown(_fd, _uid, _gid);
    /**
        
        * @see https://pkg.go.dev/syscall/#Lchown
    **/
    static public inline function lchown(_path:go.GoString, _uid:go.GoInt, _gid:go.GoInt):go.Error return go._internal.syscall.Syscall_lchown.lchown(_path, _uid, _gid);
    /**
        
        * @see https://pkg.go.dev/syscall/#UtimesNano
    **/
    static public inline function utimesNano(_path:go.GoString, _ts:go.Slice<go._internal.syscall.Syscall_timespec.Timespec>):go.Error return go._internal.syscall.Syscall_utimesnano.utimesNano(_path, _ts);
    /**
        
        * @see https://pkg.go.dev/syscall/#Rename
    **/
    static public inline function rename(_from:go.GoString, _to:go.GoString):go.Error return go._internal.syscall.Syscall_rename.rename(_from, _to);
    /**
        
        * @see https://pkg.go.dev/syscall/#Truncate
    **/
    static public inline function truncate(_path:go.GoString, _length:go.GoInt64):go.Error return go._internal.syscall.Syscall_truncate.truncate(_path, _length);
    /**
        
        * @see https://pkg.go.dev/syscall/#Ftruncate
    **/
    static public inline function ftruncate(_fd:go.GoInt, _length:go.GoInt64):go.Error return go._internal.syscall.Syscall_ftruncate.ftruncate(_fd, _length);
    /**
        
        * @see https://pkg.go.dev/syscall/#Getcwd
    **/
    static public inline function getcwd(_buf:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.syscall.Syscall_getcwd.getcwd(_buf);
    /**
        
        * @see https://pkg.go.dev/syscall/#Chdir
    **/
    static public inline function chdir(_path:go.GoString):go.Error return go._internal.syscall.Syscall_chdir.chdir(_path);
    /**
        
        * @see https://pkg.go.dev/syscall/#Fchdir
    **/
    static public inline function fchdir(_fd:go.GoInt):go.Error return go._internal.syscall.Syscall_fchdir.fchdir(_fd);
    /**
        
        * @see https://pkg.go.dev/syscall/#Readlink
    **/
    static public inline function readlink(_path:go.GoString, _buf:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.syscall.Syscall_readlink.readlink(_path, _buf);
    /**
        
        * @see https://pkg.go.dev/syscall/#Link
    **/
    static public inline function link(_path:go.GoString, _link:go.GoString):go.Error return go._internal.syscall.Syscall_link.link(_path, _link);
    /**
        
        * @see https://pkg.go.dev/syscall/#Symlink
    **/
    static public inline function symlink(_path:go.GoString, _link:go.GoString):go.Error return go._internal.syscall.Syscall_symlink.symlink(_path, _link);
    /**
        
        * @see https://pkg.go.dev/syscall/#Fsync
    **/
    static public inline function fsync(_fd:go.GoInt):go.Error return go._internal.syscall.Syscall_fsync.fsync(_fd);
    /**
        
        * @see https://pkg.go.dev/syscall/#Read
    **/
    static public inline function read(_fd:go.GoInt, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.syscall.Syscall_read.read(_fd, _b);
    /**
        
        * @see https://pkg.go.dev/syscall/#Write
    **/
    static public inline function write(_fd:go.GoInt, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.syscall.Syscall_write.write(_fd, _b);
    /**
        
        * @see https://pkg.go.dev/syscall/#Pread
    **/
    static public inline function pread(_fd:go.GoInt, _b:go.Slice<go.GoUInt8>, _offset:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.syscall.Syscall_pread.pread(_fd, _b, _offset);
    /**
        
        * @see https://pkg.go.dev/syscall/#Pwrite
    **/
    static public inline function pwrite(_fd:go.GoInt, _b:go.Slice<go.GoUInt8>, _offset:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.syscall.Syscall_pwrite.pwrite(_fd, _b, _offset);
    /**
        
        * @see https://pkg.go.dev/syscall/#Seek
    **/
    static public inline function seek(_fd:go.GoInt, _offset:go.GoInt64, _whence:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } return go._internal.syscall.Syscall_seek.seek(_fd, _offset, _whence);
    /**
        
        * @see https://pkg.go.dev/syscall/#Dup
    **/
    static public inline function dup(_fd:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.syscall.Syscall_dup.dup(_fd);
    /**
        
        * @see https://pkg.go.dev/syscall/#Dup2
    **/
    static public inline function dup2(_fd:go.GoInt, _newfd:go.GoInt):go.Error return go._internal.syscall.Syscall_dup2.dup2(_fd, _newfd);
    /**
        
        * @see https://pkg.go.dev/syscall/#Pipe
    **/
    static public inline function pipe(_fd:go.Slice<go.GoInt>):go.Error return go._internal.syscall.Syscall_pipe.pipe(_fd);
    /**
        
        * @see https://pkg.go.dev/syscall/#Socket
    **/
    static public inline function socket(_proto:go.GoInt, _sotype:go.GoInt, _unused:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.syscall.Syscall_socket.socket(_proto, _sotype, _unused);
    /**
        
        * @see https://pkg.go.dev/syscall/#Bind
    **/
    static public inline function bind(_fd:go.GoInt, _sa:Sockaddr):go.Error return go._internal.syscall.Syscall_bind.bind(_fd, _sa);
    /**
        
        * @see https://pkg.go.dev/syscall/#StopIO
    **/
    static public inline function stopIO(_fd:go.GoInt):go.Error return go._internal.syscall.Syscall_stopio.stopIO(_fd);
    /**
        
        * @see https://pkg.go.dev/syscall/#Listen
    **/
    static public inline function listen(_fd:go.GoInt, _backlog:go.GoInt):go.Error return go._internal.syscall.Syscall_listen.listen(_fd, _backlog);
    /**
        
        * @see https://pkg.go.dev/syscall/#Accept
    **/
    static public inline function accept(_fd:go.GoInt):{ var _0 : go.GoInt; var _1 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _2 : go.Error; } return go._internal.syscall.Syscall_accept.accept(_fd);
    /**
        
        * @see https://pkg.go.dev/syscall/#Connect
    **/
    static public inline function connect(_fd:go.GoInt, _sa:Sockaddr):go.Error return go._internal.syscall.Syscall_connect.connect(_fd, _sa);
    /**
        
        * @see https://pkg.go.dev/syscall/#Recvfrom
    **/
    static public inline function recvfrom(_fd:go.GoInt, _p:go.Slice<go.GoUInt8>, _flags:go.GoInt):{ var _0 : go.GoInt; var _1 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _2 : go.Error; } return go._internal.syscall.Syscall_recvfrom.recvfrom(_fd, _p, _flags);
    /**
        
        * @see https://pkg.go.dev/syscall/#Sendto
    **/
    static public inline function sendto(_fd:go.GoInt, _p:go.Slice<go.GoUInt8>, _flags:go.GoInt, _to:Sockaddr):go.Error return go._internal.syscall.Syscall_sendto.sendto(_fd, _p, _flags, _to);
    /**
        
        * @see https://pkg.go.dev/syscall/#Recvmsg
    **/
    static public inline function recvmsg(_fd:go.GoInt, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _flags:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _4 : go.Error; } return go._internal.syscall.Syscall_recvmsg.recvmsg(_fd, _p, _oob, _flags);
    /**
        
        * @see https://pkg.go.dev/syscall/#SendmsgN
    **/
    static public inline function sendmsgN(_fd:go.GoInt, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _to:Sockaddr, _flags:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.syscall.Syscall_sendmsgn.sendmsgN(_fd, _p, _oob, _to, _flags);
    /**
        
        * @see https://pkg.go.dev/syscall/#GetsockoptInt
    **/
    static public inline function getsockoptInt(_fd:go.GoInt, _level:go.GoInt, _opt:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.syscall.Syscall_getsockoptint.getsockoptInt(_fd, _level, _opt);
    /**
        
        * @see https://pkg.go.dev/syscall/#SetsockoptInt
    **/
    static public inline function setsockoptInt(_fd:go.GoInt, _level:go.GoInt, _opt:go.GoInt, _value:go.GoInt):go.Error return go._internal.syscall.Syscall_setsockoptint.setsockoptInt(_fd, _level, _opt, _value);
    /**
        
        * @see https://pkg.go.dev/syscall/#SetReadDeadline
    **/
    static public inline function setReadDeadline(_fd:go.GoInt, _t:go.GoInt64):go.Error return go._internal.syscall.Syscall_setreaddeadline.setReadDeadline(_fd, _t);
    /**
        
        * @see https://pkg.go.dev/syscall/#SetWriteDeadline
    **/
    static public inline function setWriteDeadline(_fd:go.GoInt, _t:go.GoInt64):go.Error return go._internal.syscall.Syscall_setwritedeadline.setWriteDeadline(_fd, _t);
    /**
        
        * @see https://pkg.go.dev/syscall/#Shutdown
    **/
    static public inline function shutdown(_fd:go.GoInt, _how:go.GoInt):go.Error return go._internal.syscall.Syscall_shutdown.shutdown(_fd, _how);
    /**
        
        * @see https://pkg.go.dev/syscall/#SetNonblock
    **/
    static public inline function setNonblock(_fd:go.GoInt, _nonblocking:Bool):go.Error return go._internal.syscall.Syscall_setnonblock.setNonblock(_fd, _nonblocking);
    /**
        * StringByteSlice converts a string to a NUL-terminated []byte,
        * If s contains a NUL byte this function panics instead of
        * returning an error.
        * 
        * Deprecated: Use ByteSliceFromString instead.
        * @see https://pkg.go.dev/syscall/#StringByteSlice
    **/
    static public inline function stringByteSlice(_s:go.GoString):go.Slice<go.GoUInt8> return go._internal.syscall.Syscall_stringbyteslice.stringByteSlice(_s);
    /**
        * ByteSliceFromString returns a NUL-terminated slice of bytes
        * containing the text of s. If s contains a NUL byte at any
        * location, it returns (nil, EINVAL).
        * @see https://pkg.go.dev/syscall/#ByteSliceFromString
    **/
    static public inline function byteSliceFromString(_s:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.syscall.Syscall_byteslicefromstring.byteSliceFromString(_s);
    /**
        * StringBytePtr returns a pointer to a NUL-terminated array of bytes.
        * If s contains a NUL byte this function panics instead of returning
        * an error.
        * 
        * Deprecated: Use BytePtrFromString instead.
        * @see https://pkg.go.dev/syscall/#StringBytePtr
    **/
    static public inline function stringBytePtr(_s:go.GoString):go.Pointer<go.GoUInt8> return go._internal.syscall.Syscall_stringbyteptr.stringBytePtr(_s);
    /**
        * BytePtrFromString returns a pointer to a NUL-terminated array of
        * bytes containing the text of s. If s contains a NUL byte at any
        * location, it returns (nil, EINVAL).
        * @see https://pkg.go.dev/syscall/#BytePtrFromString
    **/
    static public inline function bytePtrFromString(_s:go.GoString):{ var _0 : go.Pointer<go.GoUInt8>; var _1 : go.Error; } return go._internal.syscall.Syscall_byteptrfromstring.bytePtrFromString(_s);
    /**
        
        * @see https://pkg.go.dev/syscall/#Getpagesize
    **/
    static public inline function getpagesize():go.GoInt return go._internal.syscall.Syscall_getpagesize.getpagesize();
    /**
        
        * @see https://pkg.go.dev/syscall/#Exit
    **/
    static public inline function exit(_code:go.GoInt):Void go._internal.syscall.Syscall_exit.exit(_code);
    /**
        
        * @see https://pkg.go.dev/syscall/#Syscall
    **/
    static public inline function syscall(_trap:go.GoUIntptr, _a1:go.GoUIntptr, _a2:go.GoUIntptr, _a3:go.GoUIntptr):{ var _0 : go.GoUIntptr; var _1 : go.GoUIntptr; var _2 : go._internal.syscall.Syscall_errno.Errno; } return go._internal.syscall.Syscall_syscall.syscall(_trap, _a1, _a2, _a3);
    /**
        
        * @see https://pkg.go.dev/syscall/#Syscall6
    **/
    static public inline function syscall6(_trap:go.GoUIntptr, _a1:go.GoUIntptr, _a2:go.GoUIntptr, _a3:go.GoUIntptr, _a4:go.GoUIntptr, _a5:go.GoUIntptr, _a6:go.GoUIntptr):{ var _0 : go.GoUIntptr; var _1 : go.GoUIntptr; var _2 : go._internal.syscall.Syscall_errno.Errno; } return go._internal.syscall.Syscall_syscall6.syscall6(_trap, _a1, _a2, _a3, _a4, _a5, _a6);
    /**
        
        * @see https://pkg.go.dev/syscall/#RawSyscall
    **/
    static public inline function rawSyscall(_trap:go.GoUIntptr, _a1:go.GoUIntptr, _a2:go.GoUIntptr, _a3:go.GoUIntptr):{ var _0 : go.GoUIntptr; var _1 : go.GoUIntptr; var _2 : go._internal.syscall.Syscall_errno.Errno; } return go._internal.syscall.Syscall_rawsyscall.rawSyscall(_trap, _a1, _a2, _a3);
    /**
        
        * @see https://pkg.go.dev/syscall/#RawSyscall6
    **/
    static public inline function rawSyscall6(_trap:go.GoUIntptr, _a1:go.GoUIntptr, _a2:go.GoUIntptr, _a3:go.GoUIntptr, _a4:go.GoUIntptr, _a5:go.GoUIntptr, _a6:go.GoUIntptr):{ var _0 : go.GoUIntptr; var _1 : go.GoUIntptr; var _2 : go._internal.syscall.Syscall_errno.Errno; } return go._internal.syscall.Syscall_rawsyscall6.rawSyscall6(_trap, _a1, _a2, _a3, _a4, _a5, _a6);
    /**
        
        * @see https://pkg.go.dev/syscall/#Sysctl
    **/
    static public inline function sysctl(_key:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } return go._internal.syscall.Syscall_sysctl.sysctl(_key);
    /**
        
        * @see https://pkg.go.dev/syscall/#Getwd
    **/
    static public inline function getwd():{ var _0 : go.GoString; var _1 : go.Error; } return go._internal.syscall.Syscall_getwd.getwd();
    /**
        
        * @see https://pkg.go.dev/syscall/#Getuid
    **/
    static public inline function getuid():go.GoInt return go._internal.syscall.Syscall_getuid.getuid();
    /**
        
        * @see https://pkg.go.dev/syscall/#Getgid
    **/
    static public inline function getgid():go.GoInt return go._internal.syscall.Syscall_getgid.getgid();
    /**
        
        * @see https://pkg.go.dev/syscall/#Geteuid
    **/
    static public inline function geteuid():go.GoInt return go._internal.syscall.Syscall_geteuid.geteuid();
    /**
        
        * @see https://pkg.go.dev/syscall/#Getegid
    **/
    static public inline function getegid():go.GoInt return go._internal.syscall.Syscall_getegid.getegid();
    /**
        
        * @see https://pkg.go.dev/syscall/#Getgroups
    **/
    static public inline function getgroups():{ var _0 : go.Slice<go.GoInt>; var _1 : go.Error; } return go._internal.syscall.Syscall_getgroups.getgroups();
    /**
        
        * @see https://pkg.go.dev/syscall/#Getpid
    **/
    static public inline function getpid():go.GoInt return go._internal.syscall.Syscall_getpid.getpid();
    /**
        
        * @see https://pkg.go.dev/syscall/#Getppid
    **/
    static public inline function getppid():go.GoInt return go._internal.syscall.Syscall_getppid.getppid();
    /**
        
        * @see https://pkg.go.dev/syscall/#Umask
    **/
    static public inline function umask(_mask:go.GoInt):go.GoInt return go._internal.syscall.Syscall_umask.umask(_mask);
    /**
        
        * @see https://pkg.go.dev/syscall/#Gettimeofday
    **/
    static public inline function gettimeofday(_tv:go.Ref<go._internal.syscall.Syscall_timeval.Timeval>):go.Error return go._internal.syscall.Syscall_gettimeofday.gettimeofday(_tv);
    /**
        
        * @see https://pkg.go.dev/syscall/#Kill
    **/
    static public inline function kill(_pid:go.GoInt, _signum:Signal):go.Error return go._internal.syscall.Syscall_kill.kill(_pid, _signum);
    /**
        
        * @see https://pkg.go.dev/syscall/#Sendfile
    **/
    static public inline function sendfile(_outfd:go.GoInt, _infd:go.GoInt, _offset:go.Pointer<go.GoInt64>, _count:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.syscall.Syscall_sendfile.sendfile(_outfd, _infd, _offset, _count);
    /**
        
        * @see https://pkg.go.dev/syscall/#StartProcess
    **/
    static public inline function startProcess(_argv0:go.GoString, _argv:go.Slice<go.GoString>, _attr:go.Ref<go._internal.syscall.Syscall_procattr.ProcAttr>):{ var _0 : go.GoInt; var _1 : go.GoUIntptr; var _2 : go.Error; } return go._internal.syscall.Syscall_startprocess.startProcess(_argv0, _argv, _attr);
    /**
        
        * @see https://pkg.go.dev/syscall/#Wait4
    **/
    static public inline function wait4(_pid:go.GoInt, _wstatus:go.Pointer<go._internal.syscall.Syscall_waitstatus.WaitStatus>, _options:go.GoInt, _rusage:go.Ref<go._internal.syscall.Syscall_rusage.Rusage>):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.syscall.Syscall_wait4.wait4(_pid, _wstatus, _options, _rusage);
    /**
        * TimespecToNsec returns the time stored in ts as nanoseconds.
        * @see https://pkg.go.dev/syscall/#TimespecToNsec
    **/
    static public inline function timespecToNsec(_ts:Timespec):go.GoInt64 return go._internal.syscall.Syscall_timespectonsec.timespecToNsec(_ts);
    /**
        * NsecToTimespec converts a number of nanoseconds into a Timespec.
        * @see https://pkg.go.dev/syscall/#NsecToTimespec
    **/
    static public inline function nsecToTimespec(_nsec:go.GoInt64):go._internal.syscall.Syscall_timespec.Timespec return go._internal.syscall.Syscall_nsectotimespec.nsecToTimespec(_nsec);
    /**
        * TimevalToNsec returns the time stored in tv as nanoseconds.
        * @see https://pkg.go.dev/syscall/#TimevalToNsec
    **/
    static public inline function timevalToNsec(_tv:Timeval):go.GoInt64 return go._internal.syscall.Syscall_timevaltonsec.timevalToNsec(_tv);
    /**
        * NsecToTimeval converts a number of nanoseconds into a Timeval.
        * @see https://pkg.go.dev/syscall/#NsecToTimeval
    **/
    static public inline function nsecToTimeval(_nsec:go.GoInt64):go._internal.syscall.Syscall_timeval.Timeval return go._internal.syscall.Syscall_nsectotimeval.nsecToTimeval(_nsec);
}
