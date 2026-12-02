// Generated Code Do Not Modify
namespace org\allbinary\business\user\role;

class BasicUserRoleData extends \java\lang\Object_ {
    public static bool $jci_BasicUserRoleData = false;
    public static dynamic $NAME = 'BASIC_USER_ROLE_NAME';

    public static function jclinit(): void {
        if (self::$jci_BasicUserRoleData) {
            return;
        }
        self::$jci_BasicUserRoleData = true;
    }

    public function initFields_BasicUserRoleData(): this {
        return $this;
    }
    public function jinit_BasicUserRoleData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicUserRoleData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicUserRoleData(): void {
    \org\allbinary\business\user\role\BasicUserRoleData::jclinit();
}

