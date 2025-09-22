package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
function newReplacer(_oldnew:haxe.Rest<go.GoString>):go.Ref<go._internal.strings.Strings_replacer.Replacer> {
        var _oldnew = new go.Slice<go.GoString>(_oldnew.length, 0, ..._oldnew);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L33"
        if (((_oldnew.length) % (2 : go.GoInt) : go.GoInt) == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L34"
            throw new go.AnyInterface(("strings.NewReplacer: odd argument count" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/replace.go#L36"
        return (go.Go.setRef(({ _oldnew : ((null : go.Slice<go.GoString>).__append__(...(_oldnew : Array<go.GoString>)) : go.Slice<go.GoString>) } : go._internal.strings.Strings_replacer.Replacer), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_replacerdotreplacer.__type__godot_internaldotstringsdotStrings_replacerdotReplacer })) : go.Ref<go._internal.strings.Strings_replacer.Replacer>);
    }
