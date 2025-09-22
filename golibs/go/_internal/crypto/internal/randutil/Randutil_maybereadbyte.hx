package go._internal.crypto.internal.randutil;
function maybeReadByte(_r:go._internal.io.Io_reader.Reader):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/randutil/randutil.go#L26"
        go._internal.crypto.internal.randutil.Randutil__closedchanonce._closedChanOnce.do_(function():Void {
            go._internal.crypto.internal.randutil.Randutil__closedchan._closedChan = (new go.Chan<go._internal.crypto.internal.randutil.Randutil_t__struct_14.T__struct_14>(0, () -> ({  } : go._internal.crypto.internal.randutil.Randutil_t__struct_14.T__struct_14)) : go.Chan<go._internal.crypto.internal.randutil.Randutil_t__struct_14.T__struct_14>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/randutil/randutil.go#L28"
            if (go._internal.crypto.internal.randutil.Randutil__closedchan._closedChan != null) go._internal.crypto.internal.randutil.Randutil__closedchan._closedChan.__close__();
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/randutil/randutil.go#L31"
        {
            var __select__ = true;
            var __c__0 = null;
var __c__1 = null;
            while (__select__) {
                if ({
                    if (__c__0 == null) {
                        __c__0 = go._internal.crypto.internal.randutil.Randutil__closedchan._closedChan;
                    };
                    __c__0 != null && __c__0.__isGet__(true);
                }) {
                    __select__ = false;
                    {
                        __c__0.__get__();
                        {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/randutil/randutil.go#L33"
                            return;
                        };
                    };
                } else if ({
                    if (__c__1 == null) {
                        __c__1 = go._internal.crypto.internal.randutil.Randutil__closedchan._closedChan;
                    };
                    __c__1 != null && __c__1.__isGet__(true);
                }) {
                    __select__ = false;
                    {
                        __c__1.__get__();
                        {
                            var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(1, 1).__setNumber32__();
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/randutil/randutil.go#L36"
                            _r.read((_buf.__slice__(0) : go.Slice<go.GoUInt8>));
                        };
                    };
                };
                #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                go._internal.internal.Async.tick();
            };
            __c__0.__reset__();
__c__1.__reset__();
        };
    }
