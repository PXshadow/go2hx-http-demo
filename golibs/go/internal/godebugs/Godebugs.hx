package go.internal.godebugs;
/**
    * All is the table of known settings, sorted by Name.
    * 
    * Note: After adding entries to this table, run 'go generate runtime/metrics'
    * to update the runtime/metrics doc comment.
    * (Otherwise the runtime/metrics test will fail.)
    * 
    * Note: After adding entries to this table, update the list in doc/godebug.md as well.
    * (Otherwise the test in this package will fail.)
    
    
**/
var all(get, set) : go.Slice<go._internal.internal.godebugs.Godebugs_info.Info>;
private function get_all():go.Slice<go._internal.internal.godebugs.Godebugs_info.Info> return go._internal.internal.godebugs.Godebugs_all.all;
private function set_all(v:go.Slice<go._internal.internal.godebugs.Godebugs_info.Info>):go.Slice<go._internal.internal.godebugs.Godebugs_info.Info> {
    go._internal.internal.godebugs.Godebugs_all.all = v;
    return v;
}
/**
    * An Info describes a single known GODEBUG setting.
    
    
    * @see https://pkg.go.dev/internal/godebugs/#Info
**/
@:eager typedef Info = go._internal.internal.godebugs.Godebugs_info.Info;
@:eager typedef Info_asInterface = go._internal.internal.godebugs.Godebugs_info_asinterface.Info_asInterface;
@:eager typedef InfoPointer = go._internal.internal.godebugs.Godebugs_infopointer.InfoPointer;
@:eager typedef InfoPointer_asInterface = go._internal.internal.godebugs.Godebugs_infopointer_asinterface.InfoPointer_asInterface;
@:eager typedef InfoPointerPointer = go._internal.internal.godebugs.Godebugs_infopointerpointer.InfoPointerPointer;
/**
    * Package godebugs provides a table of known GODEBUG settings,
    * for use by a variety of other packages, including internal/godebug,
    * runtime, runtime/metrics, and cmd/go/internal/load.
**/
class Godebugs {
    /**
        * Lookup returns the Info with the given name.
        * @see https://pkg.go.dev/internal/godebugs/#Lookup
    **/
    static public inline function lookup(_name:go.GoString):go.Ref<go._internal.internal.godebugs.Godebugs_info.Info> return go._internal.internal.godebugs.Godebugs_lookup.lookup(_name);
}
