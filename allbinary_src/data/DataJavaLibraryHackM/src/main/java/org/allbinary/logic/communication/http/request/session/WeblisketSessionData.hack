// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\http\request\session;

class WeblisketSessionData extends \java\lang\Object_ {
    public static bool $jci_WeblisketSessionData = false;
    public static dynamic $INVALIDATESESSION = 'SESSION_INVALIDATE_SESSION';
    public static dynamic $ATTEMPTS = 'SESSION_ATTEMPTS';
    public static dynamic $TIMEOUT = 'SESSION_TIMEOUT';
    public static dynamic $REMOVABLEUSERNAME = 'SESSION_REMOVABLE_USER_NAME';
    public static dynamic $REMOVABLEPASSWORD = 'SESSION_REMOVABLE_PASSWORD';
    public static dynamic $REMOVABLENEWPASSWORD = 'SESSION_REMOVABLE_NEW_PASSWORD';
    public static dynamic $REMOVABLEREENTERNEWPASSWORD = 'SESSION_REMOVABLE_REENTER_NEW_PASSWORD';
    public static dynamic $AUTHENTICATED = 'SESSION_AUTHENTICATED';

    public static function jclinit(): void {
        if (self::$jci_WeblisketSessionData) {
            return;
        }
        self::$jci_WeblisketSessionData = true;
    }

    public function initFields_WeblisketSessionData(): this {
        return $this;
    }
    public function jinit_WeblisketSessionData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_WeblisketSessionData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_WeblisketSessionData(): void {
    \org\allbinary\logic\communication\http\request\session\WeblisketSessionData::jclinit();
}

