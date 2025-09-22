package go._internal.internal.fmtsort;
import go._internal.sort.Sort;
import go._internal.reflect.Reflect;
function sort(_mapValue:go._internal.reflect.Reflect_value.Value):go.Ref<go._internal.internal.fmtsort.Fmtsort_sortedmap.SortedMap> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L52"
        if (_mapValue.type().kind() != ((21u32 : go._internal.reflect.Reflect_kind.Kind))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L53"
            return null;
        };
        var _n = (_mapValue.len() : go.GoInt);
        var _key = (new go.Slice<go._internal.reflect.Reflect_value.Value>((0 : go.GoInt).toBasic(), _n, ...[for (i in 0 ... ((0 : go.GoInt).toBasic() > _n ? (0 : go.GoInt).toBasic() : _n : go.GoInt).toBasic()) ({} : go._internal.reflect.Reflect_value.Value)]) : go.Slice<go._internal.reflect.Reflect_value.Value>);
        var _value = (new go.Slice<go._internal.reflect.Reflect_value.Value>((0 : go.GoInt).toBasic(), _n, ...[for (i in 0 ... ((0 : go.GoInt).toBasic() > _n ? (0 : go.GoInt).toBasic() : _n : go.GoInt).toBasic()) ({} : go._internal.reflect.Reflect_value.Value)]) : go.Slice<go._internal.reflect.Reflect_value.Value>);
        var _iter = _mapValue.mapRange();
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L62"
        while (_iter.next()) {
            _key = (_key.__append__(_iter.key()?.__copy__()) : go.Slice<go._internal.reflect.Reflect_value.Value>);
            _value = (_value.__append__(_iter.value()?.__copy__()) : go.Slice<go._internal.reflect.Reflect_value.Value>);
        };
        var _sorted = (go.Go.setRef(({ key : _key, value : _value } : go._internal.internal.fmtsort.Fmtsort_sortedmap.SortedMap), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotfmtsortdotfmtsort_sortedmapdotsortedmap.__type__godot_internaldotinternaldotfmtsortdotFmtsort_sortedmapdotSortedMap })) : go.Ref<go._internal.internal.fmtsort.Fmtsort_sortedmap.SortedMap>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L70"
        go._internal.sort.Sort_stable.stable(go.Go.asInterface(_sorted, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotfmtsortdotfmtsort_sortedmapdotsortedmap.__type__godot_internaldotinternaldotfmtsortdotFmtsort_sortedmapdotSortedMap })));
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/fmtsort/sort.go#L71"
        return _sorted;
    }
