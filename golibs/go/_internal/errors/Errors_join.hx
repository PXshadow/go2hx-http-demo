package go._internal.errors;
import go._internal.internal.reflectlite.Reflectlite;
function join(_errs:haxe.Rest<go.Error>):go.Error {
        var _errs = new go.Slice<go.Error>(_errs.length, 0, ..._errs);
        var _n = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/join.go#L17"
        if (_errs != null) for (__0 => _err in _errs) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/errors/join.go#L18"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/errors/join.go#L19"
                _n++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/join.go#L22"
        if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/errors/join.go#L23"
            return (null : go.Error);
        };
        var _e = (go.Go.setRef(({ _errs : (new go.Slice<go.Error>((0 : go.GoInt).toBasic(), _n) : go.Slice<go.Error>) } : go._internal.errors.Errors_t_joinerror.T_joinError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldoterrorsdoterrors_t_joinerrordott_joinerror.__type__godot_internaldoterrorsdotErrors_t_joinerrordotT_joinError })) : go.Ref<go._internal.errors.Errors_t_joinerror.T_joinError>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/join.go#L28"
        if (_errs != null) for (__1 => _err in _errs) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/errors/join.go#L29"
            if (_err != null) {
                (@:checkr _e ?? throw "null pointer dereference")._errs = ((@:checkr _e ?? throw "null pointer dereference")._errs.__append__(_err) : go.Slice<go.Error>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/errors/join.go#L33"
        return go.Go.asInterface(_e, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldoterrorsdoterrors_t_joinerrordott_joinerror.__type__godot_internaldoterrorsdotErrors_t_joinerrordotT_joinError }));
    }
