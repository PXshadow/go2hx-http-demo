package go.internal.syscall.execenv;
class Execenv {
    /**
        * Default will return the default environment
        * variables based on the process attributes
        * provided.
        * 
        * Defaults to syscall.Environ() on all platforms
        * other than Windows.
        * @see https://pkg.go.dev/internal/syscall/execenv/#Default_
    **/
    static public inline function default_(_sys:go.Ref<go._internal.syscall.Syscall_sysprocattr.SysProcAttr>):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } return go._internal.internal.syscall.execenv.Execenv_default_.default_(_sys);
}
