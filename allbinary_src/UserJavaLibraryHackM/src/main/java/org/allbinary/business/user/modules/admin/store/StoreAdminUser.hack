// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store;

class StoreAdminUser extends \org\allbinary\business\user\modules\User {
    public static bool $jci_StoreAdminUser = false;

    public static function jclinit(): void {
        if (self::$jci_StoreAdminUser) {
            return;
        }
        self::$jci_StoreAdminUser = true;
    }

    public function initFields_StoreAdminUser(): this {
        return $this;
    }
    public function jinit_StoreAdminUser_0(): this {
        $this->jinit_User_0();
        $this->initFields_StoreAdminUser();
        return $this;
    }
    public function jinit_StoreAdminUser_1(dynamic $userHashMap): this {
        $this->jinit_User_1($userHashMap);
        $this->initFields_StoreAdminUser();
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
function jclinit_StoreAdminUser(): void {
    \org\allbinary\business\user\modules\admin\store\StoreAdminUser::jclinit();
}

