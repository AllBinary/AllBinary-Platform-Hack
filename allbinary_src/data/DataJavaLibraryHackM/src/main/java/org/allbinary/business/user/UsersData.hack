// Generated Code Do Not Modify
namespace org\allbinary\business\user;

class UsersData extends \java\lang\Object_ {
    public static bool $jci_UsersData = false;
    public static dynamic $NAME = 'USERS_NAME';

    public static function jclinit(): void {
        if (self::$jci_UsersData) {
            return;
        }
        self::$jci_UsersData = true;
    }

    public function initFields_UsersData(): this {
        return $this;
    }
    public function jinit_UsersData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UsersData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_UsersData(): void {
    \org\allbinary\business\user\UsersData::jclinit();
}

