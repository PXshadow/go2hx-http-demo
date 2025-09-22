package go._internal.unicode;
var foldScript : go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>> = ({
        final x = new go.GoMap.GoStringMap<go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>();
        x.__defaultValue__ = () -> (null : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>);
        x.set(("Common" : go.GoString), go._internal.unicode.Unicode__foldcommon._foldCommon);
x.set(("Greek" : go.GoString), go._internal.unicode.Unicode__foldgreek._foldGreek);
x.set(("Inherited" : go.GoString), go._internal.unicode.Unicode__foldinherited._foldInherited);
        x;
    } : go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>);
