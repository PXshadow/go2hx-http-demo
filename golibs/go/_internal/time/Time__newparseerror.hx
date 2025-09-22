package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _newParseError(_layout:go.GoString, _value:go.GoString, _layoutElem:go.GoString, _valueElem:go.GoString, _message:go.GoString):go.Ref<go._internal.time.Time_parseerror.ParseError> {
        var _valueCopy = (go._internal.time.Time__clonestring._cloneString(_value?.__copy__())?.__copy__() : go.GoString);
        var _valueElemCopy = (go._internal.time.Time__clonestring._cloneString(_valueElem?.__copy__())?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L832"
        return (go.Go.setRef((new go._internal.time.Time_parseerror.ParseError(_layout?.__copy__(), _valueCopy?.__copy__(), _layoutElem?.__copy__(), _valueElemCopy?.__copy__(), _message?.__copy__()) : go._internal.time.Time_parseerror.ParseError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_parseerrordotparseerror.__type__godot_internaldottimedotTime_parseerrordotParseError })) : go.Ref<go._internal.time.Time_parseerror.ParseError>);
    }
