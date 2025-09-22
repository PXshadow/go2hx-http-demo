package go._internal.syscall;
@:structInit @:using(go._internal.syscall.Syscall_stat_t_static_extension.Stat_t_static_extension) @:using(go._internal.syscall.Syscall_stat_t_static_extension.Stat_t_static_extension) class Stat_t {
    public var dev : go.GoInt64 = 0;
    public var ino : go.GoUInt64 = 0;
    public var mode : go.GoUInt32 = 0;
    public var nlink : go.GoUInt32 = 0;
    public var uid : go.GoUInt32 = 0;
    public var gid : go.GoUInt32 = 0;
    public var rdev : go.GoInt64 = 0;
    public var size : go.GoInt64 = 0;
    public var blksize : go.GoInt32 = 0;
    public var blocks : go.GoInt32 = 0;
    public var atime : go.GoInt64 = 0;
    public var atimeNsec : go.GoInt64 = 0;
    public var mtime : go.GoInt64 = 0;
    public var mtimeNsec : go.GoInt64 = 0;
    public var ctime : go.GoInt64 = 0;
    public var ctimeNsec : go.GoInt64 = 0;
    public function new(?dev:go.GoInt64, ?ino:go.GoUInt64, ?mode:go.GoUInt32, ?nlink:go.GoUInt32, ?uid:go.GoUInt32, ?gid:go.GoUInt32, ?rdev:go.GoInt64, ?size:go.GoInt64, ?blksize:go.GoInt32, ?blocks:go.GoInt32, ?atime:go.GoInt64, ?atimeNsec:go.GoInt64, ?mtime:go.GoInt64, ?mtimeNsec:go.GoInt64, ?ctime:go.GoInt64, ?ctimeNsec:go.GoInt64) {
        if (dev != null) this.dev = dev;
        if (ino != null) this.ino = ino;
        if (mode != null) this.mode = mode;
        if (nlink != null) this.nlink = nlink;
        if (uid != null) this.uid = uid;
        if (gid != null) this.gid = gid;
        if (rdev != null) this.rdev = rdev;
        if (size != null) this.size = size;
        if (blksize != null) this.blksize = blksize;
        if (blocks != null) this.blocks = blocks;
        if (atime != null) this.atime = atime;
        if (atimeNsec != null) this.atimeNsec = atimeNsec;
        if (mtime != null) this.mtime = mtime;
        if (mtimeNsec != null) this.mtimeNsec = mtimeNsec;
        if (ctime != null) this.ctime = ctime;
        if (ctimeNsec != null) this.ctimeNsec = ctimeNsec;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "dev", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "ino", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false },
{ name : "mode", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "nlink", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "uid", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "gid", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "rdev", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "size", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "blksize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, optional : false },
{ name : "blocks", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, optional : false },
{ name : "atime", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "atimeNsec", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "mtime", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "mtimeNsec", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "ctime", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false },
{ name : "ctimeNsec", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }])));
    public function __copy__() {
        return new Stat_t(
dev,
ino,
mode,
nlink,
uid,
gid,
rdev,
size,
blksize,
blocks,
atime,
atimeNsec,
mtime,
mtimeNsec,
ctime,
ctimeNsec);
    }
}
