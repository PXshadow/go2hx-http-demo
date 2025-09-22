package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_t_spansetblock_static_extension.T_spanSetBlock_static_extension) @:using(go._internal.runtime.Runtime_t_spansetblock_static_extension.T_spanSetBlock_static_extension) class T_spanSetBlock {
    @:embedded
    public var _lfnode : go._internal.runtime.Runtime_t_lfnode.T_lfnode = ({} : go._internal.runtime.Runtime_t_lfnode.T_lfnode);
    public function new(?_lfnode:go._internal.runtime.Runtime_t_lfnode.T_lfnode) {
        if (_lfnode != null) this._lfnode = _lfnode;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_lfnode", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotruntime_t_lfnodedott_lfnode.__type__godot_internaldotruntimedotRuntime_t_lfnodedotT_lfnode }, optional : false }])));
    public function __copy__() {
        return new T_spanSetBlock(_lfnode);
    }
}
