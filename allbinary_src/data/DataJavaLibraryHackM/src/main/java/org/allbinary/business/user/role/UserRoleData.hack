// Generated Code Do Not Modify
namespace org\allbinary\business\user\role;

class UserRoleData extends \java\lang\Object_ {
    public static bool $jci_UserRoleData = false;
    public static dynamic $NAME = 'ROLE';

    public static function jclinit(): void {
        if (self::$jci_UserRoleData) {
            return;
        }
        self::$jci_UserRoleData = true;
    }

    public function initFields_UserRoleData(): this {
        return $this;
    }
    public function jinit_UserRoleData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UserRoleData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_UserRoleData(): void {
    \org\allbinary\business\user\role\UserRoleData::jclinit();
}

