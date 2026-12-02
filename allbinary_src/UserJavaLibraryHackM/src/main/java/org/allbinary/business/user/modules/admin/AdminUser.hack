// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin;

class AdminUser extends \org\allbinary\business\user\modules\User {
    public static bool $jci_AdminUser = false;

    public static function jclinit(): void {
        if (self::$jci_AdminUser) {
            return;
        }
        self::$jci_AdminUser = true;
    }

    public function initFields_AdminUser(): this {
        return $this;
    }
    public function jinit_AdminUser_0(): this {
        $this->jinit_User_0();
        $this->initFields_AdminUser();
        return $this;
    }
    public function jinit_AdminUser_1(dynamic $userHashMap): this {
        $this->jinit_User_1($userHashMap);
        $this->initFields_AdminUser();
        return $this;
    }
    public function validateSession_1(dynamic $weblisketSession): void {
        parent::validateSession_1($weblisketSession);
        $this->updateSession_1($weblisketSession);
    }
    public function updateSession_1(dynamic $weblisketSession): void {
        $weblisketSession->setStoreName_1($this->getPermissions_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_AdminUser(): void {
    \org\allbinary\business\user\modules\admin\AdminUser::jclinit();
}

