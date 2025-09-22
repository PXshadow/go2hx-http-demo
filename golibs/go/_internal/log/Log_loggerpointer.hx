package go._internal.log;
import go._internal.os.Os;
import go._internal.log.internal.Internal;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.time.Time;
import go._internal.runtime.Runtime;
@:keep @:follow @:using(go._internal.log.Log_logger_static_extension.Logger_static_extension) @:using(go._internal.log.Log_loggerpointer_static_extension.LoggerPointer_static_extension) typedef LoggerPointer = go.Pointer<go._internal.log.Log_logger.Logger>;
