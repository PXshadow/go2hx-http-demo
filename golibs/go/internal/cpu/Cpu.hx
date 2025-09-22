package go.internal.cpu;
/**
    * DebugOptions is set to true by the runtime if the OS supports reading
    * GODEBUG early in runtime startup.
    * This should not be changed after it is initialized.
    
    
**/
var debugOptions(get, set) : Bool;
private function get_debugOptions():Bool return go._internal.internal.cpu.Cpu_debugoptions.debugOptions;
private function set_debugOptions(v:Bool):Bool {
    go._internal.internal.cpu.Cpu_debugoptions.debugOptions = v;
    return v;
}
/**
    * The booleans in X86 contain the correspondingly named cpuid feature bit.
    * HasAVX and HasAVX2 are only set if the OS does support XMM and YMM registers
    * in addition to the cpuid feature bit being set.
    * The struct is padded to avoid false sharing.
    
    
**/
var x86(get, set) : go._internal.internal.cpu.Cpu_t__struct_2.T__struct_2;
private function get_x86():go._internal.internal.cpu.Cpu_t__struct_2.T__struct_2 return go._internal.internal.cpu.Cpu_x86.x86;
private function set_x86(v:go._internal.internal.cpu.Cpu_t__struct_2.T__struct_2):go._internal.internal.cpu.Cpu_t__struct_2.T__struct_2 {
    go._internal.internal.cpu.Cpu_x86.x86 = v;
    return v;
}
/**
    * The booleans in ARM contain the correspondingly named cpu feature bit.
    * The struct is padded to avoid false sharing.
    
    
**/
var aRM(get, set) : go._internal.internal.cpu.Cpu_t__struct_3.T__struct_3;
private function get_aRM():go._internal.internal.cpu.Cpu_t__struct_3.T__struct_3 return go._internal.internal.cpu.Cpu_arm.aRM;
private function set_aRM(v:go._internal.internal.cpu.Cpu_t__struct_3.T__struct_3):go._internal.internal.cpu.Cpu_t__struct_3.T__struct_3 {
    go._internal.internal.cpu.Cpu_arm.aRM = v;
    return v;
}
/**
    * The booleans in ARM64 contain the correspondingly named cpu feature bit.
    * The struct is padded to avoid false sharing.
    
    
**/
var aRM64(get, set) : go._internal.internal.cpu.Cpu_t__struct_4.T__struct_4;
private function get_aRM64():go._internal.internal.cpu.Cpu_t__struct_4.T__struct_4 return go._internal.internal.cpu.Cpu_arm64.aRM64;
private function set_aRM64(v:go._internal.internal.cpu.Cpu_t__struct_4.T__struct_4):go._internal.internal.cpu.Cpu_t__struct_4.T__struct_4 {
    go._internal.internal.cpu.Cpu_arm64.aRM64 = v;
    return v;
}
/**
    
    
    
**/
var mIPS64X(get, set) : go._internal.internal.cpu.Cpu_t__struct_5.T__struct_5;
private function get_mIPS64X():go._internal.internal.cpu.Cpu_t__struct_5.T__struct_5 return go._internal.internal.cpu.Cpu_mips64x.mIPS64X;
private function set_mIPS64X(v:go._internal.internal.cpu.Cpu_t__struct_5.T__struct_5):go._internal.internal.cpu.Cpu_t__struct_5.T__struct_5 {
    go._internal.internal.cpu.Cpu_mips64x.mIPS64X = v;
    return v;
}
/**
    * For ppc64(le), it is safe to check only for ISA level starting on ISA v3.00,
    * since there are no optional categories. There are some exceptions that also
    * require kernel support to work (darn, scv), so there are feature bits for
    * those as well. The minimum processor requirement is POWER8 (ISA 2.07).
    * The struct is padded to avoid false sharing.
    
    
**/
var pPC64(get, set) : go._internal.internal.cpu.Cpu_t__struct_6.T__struct_6;
private function get_pPC64():go._internal.internal.cpu.Cpu_t__struct_6.T__struct_6 return go._internal.internal.cpu.Cpu_ppc64.pPC64;
private function set_pPC64(v:go._internal.internal.cpu.Cpu_t__struct_6.T__struct_6):go._internal.internal.cpu.Cpu_t__struct_6.T__struct_6 {
    go._internal.internal.cpu.Cpu_ppc64.pPC64 = v;
    return v;
}
/**
    
    
    
**/
var s390X(get, set) : go._internal.internal.cpu.Cpu_t__struct_7.T__struct_7;
private function get_s390X():go._internal.internal.cpu.Cpu_t__struct_7.T__struct_7 return go._internal.internal.cpu.Cpu_s390x.s390X;
private function set_s390X(v:go._internal.internal.cpu.Cpu_t__struct_7.T__struct_7):go._internal.internal.cpu.Cpu_t__struct_7.T__struct_7 {
    go._internal.internal.cpu.Cpu_s390x.s390X = v;
    return v;
}
/**
    
    
    
**/
var cacheLinePadSize : go.GoUInt64 = 64i64;
/**
    * CacheLineSize is the CPU's assumed cache line size.
    * There is currently no runtime detection of the real cache line size
    * so we use the constant per GOARCH CacheLinePadSize as an approximation.
    
    
**/
var cacheLineSize(get, set) : go.GoUIntptr;
private function get_cacheLineSize():go.GoUIntptr return go._internal.internal.cpu.Cpu_cachelinesize.cacheLineSize;
private function set_cacheLineSize(v:go.GoUIntptr):go.GoUIntptr {
    go._internal.internal.cpu.Cpu_cachelinesize.cacheLineSize = v;
    return v;
}
/**
    * CacheLinePad is used to pad structs to avoid false sharing.
    
    
    * @see https://pkg.go.dev/internal/cpu/#CacheLinePad
**/
@:eager typedef CacheLinePad = go._internal.internal.cpu.Cpu_cachelinepad.CacheLinePad;
@:eager typedef CacheLinePad_asInterface = go._internal.internal.cpu.Cpu_cachelinepad_asinterface.CacheLinePad_asInterface;
@:eager typedef CacheLinePadPointer = go._internal.internal.cpu.Cpu_cachelinepadpointer.CacheLinePadPointer;
@:eager typedef CacheLinePadPointer_asInterface = go._internal.internal.cpu.Cpu_cachelinepadpointer_asinterface.CacheLinePadPointer_asInterface;
@:eager typedef CacheLinePadPointerPointer = go._internal.internal.cpu.Cpu_cachelinepadpointerpointer.CacheLinePadPointerPointer;
/**
    * Package cpu implements processor feature detection
    * used by the Go standard library.
**/
class Cpu {
    /**
        * Initialize examines the processor and sets the relevant variables above.
        * This is called by the runtime package early in program initialization,
        * before normal init functions are run. env is set by runtime if the OS supports
        * cpu feature options in GODEBUG.
        * @see https://pkg.go.dev/internal/cpu/#Initialize
    **/
    static public inline function initialize(_env:go.GoString):Void go._internal.internal.cpu.Cpu_initialize.initialize(_env);
    /**
        * Name returns the CPU name given by the vendor
        * if it can be read directly from memory or by CPU instructions.
        * If the CPU name can not be determined an empty string is returned.
        * 
        * Implementations that use the Operating System (e.g. sysctl or /sys/)
        * to gather CPU information for display should be placed in internal/sysinfo.
        * @see https://pkg.go.dev/internal/cpu/#Name
    **/
    static public inline function name():go.GoString return go._internal.internal.cpu.Cpu_name.name();
}
