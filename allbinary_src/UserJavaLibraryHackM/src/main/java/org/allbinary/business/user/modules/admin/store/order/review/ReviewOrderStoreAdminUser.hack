// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store\order\review;

class ReviewOrderStoreAdminUser extends \org\allbinary\business\user\modules\User {
    public static bool $jci_ReviewOrderStoreAdminUser = false;

    public static function jclinit(): void {
        if (self::$jci_ReviewOrderStoreAdminUser) {
            return;
        }
        self::$jci_ReviewOrderStoreAdminUser = true;
    }

    public function initFields_ReviewOrderStoreAdminUser(): this {
        return $this;
    }
    public function jinit_ReviewOrderStoreAdminUser_0(): this {
        $this->jinit_User_0();
        $this->initFields_ReviewOrderStoreAdminUser();
        return $this;
    }
    public function jinit_ReviewOrderStoreAdminUser_1(dynamic $userHashMap): this {
        $this->jinit_User_1($userHashMap);
        $this->initFields_ReviewOrderStoreAdminUser();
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
function jclinit_ReviewOrderStoreAdminUser(): void {
    \org\allbinary\business\user\modules\admin\store\order\review\ReviewOrderStoreAdminUser::jclinit();
}

