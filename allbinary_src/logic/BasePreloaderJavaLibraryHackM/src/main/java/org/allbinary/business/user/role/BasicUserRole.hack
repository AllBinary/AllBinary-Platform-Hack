// Generated Code Do Not Modify
namespace org\allbinary\business\user\role;

class BasicUserRole extends \java\lang\Object_ implements \java\io\Serializable {
    public int $m_int_RoleId = 0;
    public dynamic $role = null;
    public dynamic $displayValue = null;
    public int $sessionTimeout = 0;
    public int $sessionInactivityTimeout = 0;
    public static bool $jci_BasicUserRole = false;

    public static function jclinit(): void {
        if (self::$jci_BasicUserRole) {
            return;
        }
        self::$jci_BasicUserRole = true;
    }

    public function initFields_BasicUserRole(): this {
        return $this;
    }
    public function jinit_BasicUserRole_4(dynamic $aRole, int $a_int_RoleId, int $aSessionTimeout, int $aSessionInactivityTimeout): this {
        $this->jinit_BasicUserRole_5($aRole, $aRole, $a_int_RoleId, $aSessionTimeout, $aSessionInactivityTimeout);
        return $this;
    }
    public function jinit_BasicUserRole_5(dynamic $aRole, dynamic $aDisplayValue, int $a_int_RoleId, int $aSessionTimeout, int $aSessionInactivityTimeout): this {
        $this->jinit_Object_0();
        $this->initFields_BasicUserRole();
        $this->m_int_RoleId = $a_int_RoleId;
        $this->role = $aRole;
        $this->displayValue = $aDisplayValue;
        $this->sessionTimeout = $aSessionTimeout;
        $this->sessionInactivityTimeout = $aSessionInactivityTimeout;
        \org\allbinary\business\user\role\BasicUserRoles::getInstance_0()->roleVector->add_1($this);
        return $this;
    }
    public function getRoleId_0(): int {
        return $this->m_int_RoleId;
    }
    public function getRole_0(): dynamic {
        return $this->role;
    }
    public function getSessionTimeout_0(): int {
        return $this->sessionTimeout;
    }
    public function getSessionInactivityTimeout_0(): int {
        return $this->sessionInactivityTimeout;
    }
    public function equals_1(dynamic $basicUserRole): bool {
        if (($this->getRoleId_0() == $basicUserRole->getRoleId_0())) {
            return true;
        }
        return false;
    }
    public function toString_0(): dynamic {
        return $this->getRole_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicUserRole(): void {
    \org\allbinary\business\user\role\BasicUserRole::jclinit();
}

