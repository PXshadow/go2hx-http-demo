package go.sync;
/**
    * A Locker represents an object that can be locked and unlocked.
    
    
    * @see https://pkg.go.dev/sync/#Locker
**/
@:eager typedef Locker = go._internal.sync.Sync_locker.Locker;
/**
    * Cond implements a condition variable, a rendezvous point
    * for goroutines waiting for or announcing the occurrence
    * of an event.
    * 
    * Each Cond has an associated Locker L (often a *Mutex or *RWMutex),
    * which must be held when changing the condition and
    * when calling the Wait method.
    * 
    * A Cond must not be copied after first use.
    * 
    * In the terminology of the Go memory model, Cond arranges that
    * a call to Broadcast or Signal “synchronizes before” any Wait call
    * that it unblocks.
    * 
    * For many simple use cases, users will be better off using channels than a
    * Cond (Broadcast corresponds to closing a channel, and Signal corresponds to
    * sending on a channel).
    * 
    * For more on replacements for sync.Cond, see [Roberto Clapis's series on
    * advanced concurrency patterns], as well as [Bryan Mills's talk on concurrency
    * patterns].
    * 
    * [Roberto Clapis's series on advanced concurrency patterns]: https://blogtitle.github.io/categories/concurrency/
    * [Bryan Mills's talk on concurrency patterns]: https://drive.google.com/file/d/1nPdvhB0PutEJzdCq5ms6UI58dp50fcAN/view
    
    
    * @see https://pkg.go.dev/sync/#Cond
**/
@:eager typedef Cond = go._internal.sync.Sync_cond.Cond;
/**
    * Map is like a Go map[interface{}]interface{} but is safe for concurrent use
    * by multiple goroutines without additional locking or coordination.
    * Loads, stores, and deletes run in amortized constant time.
    * 
    * The Map type is specialized. Most code should use a plain Go map instead,
    * with separate locking or coordination, for better type safety and to make it
    * easier to maintain other invariants along with the map content.
    * 
    * The Map type is optimized for two common use cases: (1) when the entry for a given
    * key is only ever written once but read many times, as in caches that only grow,
    * or (2) when multiple goroutines read, write, and overwrite entries for disjoint
    * sets of keys. In these two cases, use of a Map may significantly reduce lock
    * contention compared to a Go map paired with a separate Mutex or RWMutex.
    * 
    * The zero Map is empty and ready for use. A Map must not be copied after first use.
    * 
    * In the terminology of the Go memory model, Map arranges that a write operation
    * “synchronizes before” any read operation that observes the effect of the write, where
    * read and write operations are defined as follows.
    * Load, LoadAndDelete, LoadOrStore, Swap, CompareAndSwap, and CompareAndDelete
    * are read operations; Delete, LoadAndDelete, Store, and Swap are write operations;
    * LoadOrStore is a write operation when it returns loaded set to false;
    * CompareAndSwap is a write operation when it returns swapped set to true;
    * and CompareAndDelete is a write operation when it returns deleted set to true.
    
    
    * @see https://pkg.go.dev/sync/#Map_
**/
@:eager typedef Map_ = go._internal.sync.Sync_map_.Map_;
/**
    * A Mutex is a mutual exclusion lock.
    * The zero value for a Mutex is an unlocked mutex.
    * 
    * A Mutex must not be copied after first use.
    * 
    * In the terminology of the Go memory model,
    * the n'th call to Unlock “synchronizes before” the m'th call to Lock
    * for any n < m.
    * A successful call to TryLock is equivalent to a call to Lock.
    * A failed call to TryLock does not establish any “synchronizes before”
    * relation at all.
    
    
    * @see https://pkg.go.dev/sync/#Mutex
**/
@:eager typedef Mutex = go._internal.sync.Sync_mutex.Mutex;
/**
    * Once is an object that will perform exactly one action.
    * 
    * A Once must not be copied after first use.
    * 
    * In the terminology of the Go memory model,
    * the return from f “synchronizes before”
    * the return from any call of once.Do(f).
    
    
    * @see https://pkg.go.dev/sync/#Once
**/
@:eager typedef Once = go._internal.sync.Sync_once.Once;
/**
    * A Pool is a set of temporary objects that may be individually saved and
    * retrieved.
    * 
    * Any item stored in the Pool may be removed automatically at any time without
    * notification. If the Pool holds the only reference when this happens, the
    * item might be deallocated.
    * 
    * A Pool is safe for use by multiple goroutines simultaneously.
    * 
    * Pool's purpose is to cache allocated but unused items for later reuse,
    * relieving pressure on the garbage collector. That is, it makes it easy to
    * build efficient, thread-safe free lists. However, it is not suitable for all
    * free lists.
    * 
    * An appropriate use of a Pool is to manage a group of temporary items
    * silently shared among and potentially reused by concurrent independent
    * clients of a package. Pool provides a way to amortize allocation overhead
    * across many clients.
    * 
    * An example of good use of a Pool is in the fmt package, which maintains a
    * dynamically-sized store of temporary output buffers. The store scales under
    * load (when many goroutines are actively printing) and shrinks when
    * quiescent.
    * 
    * On the other hand, a free list maintained as part of a short-lived object is
    * not a suitable use for a Pool, since the overhead does not amortize well in
    * that scenario. It is more efficient to have such objects implement their own
    * free list.
    * 
    * A Pool must not be copied after first use.
    * 
    * In the terminology of the Go memory model, a call to Put(x) “synchronizes before”
    * a call to Get returning that same value x.
    * Similarly, a call to New returning x “synchronizes before”
    * a call to Get returning that same value x.
    
    
    * @see https://pkg.go.dev/sync/#Pool
**/
@:eager typedef Pool = go._internal.sync.Sync_pool.Pool;
/**
    * A RWMutex is a reader/writer mutual exclusion lock.
    * The lock can be held by an arbitrary number of readers or a single writer.
    * The zero value for a RWMutex is an unlocked mutex.
    * 
    * A RWMutex must not be copied after first use.
    * 
    * If a goroutine holds a RWMutex for reading and another goroutine might
    * call Lock, no goroutine should expect to be able to acquire a read lock
    * until the initial read lock is released. In particular, this prohibits
    * recursive read locking. This is to ensure that the lock eventually becomes
    * available; a blocked Lock call excludes new readers from acquiring the
    * lock.
    * 
    * In the terminology of the Go memory model,
    * the n'th call to Unlock “synchronizes before” the m'th call to Lock
    * for any n < m, just as for Mutex.
    * For any call to RLock, there exists an n such that
    * the n'th call to Unlock “synchronizes before” that call to RLock,
    * and the corresponding call to RUnlock “synchronizes before”
    * the n+1'th call to Lock.
    
    
    * @see https://pkg.go.dev/sync/#RWMutex
**/
@:eager typedef RWMutex = go._internal.sync.Sync_rwmutex.RWMutex;
/**
    * A WaitGroup waits for a collection of goroutines to finish.
    * The main goroutine calls Add to set the number of
    * goroutines to wait for. Then each of the goroutines
    * runs and calls Done when finished. At the same time,
    * Wait can be used to block until all goroutines have finished.
    * 
    * A WaitGroup must not be copied after first use.
    * 
    * In the terminology of the Go memory model, a call to Done
    * “synchronizes before” the return of any Wait call that it unblocks.
    
    
    * @see https://pkg.go.dev/sync/#WaitGroup
**/
@:eager typedef WaitGroup = go._internal.sync.Sync_waitgroup.WaitGroup;
@:eager typedef Cond_asInterface = go._internal.sync.Sync_cond_asinterface.Cond_asInterface;
@:eager typedef CondPointer = go._internal.sync.Sync_condpointer.CondPointer;
@:eager typedef Map__asInterface = go._internal.sync.Sync_map__asinterface.Map__asInterface;
@:eager typedef Map_Pointer = go._internal.sync.Sync_map_pointer.Map_Pointer;
@:eager typedef Mutex_asInterface = go._internal.sync.Sync_mutex_asinterface.Mutex_asInterface;
@:eager typedef MutexPointer = go._internal.sync.Sync_mutexpointer.MutexPointer;
@:eager typedef Once_asInterface = go._internal.sync.Sync_once_asinterface.Once_asInterface;
@:eager typedef OncePointer = go._internal.sync.Sync_oncepointer.OncePointer;
@:eager typedef Pool_asInterface = go._internal.sync.Sync_pool_asinterface.Pool_asInterface;
@:eager typedef PoolPointer = go._internal.sync.Sync_poolpointer.PoolPointer;
@:eager typedef RWMutex_asInterface = go._internal.sync.Sync_rwmutex_asinterface.RWMutex_asInterface;
@:eager typedef RWMutexPointer = go._internal.sync.Sync_rwmutexpointer.RWMutexPointer;
@:eager typedef WaitGroup_asInterface = go._internal.sync.Sync_waitgroup_asinterface.WaitGroup_asInterface;
@:eager typedef WaitGroupPointer = go._internal.sync.Sync_waitgrouppointer.WaitGroupPointer;
@:eager typedef CondPointer_asInterface = go._internal.sync.Sync_condpointer_asinterface.CondPointer_asInterface;
@:eager typedef CondPointerPointer = go._internal.sync.Sync_condpointerpointer.CondPointerPointer;
@:eager typedef Map_Pointer_asInterface = go._internal.sync.Sync_map_pointer_asinterface.Map_Pointer_asInterface;
@:eager typedef Map_PointerPointer = go._internal.sync.Sync_map_pointerpointer.Map_PointerPointer;
@:eager typedef MutexPointer_asInterface = go._internal.sync.Sync_mutexpointer_asinterface.MutexPointer_asInterface;
@:eager typedef MutexPointerPointer = go._internal.sync.Sync_mutexpointerpointer.MutexPointerPointer;
@:eager typedef OncePointer_asInterface = go._internal.sync.Sync_oncepointer_asinterface.OncePointer_asInterface;
@:eager typedef OncePointerPointer = go._internal.sync.Sync_oncepointerpointer.OncePointerPointer;
@:eager typedef PoolPointer_asInterface = go._internal.sync.Sync_poolpointer_asinterface.PoolPointer_asInterface;
@:eager typedef PoolPointerPointer = go._internal.sync.Sync_poolpointerpointer.PoolPointerPointer;
@:eager typedef RWMutexPointer_asInterface = go._internal.sync.Sync_rwmutexpointer_asinterface.RWMutexPointer_asInterface;
@:eager typedef RWMutexPointerPointer = go._internal.sync.Sync_rwmutexpointerpointer.RWMutexPointerPointer;
@:eager typedef WaitGroupPointer_asInterface = go._internal.sync.Sync_waitgrouppointer_asinterface.WaitGroupPointer_asInterface;
@:eager typedef WaitGroupPointerPointer = go._internal.sync.Sync_waitgrouppointerpointer.WaitGroupPointerPointer;
/**
    * Package sync provides basic synchronization primitives such as mutual
    * exclusion locks. Other than the Once and WaitGroup types, most are intended
    * for use by low-level library routines. Higher-level synchronization is
    * better done via channels and communication.
    * 
    * Values containing the types defined in this package should not be copied.
**/
class Sync {
    /**
        * NewCond returns a new Cond with Locker l.
        * @see https://pkg.go.dev/sync/#NewCond
    **/
    static public inline function newCond(_l:Locker):go.Ref<go._internal.sync.Sync_cond.Cond> return go._internal.sync.Sync_newcond.newCond(_l);
    /**
        * OnceFunc returns a function that invokes f only once. The returned function
        * may be called concurrently.
        * 
        * If f panics, the returned function will panic with the same value on every call.
        * @see https://pkg.go.dev/sync/#OnceFunc
    **/
    static public inline function onceFunc(_f:() -> Void):() -> Void return go._internal.sync.Sync_oncefunc.onceFunc(_f);
    /**
        * OnceValue returns a function that invokes f only once and returns the value
        * returned by f. The returned function may be called concurrently.
        * 
        * If f panics, the returned function will panic with the same value on every call.
        * @see https://pkg.go.dev/sync/#OnceValue
    **/
    static public inline extern overload function onceValue<T_>(_f:() -> T_):() -> T_ return go._internal.sync.Sync_oncevalue.onceValue(_f);
    /**
        * OnceValues returns a function that invokes f only once and returns the values
        * returned by f. The returned function may be called concurrently.
        * 
        * If f panics, the returned function will panic with the same value on every call.
        * @see https://pkg.go.dev/sync/#OnceValues
    **/
    static public inline extern overload function onceValues<T1, T2>(_f:() -> go.Tuple<T1, T2>):() -> { var _0 : T1; var _1 : T2; } return go._internal.sync.Sync_oncevalues.onceValues(_f);
}
