// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store\order\adjust;

class AdjustOrderStoreAdminUserFactory extends \java\lang\Object_ implements \org\allbinary\business\user\UserFactoryInterface {
    public static bool $jci_AdjustOrderStoreAdminUserFactory = false;

    public static function jclinit(): void {
        if (self::$jci_AdjustOrderStoreAdminUserFactory) {
            return;
        }
        self::$jci_AdjustOrderStoreAdminUserFactory = true;
    }

    public function initFields_AdjustOrderStoreAdminUserFactory(): this {
        return $this;
    }
    public function jinit_AdjustOrderStoreAdminUserFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AdjustOrderStoreAdminUserFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\order\adjust\AdjustOrderStoreAdminUser())->jinit_AdjustOrderStoreAdminUser_0();
    }
    public function getInstance_1(dynamic $hashMap): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\order\adjust\AdjustOrderStoreAdminUser())->jinit_AdjustOrderStoreAdminUser_1($hashMap);
    }
}

<<__DynamicallyCallable>>
function jclinit_AdjustOrderStoreAdminUserFactory(): void {
    \org\allbinary\business\user\modules\admin\store\order\adjust\AdjustOrderStoreAdminUserFactory::jclinit();
}

