// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store\product;

class ProductStoreAdminUserFactory extends \java\lang\Object_ implements \org\allbinary\business\user\UserFactoryInterface {
    public static bool $jci_ProductStoreAdminUserFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ProductStoreAdminUserFactory) {
            return;
        }
        self::$jci_ProductStoreAdminUserFactory = true;
    }

    public function initFields_ProductStoreAdminUserFactory(): this {
        return $this;
    }
    public function jinit_ProductStoreAdminUserFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ProductStoreAdminUserFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\product\ProductStoreAdminUser())->jinit_ProductStoreAdminUser_0();
    }
    public function getInstance_1(dynamic $hashMap): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\product\ProductStoreAdminUser())->jinit_ProductStoreAdminUser_1($hashMap);
    }
}

<<__DynamicallyCallable>>
function jclinit_ProductStoreAdminUserFactory(): void {
    \org\allbinary\business\user\modules\admin\store\product\ProductStoreAdminUserFactory::jclinit();
}

