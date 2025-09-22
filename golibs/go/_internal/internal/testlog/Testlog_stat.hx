package go._internal.internal.testlog;
function stat(_name:go.GoString):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/testlog/log.go#L66"
        {
            var _log = (go._internal.internal.testlog.Testlog_logger.logger() : go._internal.internal.testlog.Testlog_interface.Interface);
            if (_log != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/internal/testlog/log.go#L67"
                _log.stat(_name?.__copy__());
            };
        };
    }
