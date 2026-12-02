// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\customer\subscriber;

class SubscriberUser extends \org\allbinary\business\user\modules\User {
    public dynamic $subscription = null;
    public static bool $jci_SubscriberUser = false;

    public static function jclinit(): void {
        if (self::$jci_SubscriberUser) {
            return;
        }
        self::$jci_SubscriberUser = true;
    }

    public function initFields_SubscriberUser(): this {
        return $this;
    }
    public function jinit_SubscriberUser_0(): this {
        $this->jinit_User_0();
        $this->initFields_SubscriberUser();
        $this->subscription = (new \org\allbinary\business\user\subscription\Subscription())->jinit_Subscription_0();
        return $this;
    }
    public function jinit_SubscriberUser_1(dynamic $userHashMap): this {
        $this->jinit_User_1($userHashMap);
        $this->initFields_SubscriberUser();
        $this->subscription = (new \org\allbinary\business\user\subscription\Subscription())->jinit_Subscription_0();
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
        return $this->subscription->isSubscribed_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SubscriberUser(): void {
    \org\allbinary\business\user\modules\customer\subscriber\SubscriberUser::jclinit();
}

