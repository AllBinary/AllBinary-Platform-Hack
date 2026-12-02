// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store\customer;

class CustomerStoreAdminUserFactory extends \java\lang\Object_ implements \org\allbinary\business\user\UserFactoryInterface {
    public static bool $jci_CustomerStoreAdminUserFactory = false;

    public static function jclinit(): void {
        if (self::$jci_CustomerStoreAdminUserFactory) {
            return;
        }
        self::$jci_CustomerStoreAdminUserFactory = true;
    }

    public function initFields_CustomerStoreAdminUserFactory(): this {
        return $this;
    }
    public function jinit_CustomerStoreAdminUserFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CustomerStoreAdminUserFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\customer\CustomerStoreAdminUser())->jinit_CustomerStoreAdminUser_0();
    }
    public function getInstance_1(dynamic $hashMap): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\customer\CustomerStoreAdminUser())->jinit_CustomerStoreAdminUser_1($hashMap);
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomerStoreAdminUserFactory(): void {
    \org\allbinary\business\user\modules\admin\store\customer\CustomerStoreAdminUserFactory::jclinit();
}

