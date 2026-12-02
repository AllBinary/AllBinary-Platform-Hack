// Generated Code Do Not Modify
namespace org\allbinary\business\user\role;

class UserRole extends \java\lang\Object_ implements \java\io\Serializable {
    public dynamic $basicUserRole = null;
    public dynamic $userFactoryInterface = null;
    public static bool $jci_UserRole = false;

    public static function jclinit(): void {
        if (self::$jci_UserRole) {
            return;
        }
        self::$jci_UserRole = true;
    }

    public function initFields_UserRole(): this {
        return $this;
    }
    public function jinit_UserRole_2(dynamic $aBasicUserRole, dynamic $aUserFactoryInterface): this {
        $this->jinit_Object_0();
        $this->initFields_UserRole();
        $this->basicUserRole = $aBasicUserRole;
        $this->userFactoryInterface = $aUserFactoryInterface;
        return $this;
    }
    public function toString_0(): dynamic {
        return $this->basicUserRole->toString_0();
    }
    public function getBasicUserRole_0(): dynamic {
        return $this->basicUserRole;
    }
    public function getUserFactory_0(): dynamic {
        return $this->userFactoryInterface;
    }
    public function getSessionTimeout_0(): int {
        return $this->basicUserRole->getSessionTimeout_0();
    }
    public function getSessionInactivityTimeout_0(): int {
        return $this->basicUserRole->getSessionInactivityTimeout_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_UserRole(): void {
    \org\allbinary\business\user\role\UserRole::jclinit();
}

