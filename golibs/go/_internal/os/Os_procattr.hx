package go._internal.os;
@:structInit @:using(go._internal.os.Os_procattr_static_extension.ProcAttr_static_extension) @:using(go._internal.os.Os_procattr_static_extension.ProcAttr_static_extension) class ProcAttr {
    public var dir : go.GoString = "";
    public var env : go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
    public var files : go.Slice<go.Ref<go._internal.os.Os_file.File>> = (null : go.Slice<go.Ref<go._internal.os.Os_file.File>>);
    public var sys : go.Ref<go._internal.syscall.Syscall_sysprocattr.SysProcAttr> = (null : go.Ref<go._internal.syscall.Syscall_sysprocattr.SysProcAttr>);
    public function new(?dir:go.GoString, ?env:go.Slice<go.GoString>, ?files:go.Slice<go.Ref<go._internal.os.Os_file.File>>, ?sys:go.Ref<go._internal.syscall.Syscall_sysprocattr.SysProcAttr>) {
        if (dir != null) this.dir = dir;
        if (env != null) this.env = env;
        if (files != null) this.files = files;
        if (sys != null) this.sys = sys;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "dir", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "env", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false }, { name : "files", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotosdotos_filedotfile.__type__godot_internaldotosdotOs_filedotFile }) }) }, optional : false }, { name : "sys", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sysprocattrdotsysprocattr.__type__godot_internaldotsyscalldotSyscall_sysprocattrdotSysProcAttr }) }, optional : false }])));
    public function __copy__() {
        return new ProcAttr(dir, env, files, sys);
    }
}
