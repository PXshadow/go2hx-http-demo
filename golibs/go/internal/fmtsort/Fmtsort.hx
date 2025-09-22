package go.internal.fmtsort;
/**
    * SortedMap represents a map's keys and values. The keys and values are
    * aligned in index order: Value[i] is the value in the map corresponding to Key[i].
    
    
    * @see https://pkg.go.dev/internal/fmtsort/#SortedMap
**/
@:eager typedef SortedMap = go._internal.internal.fmtsort.Fmtsort_sortedmap.SortedMap;
@:eager typedef SortedMap_asInterface = go._internal.internal.fmtsort.Fmtsort_sortedmap_asinterface.SortedMap_asInterface;
@:eager typedef SortedMapPointer = go._internal.internal.fmtsort.Fmtsort_sortedmappointer.SortedMapPointer;
@:eager typedef SortedMapPointer_asInterface = go._internal.internal.fmtsort.Fmtsort_sortedmappointer_asinterface.SortedMapPointer_asInterface;
@:eager typedef SortedMapPointerPointer = go._internal.internal.fmtsort.Fmtsort_sortedmappointerpointer.SortedMapPointerPointer;
/**
    * Package fmtsort provides a general stable ordering mechanism
    * for maps, on behalf of the fmt and text/template packages.
    * It is not guaranteed to be efficient and works only for types
    * that are valid map keys.
**/
class Fmtsort {
    /**
        * Sort accepts a map and returns a SortedMap that has the same keys and
        * values but in a stable sorted order according to the keys, modulo issues
        * raised by unorderable key values such as NaNs.
        * 
        * The ordering rules are more general than with Go's < operator:
        * 
        *   - when applicable, nil compares low
        *   - ints, floats, and strings order by <
        *   - NaN compares less than non-NaN floats
        *   - bool compares false before true
        *   - complex compares real, then imag
        *   - pointers compare by machine address
        *   - channel values compare by machine address
        *   - structs compare each field in turn
        *   - arrays compare each element in turn.
        *     Otherwise identical arrays compare by length.
        *   - interface values compare first by reflect.Type describing the concrete type
        *     and then by concrete value as described in the previous rules.
        * @see https://pkg.go.dev/internal/fmtsort/#Sort
    **/
    static public inline function sort(_mapValue:go._internal.reflect.Reflect_value.Value):go.Ref<go._internal.internal.fmtsort.Fmtsort_sortedmap.SortedMap> return go._internal.internal.fmtsort.Fmtsort_sort.sort(_mapValue);
}
