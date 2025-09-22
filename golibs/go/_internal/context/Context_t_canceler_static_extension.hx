package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:keep class T_canceler_static_extension {
    @:interfacetypeffun
    static public function done(t:go._internal.context.Context_t_canceler.T_canceler):go.Chan<{ }> return t.done();
    @:interfacetypeffun
    static public function _cancel(t:go._internal.context.Context_t_canceler.T_canceler, _removeFromParent:Bool, _err:go.Error, _cause:go.Error):Void t._cancel(_removeFromParent, _err, _cause);
}
