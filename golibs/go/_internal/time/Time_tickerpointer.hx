package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
@:keep @:follow @:using(go._internal.time.Time_ticker_static_extension.Ticker_static_extension) @:using(go._internal.time.Time_tickerpointer_static_extension.TickerPointer_static_extension) typedef TickerPointer = go.Pointer<go._internal.time.Time_ticker.Ticker>;
