package go._internal.log;
import go._internal.os.Os;
import go._internal.log.internal.Internal;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.time.Time;
import go._internal.runtime.Runtime;
@:keep var __init_go2hx__ = {
        try {
            var __tmp__0 = go._internal.log.Log__std._std, __tmp__1 = go._internal.log.Log__bufferpool._bufferPool;
            go._internal.log.internal.Internal_defaultoutput.defaultOutput = function(_pc:go.GoUIntptr, _data:go.Slice<go.GoUInt8>):go.Error {
                //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L251"
                return go._internal.log.Log__std._std._output(_pc, (0 : go.GoInt), function(_buf:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/log/log.go#L252"
                    return (_buf.__append__(...(_data : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                });
            };
        } catch(__exception__) if (__exception__.message != "__return__") throw __exception__;
        true;
    };
