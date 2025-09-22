package go.internal.oserror;
/**
    
    
    
**/
var errInvalid(get, set) : go.Error;
private function get_errInvalid():go.Error return go._internal.internal.oserror.Oserror_errinvalid.errInvalid;
private function set_errInvalid(v:go.Error):go.Error {
    go._internal.internal.oserror.Oserror_errinvalid.errInvalid = v;
    return v;
}
/**
    
    
    
**/
var errPermission(get, set) : go.Error;
private function get_errPermission():go.Error return go._internal.internal.oserror.Oserror_errpermission.errPermission;
private function set_errPermission(v:go.Error):go.Error {
    go._internal.internal.oserror.Oserror_errpermission.errPermission = v;
    return v;
}
/**
    
    
    
**/
var errExist(get, set) : go.Error;
private function get_errExist():go.Error return go._internal.internal.oserror.Oserror_errexist.errExist;
private function set_errExist(v:go.Error):go.Error {
    go._internal.internal.oserror.Oserror_errexist.errExist = v;
    return v;
}
/**
    
    
    
**/
var errNotExist(get, set) : go.Error;
private function get_errNotExist():go.Error return go._internal.internal.oserror.Oserror_errnotexist.errNotExist;
private function set_errNotExist(v:go.Error):go.Error {
    go._internal.internal.oserror.Oserror_errnotexist.errNotExist = v;
    return v;
}
/**
    
    
    
**/
var errClosed(get, set) : go.Error;
private function get_errClosed():go.Error return go._internal.internal.oserror.Oserror_errclosed.errClosed;
private function set_errClosed(v:go.Error):go.Error {
    go._internal.internal.oserror.Oserror_errclosed.errClosed = v;
    return v;
}
/**
    * Package oserror defines errors values used in the os package.
    * 
    * These types are defined here to permit the syscall package to reference them.
**/
class Oserror {

}
