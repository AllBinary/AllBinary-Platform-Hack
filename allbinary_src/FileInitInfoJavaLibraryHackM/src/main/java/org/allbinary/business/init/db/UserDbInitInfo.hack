// Generated Code Do Not Modify
namespace org\allbinary\business\init\db;

class UserDbInitInfo extends \org\allbinary\business\init\db\DbInitInfo {
    public static bool $jci_UserDbInitInfo = false;
    public static dynamic $INITFILE = 'userdbinitdata.dat';

    public static function jclinit(): void {
        if (self::$jci_UserDbInitInfo) {
            return;
        }
        self::$jci_UserDbInitInfo = true;
    }

    public function initFields_UserDbInitInfo(): this {
        return $this;
    }
    public function jinit_UserDbInitInfo_0(): this {
        $this->jinit_DbInitInfo_2(self::$INITFILE, true);
        $this->initFields_UserDbInitInfo();
        return $this;
    }
    public function jinit_UserDbInitInfo_1(bool $read): this {
        $this->jinit_DbInitInfo_2(self::$INITFILE, $read);
        $this->initFields_UserDbInitInfo();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_UserDbInitInfo(): void {
    \org\allbinary\business\init\db\UserDbInitInfo::jclinit();
}

