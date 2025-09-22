package go.internal.race;
/**
    
    
    
**/
var enabled : Bool = false;
/**
    * 
    * Package race contains helper functions for manually instrumenting code for the race detector.
    * 
    * The runtime package intentionally exports these functions only in the race build;
    * this package exports them unconditionally but without the "race" build tag they are no-ops.
    * 
**/
class Race {
    /**
        
        * @see https://pkg.go.dev/internal/race/#Acquire
    **/
    static public inline function acquire(_addr:go._internal.unsafe.Unsafe.UnsafePointer):Void go._internal.internal.race.Race_acquire.acquire(_addr);
    /**
        
        * @see https://pkg.go.dev/internal/race/#Release
    **/
    static public inline function release(_addr:go._internal.unsafe.Unsafe.UnsafePointer):Void go._internal.internal.race.Race_release.release(_addr);
    /**
        
        * @see https://pkg.go.dev/internal/race/#ReleaseMerge
    **/
    static public inline function releaseMerge(_addr:go._internal.unsafe.Unsafe.UnsafePointer):Void go._internal.internal.race.Race_releasemerge.releaseMerge(_addr);
    /**
        
        * @see https://pkg.go.dev/internal/race/#Disable
    **/
    static public inline function disable():Void go._internal.internal.race.Race_disable.disable();
    /**
        
        * @see https://pkg.go.dev/internal/race/#Enable
    **/
    static public inline function enable():Void go._internal.internal.race.Race_enable.enable();
    /**
        
        * @see https://pkg.go.dev/internal/race/#Read
    **/
    static public inline function read(_addr:go._internal.unsafe.Unsafe.UnsafePointer):Void go._internal.internal.race.Race_read.read(_addr);
    /**
        
        * @see https://pkg.go.dev/internal/race/#Write
    **/
    static public inline function write(_addr:go._internal.unsafe.Unsafe.UnsafePointer):Void go._internal.internal.race.Race_write.write(_addr);
    /**
        
        * @see https://pkg.go.dev/internal/race/#ReadRange
    **/
    static public inline function readRange(_addr:go._internal.unsafe.Unsafe.UnsafePointer, _len:go.GoInt):Void go._internal.internal.race.Race_readrange.readRange(_addr, _len);
    /**
        
        * @see https://pkg.go.dev/internal/race/#WriteRange
    **/
    static public inline function writeRange(_addr:go._internal.unsafe.Unsafe.UnsafePointer, _len:go.GoInt):Void go._internal.internal.race.Race_writerange.writeRange(_addr, _len);
    /**
        
        * @see https://pkg.go.dev/internal/race/#Errors
    **/
    static public inline function errors():go.GoInt return go._internal.internal.race.Race_errors.errors();
}
