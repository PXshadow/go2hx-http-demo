package go._internal.internal.intern;
import go._internal.internal.godebug.Godebug;
import go._internal.runtime.Runtime;
function _keyFor(_cmpVal:go.AnyInterface):go._internal.internal.intern.Intern_t_key.T_key {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L47"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(_cmpVal, go._internal.internal.reflect.GoType.basic(string_kind)) : go.GoString), _1 : true };
            } catch(__exception__) {
                { _0 : ("" : go.GoString), _1 : false };
            }, _s = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L48"
                return ({ _s : _s?.__copy__(), _isString : true } : go._internal.internal.intern.Intern_t_key.T_key);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/intern/intern.go#L50"
        return ({ _cmpVal : _cmpVal } : go._internal.internal.intern.Intern_t_key.T_key);
    }
