package go._internal.sync;
@:keep @:allow(go._internal.sync.Sync.Pool_asInterface) class Pool_static_extension {
    @:keep
    @:tdfield
    static public function _pinSlow( _p:go.Ref<go._internal.sync.Sync_pool.Pool>):{ var _0 : go.Ref<go._internal.sync.Sync_t_poollocal.T_poolLocal>; var _1 : go.GoInt; } return { _0 : null, _1 : 0 };
    @:keep
    @:tdfield
    static public function _pin( _p:go.Ref<go._internal.sync.Sync_pool.Pool>):{ var _0 : go.Ref<go._internal.sync.Sync_t_poollocal.T_poolLocal>; var _1 : go.GoInt; } throw "Pool:sync._pin is not yet implemented";
    @:keep
    @:tdfield
    static public function _getSlow( _p:go.Ref<go._internal.sync.Sync_pool.Pool>, _pid:go.GoInt):go.AnyInterface throw "Pool:sync._getSlow is not yet implemented";
    @:keep
    @:tdfield
    static public function get( _p:go.Ref<go._internal.sync.Sync_pool.Pool>):go.AnyInterface {
        var obj = #if target.threaded @:privateAccess _p.pool.pop(false) #else @:privateAccess _p.pool.pop() #end;
        if (obj == null && @:privateAccess _p.new_ != null) obj = @:privateAccess _p.new_();
        return obj;
    }
    @:keep
    @:tdfield
    static public function put( _p:go.Ref<go._internal.sync.Sync_pool.Pool>, _x:go.AnyInterface):Void {
        @:privateAccess _p.pool.push(_x);
    }
}
