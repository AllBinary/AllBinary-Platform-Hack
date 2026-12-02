// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store\web\wizard;

class WizardWebStoreAdminUser extends \org\allbinary\business\user\modules\User {
    public static bool $jci_WizardWebStoreAdminUser = false;

    public static function jclinit(): void {
        if (self::$jci_WizardWebStoreAdminUser) {
            return;
        }
        self::$jci_WizardWebStoreAdminUser = true;
    }

    public function initFields_WizardWebStoreAdminUser(): this {
        return $this;
    }
    public function jinit_WizardWebStoreAdminUser_0(): this {
        $this->jinit_User_0();
        $this->initFields_WizardWebStoreAdminUser();
        return $this;
    }
    public function jinit_WizardWebStoreAdminUser_1(dynamic $userHashMap): this {
        $this->jinit_User_1($userHashMap);
        $this->initFields_WizardWebStoreAdminUser();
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
function jclinit_WizardWebStoreAdminUser(): void {
    \org\allbinary\business\user\modules\admin\store\web\wizard\WizardWebStoreAdminUser::jclinit();
}

