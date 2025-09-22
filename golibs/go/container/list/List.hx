package go.container.list;
/**
    * Element is an element of a linked list.
    
    
    * @see https://pkg.go.dev/container/list/#Element
**/
@:eager typedef Element = go._internal.container.list.List_element.Element;
/**
    * List represents a doubly linked list.
    * The zero value for List is an empty list ready to use.
    
    
    * @see https://pkg.go.dev/container/list/#List
**/
@:eager typedef List_ = go._internal.container.list.List_list.List;
@:eager typedef Element_asInterface = go._internal.container.list.List_element_asinterface.Element_asInterface;
@:eager typedef ElementPointer = go._internal.container.list.List_elementpointer.ElementPointer;
@:eager typedef List_asInterface = go._internal.container.list.List_list_asinterface.List_asInterface;
@:eager typedef ListPointer = go._internal.container.list.List_listpointer.ListPointer;
@:eager typedef ElementPointer_asInterface = go._internal.container.list.List_elementpointer_asinterface.ElementPointer_asInterface;
@:eager typedef ElementPointerPointer = go._internal.container.list.List_elementpointerpointer.ElementPointerPointer;
@:eager typedef ListPointer_asInterface = go._internal.container.list.List_listpointer_asinterface.ListPointer_asInterface;
@:eager typedef ListPointerPointer = go._internal.container.list.List_listpointerpointer.ListPointerPointer;
/**
    * Package list implements a doubly linked list.
    * 
    * To iterate over a list (where l is a *List):
    * 
    * 	for e := l.Front(); e != nil; e = e.Next() {
    * 		// do something with e.Value
    * 	}
**/
class List {
    /**
        * New returns an initialized list.
        * @see https://pkg.go.dev/container/list/#New_
    **/
    static public inline function new_():go.Ref<go._internal.container.list.List_list.List> return go._internal.container.list.List_new_.new_();
}
