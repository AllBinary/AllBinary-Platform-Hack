// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store\order\adjust;

class AdjustOrderStoreAdminUser extends \org\allbinary\business\user\modules\User {
    public static bool $jci_AdjustOrderStoreAdminUser = false;

    public static function jclinit(): void {
        if (self::$jci_AdjustOrderStoreAdminUser) {
            return;
        }
        self::$jci_AdjustOrderStoreAdminUser = true;
    }

    public function initFields_AdjustOrderStoreAdminUser(): this {
        return $this;
    }
    public function jinit_AdjustOrderStoreAdminUser_0(): this {
        $this->jinit_User_0();
        $this->initFields_AdjustOrderStoreAdminUser();
        return $this;
    }
    public function jinit_AdjustOrderStoreAdminUser_1(dynamic $userHashMap): this {
        $this->jinit_User_1($userHashMap);
        $this->initFields_AdjustOrderStoreAdminUser();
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
function jclinit_AdjustOrderStoreAdminUser(): void {
    \org\allbinary\business\user\modules\admin\store\order\adjust\AdjustOrderStoreAdminUser::jclinit();
}

