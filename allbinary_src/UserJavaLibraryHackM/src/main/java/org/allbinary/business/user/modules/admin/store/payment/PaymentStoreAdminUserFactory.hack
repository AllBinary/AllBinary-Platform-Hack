// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store\payment;

class PaymentStoreAdminUserFactory extends \java\lang\Object_ implements \org\allbinary\business\user\UserFactoryInterface {
    public static bool $jci_PaymentStoreAdminUserFactory = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentStoreAdminUserFactory) {
            return;
        }
        self::$jci_PaymentStoreAdminUserFactory = true;
    }

    public function initFields_PaymentStoreAdminUserFactory(): this {
        return $this;
    }
    public function jinit_PaymentStoreAdminUserFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PaymentStoreAdminUserFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\payment\PaymentStoreAdminUser())->jinit_PaymentStoreAdminUser_0();
    }
    public function getInstance_1(dynamic $hashMap): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\payment\PaymentStoreAdminUser())->jinit_PaymentStoreAdminUser_1($hashMap);
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentStoreAdminUserFactory(): void {
    \org\allbinary\business\user\modules\admin\store\payment\PaymentStoreAdminUserFactory::jclinit();
}

