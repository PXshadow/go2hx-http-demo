package go._internal.context;
import go._internal.errors.Errors;
import go._internal.internal.reflectlite.Reflectlite;
import go._internal.time.Time;
@:keep class Context_static_extension {
    @:interfacetypeffun
    static public function value(t:go._internal.context.Context_context.Context, _key:go.AnyInterface):go.AnyInterface return t.value(_key);
    @:interfacetypeffun
    static public function err(t:go._internal.context.Context_context.Context):go.Error return t.err();
    @:interfacetypeffun
    static public function done(t:go._internal.context.Context_context.Context):go.Chan<{ }> return t.done();
    @:interfacetypeffun
    static public function deadline(t:go._internal.context.Context_context.Context):{ var _0 : go._internal.time.Time_time.Time; var _1 : Bool; } return t.deadline();
}
