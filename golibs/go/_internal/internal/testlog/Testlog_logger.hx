package go._internal.internal.testlog;
function logger():go._internal.internal.testlog.Testlog_interface.Interface {
        var _impl = (go._internal.internal.testlog.Testlog__logger._logger.load() : go.AnyInterface);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/testlog/log.go#L44"
        if (({
            final value = _impl;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/internal/testlog/log.go#L45"
            return (null : go._internal.internal.testlog.Testlog_interface.Interface);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/testlog/log.go#L47"
        return ((go.Go.typeAssert(_impl, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldottestlogdottestlog_interfacedotinterface.__type__godot_internaldotinternaldottestlogdotTestlog_interfacedotInterface })) : go.Ref<go._internal.internal.testlog.Testlog_interface.Interface>) : go._internal.internal.testlog.Testlog_interface.Interface);
    }
