package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function _makeSingleStringReplacer(_pattern:go.GoString, _value:go.GoString):go.Ref<go._internal.strings.Strings_t_singlestringreplacer.T_singleStringReplacer> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L386"
        return (go.Go.setRef(({ _finder : go._internal.strings.Strings__makestringfinder._makeStringFinder(_pattern?.__copy__()), _value : _value?.__copy__() } : go._internal.strings.Strings_t_singlestringreplacer.T_singleStringReplacer), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_t_singlestringreplacerdott_singlestringreplacer.__type__godot_internaldotstringsdotStrings_t_singlestringreplacerdotT_singleStringReplacer })) : go.Ref<go._internal.strings.Strings_t_singlestringreplacer.T_singleStringReplacer>);
    }
