// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\customer\affiliate;

class AffiliateUser extends \org\allbinary\business\user\modules\User {
    public dynamic $affiliateSales = null;
    public static bool $jci_AffiliateUser = false;

    public static function jclinit(): void {
        if (self::$jci_AffiliateUser) {
            return;
        }
        self::$jci_AffiliateUser = true;
    }

    public function initFields_AffiliateUser(): this {
        return $this;
    }
    public function jinit_AffiliateUser_0(): this {
        $this->jinit_User_0();
        $this->initFields_AffiliateUser();
        $this->affiliateSales = (new \org\allbinary\business\advertisement\affiliate\sales\AffiliateSales())->jinit_AffiliateSales_0();
        return $this;
    }
    public function jinit_AffiliateUser_1(dynamic $userHashMap): this {
        $this->jinit_User_1($userHashMap);
        $this->initFields_AffiliateUser();
        $this->affiliateSales = (new \org\allbinary\business\advertisement\affiliate\sales\AffiliateSales())->jinit_AffiliateSales_0();
        return $this;
    }
    public function validateSession_1(dynamic $weblisketSession): void {
        parent::validateSession_1($weblisketSession);
        $this->updateSession_1($weblisketSession);
    }
    public function updateSession_1(dynamic $weblisketSession): void {
        $weblisketSession->setStoreName_1($this->getPermissions_0());
    }
    public function isSessionValid_0(): dynamic {
        return $this->affiliateSales->isValid_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_AffiliateUser(): void {
    \org\allbinary\business\user\modules\customer\affiliate\AffiliateUser::jclinit();
}

