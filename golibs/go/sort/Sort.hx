package go.sort;
/**
    * An implementation of Interface can be sorted by the routines in this package.
    * The methods refer to elements of the underlying collection by integer index.
    
    
    * @see https://pkg.go.dev/sort/#Interface
**/
@:eager typedef Interface = go._internal.sort.Sort_interface.Interface;
/**
    * IntSlice attaches the methods of Interface to []int, sorting in increasing order.
    * @see https://pkg.go.dev/sort/#IntSlice
**/
@:eager typedef IntSlice = go._internal.sort.Sort_intslice.IntSlice;
/**
    * Float64Slice implements Interface for a []float64, sorting in increasing order,
    * with not-a-number (NaN) values ordered before other values.
    * @see https://pkg.go.dev/sort/#Float64Slice
**/
@:eager typedef Float64Slice = go._internal.sort.Sort_float64slice.Float64Slice;
/**
    * StringSlice attaches the methods of Interface to []string, sorting in increasing order.
    * @see https://pkg.go.dev/sort/#StringSlice
**/
@:eager typedef StringSlice = go._internal.sort.Sort_stringslice.StringSlice;
@:eager typedef IntSlice_asInterface = go._internal.sort.Sort_intslice_asinterface.IntSlice_asInterface;
@:eager typedef IntSlicePointer = go._internal.sort.Sort_intslicepointer.IntSlicePointer;
@:eager typedef Float64Slice_asInterface = go._internal.sort.Sort_float64slice_asinterface.Float64Slice_asInterface;
@:eager typedef Float64SlicePointer = go._internal.sort.Sort_float64slicepointer.Float64SlicePointer;
@:eager typedef StringSlice_asInterface = go._internal.sort.Sort_stringslice_asinterface.StringSlice_asInterface;
@:eager typedef StringSlicePointer = go._internal.sort.Sort_stringslicepointer.StringSlicePointer;
@:eager typedef IntSlicePointer_asInterface = go._internal.sort.Sort_intslicepointer_asinterface.IntSlicePointer_asInterface;
@:eager typedef IntSlicePointerPointer = go._internal.sort.Sort_intslicepointerpointer.IntSlicePointerPointer;
@:eager typedef Float64SlicePointer_asInterface = go._internal.sort.Sort_float64slicepointer_asinterface.Float64SlicePointer_asInterface;
@:eager typedef Float64SlicePointerPointer = go._internal.sort.Sort_float64slicepointerpointer.Float64SlicePointerPointer;
@:eager typedef StringSlicePointer_asInterface = go._internal.sort.Sort_stringslicepointer_asinterface.StringSlicePointer_asInterface;
@:eager typedef StringSlicePointerPointer = go._internal.sort.Sort_stringslicepointerpointer.StringSlicePointerPointer;
/**
    * Package sort provides primitives for sorting slices and user-defined collections.
**/
class Sort {
    /**
        * Search uses binary search to find and return the smallest index i
        * in [0, n) at which f(i) is true, assuming that on the range [0, n),
        * f(i) == true implies f(i+1) == true. That is, Search requires that
        * f is false for some (possibly empty) prefix of the input range [0, n)
        * and then true for the (possibly empty) remainder; Search returns
        * the first true index. If there is no such index, Search returns n.
        * (Note that the "not found" return value is not -1 as in, for instance,
        * strings.Index.)
        * Search calls f(i) only for i in the range [0, n).
        * 
        * A common use of Search is to find the index i for a value x in
        * a sorted, indexable data structure such as an array or slice.
        * In this case, the argument f, typically a closure, captures the value
        * to be searched for, and how the data structure is indexed and
        * ordered.
        * 
        * For instance, given a slice data sorted in ascending order,
        * the call Search(len(data), func(i int) bool { return data[i] >= 23 })
        * returns the smallest index i such that data[i] >= 23. If the caller
        * wants to find whether 23 is in the slice, it must test data[i] == 23
        * separately.
        * 
        * Searching data sorted in descending order would use the <=
        * operator instead of the >= operator.
        * 
        * To complete the example above, the following code tries to find the value
        * x in an integer slice data sorted in ascending order:
        * 
        * 	x := 23
        * 	i := sort.Search(len(data), func(i int) bool { return data[i] >= x })
        * 	if i < len(data) && data[i] == x {
        * 		// x is present at data[i]
        * 	} else {
        * 		// x is not present in data,
        * 		// but i is the index where it would be inserted.
        * 	}
        * 
        * As a more whimsical example, this program guesses your number:
        * 
        * 	func GuessingGame() {
        * 		var s string
        * 		fmt.Printf("Pick an integer from 0 to 100.\n")
        * 		answer := sort.Search(100, func(i int) bool {
        * 			fmt.Printf("Is your number <= %d? ", i)
        * 			fmt.Scanf("%s", &s)
        * 			return s != "" && s[0] == 'y'
        * 		})
        * 		fmt.Printf("Your number is %d.\n", answer)
        * 	}
        * @see https://pkg.go.dev/sort/#Search
    **/
    static public inline function search(_n:go.GoInt, _f:go.GoInt -> Bool):go.GoInt return go._internal.sort.Sort_search.search(_n, _f);
    /**
        * Find uses binary search to find and return the smallest index i in [0, n)
        * at which cmp(i) <= 0. If there is no such index i, Find returns i = n.
        * The found result is true if i < n and cmp(i) == 0.
        * Find calls cmp(i) only for i in the range [0, n).
        * 
        * To permit binary search, Find requires that cmp(i) > 0 for a leading
        * prefix of the range, cmp(i) == 0 in the middle, and cmp(i) < 0 for
        * the final suffix of the range. (Each subrange could be empty.)
        * The usual way to establish this condition is to interpret cmp(i)
        * as a comparison of a desired target value t against entry i in an
        * underlying indexed data structure x, returning <0, 0, and >0
        * when t < x[i], t == x[i], and t > x[i], respectively.
        * 
        * For example, to look for a particular string in a sorted, random-access
        * list of strings:
        * 
        * 	i, found := sort.Find(x.Len(), func(i int) int {
        * 	    return strings.Compare(target, x.At(i))
        * 	})
        * 	if found {
        * 	    fmt.Printf("found %s at entry %d\n", target, i)
        * 	} else {
        * 	    fmt.Printf("%s not found, would insert at %d", target, i)
        * 	}
        * @see https://pkg.go.dev/sort/#Find
    **/
    static public inline function find(_n:go.GoInt, _cmp:go.GoInt -> go.GoInt):{ var _0 : go.GoInt; var _1 : Bool; } return go._internal.sort.Sort_find.find(_n, _cmp);
    /**
        * SearchInts searches for x in a sorted slice of ints and returns the index
        * as specified by Search. The return value is the index to insert x if x is
        * not present (it could be len(a)).
        * The slice must be sorted in ascending order.
        * @see https://pkg.go.dev/sort/#SearchInts
    **/
    static public inline function searchInts(_a:go.Slice<go.GoInt>, _x:go.GoInt):go.GoInt return go._internal.sort.Sort_searchints.searchInts(_a, _x);
    /**
        * SearchFloat64s searches for x in a sorted slice of float64s and returns the index
        * as specified by Search. The return value is the index to insert x if x is not
        * present (it could be len(a)).
        * The slice must be sorted in ascending order.
        * @see https://pkg.go.dev/sort/#SearchFloat64s
    **/
    static public inline function searchFloat64s(_a:go.Slice<go.GoFloat64>, _x:go.GoFloat64):go.GoInt return go._internal.sort.Sort_searchfloat64s.searchFloat64s(_a, _x);
    /**
        * SearchStrings searches for x in a sorted slice of strings and returns the index
        * as specified by Search. The return value is the index to insert x if x is not
        * present (it could be len(a)).
        * The slice must be sorted in ascending order.
        * @see https://pkg.go.dev/sort/#SearchStrings
    **/
    static public inline function searchStrings(_a:go.Slice<go.GoString>, _x:go.GoString):go.GoInt return go._internal.sort.Sort_searchstrings.searchStrings(_a, _x);
    /**
        * Slice sorts the slice x given the provided less function.
        * It panics if x is not a slice.
        * 
        * The sort is not guaranteed to be stable: equal elements
        * may be reversed from their original order.
        * For a stable sort, use SliceStable.
        * 
        * The less function must satisfy the same requirements as
        * the Interface type's Less method.
        * @see https://pkg.go.dev/sort/#Slice
    **/
    static public inline function slice(_x:go.AnyInterface, _less:(go.GoInt, go.GoInt) -> Bool):Void go._internal.sort.Sort_slice.slice(_x, _less);
    /**
        * SliceStable sorts the slice x using the provided less
        * function, keeping equal elements in their original order.
        * It panics if x is not a slice.
        * 
        * The less function must satisfy the same requirements as
        * the Interface type's Less method.
        * @see https://pkg.go.dev/sort/#SliceStable
    **/
    static public inline function sliceStable(_x:go.AnyInterface, _less:(go.GoInt, go.GoInt) -> Bool):Void go._internal.sort.Sort_slicestable.sliceStable(_x, _less);
    /**
        * SliceIsSorted reports whether the slice x is sorted according to the provided less function.
        * It panics if x is not a slice.
        * @see https://pkg.go.dev/sort/#SliceIsSorted
    **/
    static public inline function sliceIsSorted(_x:go.AnyInterface, _less:(go.GoInt, go.GoInt) -> Bool):Bool return go._internal.sort.Sort_sliceissorted.sliceIsSorted(_x, _less);
    /**
        * Sort sorts data in ascending order as determined by the Less method.
        * It makes one call to data.Len to determine n and O(n*log(n)) calls to
        * data.Less and data.Swap. The sort is not guaranteed to be stable.
        * 
        * Note: in many situations, the newer slices.SortFunc function is more
        * ergonomic and runs faster.
        * @see https://pkg.go.dev/sort/#Sort
    **/
    static public inline function sort(_data:Interface):Void go._internal.sort.Sort_sort.sort(_data);
    /**
        * Reverse returns the reverse order for data.
        * @see https://pkg.go.dev/sort/#Reverse
    **/
    static public inline function reverse(_data:Interface):go._internal.sort.Sort_interface.Interface return go._internal.sort.Sort_reverse.reverse(_data);
    /**
        * IsSorted reports whether data is sorted.
        * 
        * Note: in many situations, the newer slices.IsSortedFunc function is more
        * ergonomic and runs faster.
        * @see https://pkg.go.dev/sort/#IsSorted
    **/
    static public inline function isSorted(_data:Interface):Bool return go._internal.sort.Sort_issorted.isSorted(_data);
    /**
        * Ints sorts a slice of ints in increasing order.
        * 
        * Note: consider using the newer slices.Sort function, which runs faster.
        * @see https://pkg.go.dev/sort/#Ints
    **/
    static public inline function ints(_x:go.Slice<go.GoInt>):Void go._internal.sort.Sort_ints.ints(_x);
    /**
        * Float64s sorts a slice of float64s in increasing order.
        * Not-a-number (NaN) values are ordered before other values.
        * 
        * Note: consider using the newer slices.Sort function, which runs faster.
        * @see https://pkg.go.dev/sort/#Float64s
    **/
    static public inline function float64s(_x:go.Slice<go.GoFloat64>):Void go._internal.sort.Sort_float64s.float64s(_x);
    /**
        * Strings sorts a slice of strings in increasing order.
        * 
        * Note: consider using the newer slices.Sort function, which runs faster.
        * @see https://pkg.go.dev/sort/#Strings
    **/
    static public inline function strings(_x:go.Slice<go.GoString>):Void go._internal.sort.Sort_strings.strings(_x);
    /**
        * IntsAreSorted reports whether the slice x is sorted in increasing order.
        * 
        * Note: consider using the newer slices.IsSorted function, which runs faster.
        * @see https://pkg.go.dev/sort/#IntsAreSorted
    **/
    static public inline function intsAreSorted(_x:go.Slice<go.GoInt>):Bool return go._internal.sort.Sort_intsaresorted.intsAreSorted(_x);
    /**
        * Float64sAreSorted reports whether the slice x is sorted in increasing order,
        * with not-a-number (NaN) values before any other values.
        * 
        * Note: consider using the newer slices.IsSorted function, which runs faster.
        * @see https://pkg.go.dev/sort/#Float64sAreSorted
    **/
    static public inline function float64sAreSorted(_x:go.Slice<go.GoFloat64>):Bool return go._internal.sort.Sort_float64saresorted.float64sAreSorted(_x);
    /**
        * StringsAreSorted reports whether the slice x is sorted in increasing order.
        * 
        * Note: consider using the newer slices.IsSorted function, which runs faster.
        * @see https://pkg.go.dev/sort/#StringsAreSorted
    **/
    static public inline function stringsAreSorted(_x:go.Slice<go.GoString>):Bool return go._internal.sort.Sort_stringsaresorted.stringsAreSorted(_x);
    /**
        * Stable sorts data in ascending order as determined by the Less method,
        * while keeping the original order of equal elements.
        * 
        * It makes one call to data.Len to determine n, O(n*log(n)) calls to
        * data.Less and O(n*log(n)*log(n)) calls to data.Swap.
        * 
        * Note: in many situations, the newer slices.SortStableFunc function is more
        * ergonomic and runs faster.
        * @see https://pkg.go.dev/sort/#Stable
    **/
    static public inline function stable(_data:Interface):Void go._internal.sort.Sort_stable.stable(_data);
}
