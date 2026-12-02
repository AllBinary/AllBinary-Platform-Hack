// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\customer\wholesale;

class WholesaleUser extends \org\allbinary\business\user\modules\User {
    public static bool $jci_WholesaleUser = false;

    public static function jclinit(): void {
        if (self::$jci_WholesaleUser) {
            return;
        }
        self::$jci_WholesaleUser = true;
    }

    public function initFields_WholesaleUser(): this {
        return $this;
    }
    public function jinit_WholesaleUser_0(): this {
        $this->jinit_User_0();
        $this->initFields_WholesaleUser();
        return $this;
    }
    public function jinit_WholesaleUser_1(dynamic $userHashMap): this {
        $this->jinit_User_1($userHashMap);
        $this->initFields_WholesaleUser();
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
function jclinit_WholesaleUser(): void {
    \org\allbinary\business\user\modules\customer\wholesale\WholesaleUser::jclinit();
}

