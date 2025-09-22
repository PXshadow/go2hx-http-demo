package go._internal.unicode;
var foldCategory : go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>> = ({
        final x = new go.GoMap.GoStringMap<go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>();
        x.__defaultValue__ = () -> (null : go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>);
        x.set(("L" : go.GoString), go._internal.unicode.Unicode__foldl._foldL);
x.set(("Ll" : go.GoString), go._internal.unicode.Unicode__foldll._foldLl);
x.set(("Lt" : go.GoString), go._internal.unicode.Unicode__foldlt._foldLt);
x.set(("Lu" : go.GoString), go._internal.unicode.Unicode__foldlu._foldLu);
x.set(("M" : go.GoString), go._internal.unicode.Unicode__foldm._foldM);
x.set(("Mn" : go.GoString), go._internal.unicode.Unicode__foldmn._foldMn);
        x;
    } : go.GoMap<go.GoString, go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>);
