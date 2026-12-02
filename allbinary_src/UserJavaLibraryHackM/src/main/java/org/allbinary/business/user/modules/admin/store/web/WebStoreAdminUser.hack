// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store\web;

class WebStoreAdminUser extends \org\allbinary\business\user\modules\User {
    public static bool $jci_WebStoreAdminUser = false;

    public static function jclinit(): void {
        if (self::$jci_WebStoreAdminUser) {
            return;
        }
        self::$jci_WebStoreAdminUser = true;
    }

    public function initFields_WebStoreAdminUser(): this {
        return $this;
    }
    public function jinit_WebStoreAdminUser_0(): this {
        $this->jinit_User_0();
        $this->initFields_WebStoreAdminUser();
        return $this;
    }
    public function jinit_WebStoreAdminUser_1(dynamic $userHashMap): this {
        $this->jinit_User_1($userHashMap);
        $this->initFields_WebStoreAdminUser();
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
function jclinit_WebStoreAdminUser(): void {
    \org\allbinary\business\user\modules\admin\store\web\WebStoreAdminUser::jclinit();
}

