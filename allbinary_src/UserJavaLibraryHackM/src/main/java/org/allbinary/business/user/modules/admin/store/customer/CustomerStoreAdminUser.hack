// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store\customer;

class CustomerStoreAdminUser extends \org\allbinary\business\user\modules\User {
    public static bool $jci_CustomerStoreAdminUser = false;

    public static function jclinit(): void {
        if (self::$jci_CustomerStoreAdminUser) {
            return;
        }
        self::$jci_CustomerStoreAdminUser = true;
    }

    public function initFields_CustomerStoreAdminUser(): this {
        return $this;
    }
    public function jinit_CustomerStoreAdminUser_0(): this {
        $this->jinit_User_0();
        $this->initFields_CustomerStoreAdminUser();
        return $this;
    }
    public function jinit_CustomerStoreAdminUser_1(dynamic $userHashMap): this {
        $this->jinit_User_1($userHashMap);
        $this->initFields_CustomerStoreAdminUser();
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
function jclinit_CustomerStoreAdminUser(): void {
    \org\allbinary\business\user\modules\admin\store\customer\CustomerStoreAdminUser::jclinit();
}

