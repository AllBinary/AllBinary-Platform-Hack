// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store\payment;

class PaymentStoreAdminUser extends \org\allbinary\business\user\modules\User {
    public static bool $jci_PaymentStoreAdminUser = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentStoreAdminUser) {
            return;
        }
        self::$jci_PaymentStoreAdminUser = true;
    }

    public function initFields_PaymentStoreAdminUser(): this {
        return $this;
    }
    public function jinit_PaymentStoreAdminUser_0(): this {
        $this->jinit_User_0();
        $this->initFields_PaymentStoreAdminUser();
        return $this;
    }
    public function jinit_PaymentStoreAdminUser_1(dynamic $userHashMap): this {
        $this->jinit_User_1($userHashMap);
        $this->initFields_PaymentStoreAdminUser();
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
function jclinit_PaymentStoreAdminUser(): void {
    \org\allbinary\business\user\modules\admin\store\payment\PaymentStoreAdminUser::jclinit();
}

