// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store\product;

class ProductStoreAdminUser extends \org\allbinary\business\user\modules\User {
    public static bool $jci_ProductStoreAdminUser = false;

    public static function jclinit(): void {
        if (self::$jci_ProductStoreAdminUser) {
            return;
        }
        self::$jci_ProductStoreAdminUser = true;
    }

    public function initFields_ProductStoreAdminUser(): this {
        return $this;
    }
    public function jinit_ProductStoreAdminUser_0(): this {
        $this->jinit_User_0();
        $this->initFields_ProductStoreAdminUser();
        return $this;
    }
    public function jinit_ProductStoreAdminUser_1(dynamic $userHashMap): this {
        $this->jinit_User_1($userHashMap);
        $this->initFields_ProductStoreAdminUser();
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
function jclinit_ProductStoreAdminUser(): void {
    \org\allbinary\business\user\modules\admin\store\product\ProductStoreAdminUser::jclinit();
}

