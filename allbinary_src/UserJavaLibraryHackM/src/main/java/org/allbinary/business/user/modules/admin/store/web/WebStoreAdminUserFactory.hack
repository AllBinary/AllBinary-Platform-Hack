// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store\web;

class WebStoreAdminUserFactory extends \java\lang\Object_ implements \org\allbinary\business\user\UserFactoryInterface {
    public static bool $jci_WebStoreAdminUserFactory = false;

    public static function jclinit(): void {
        if (self::$jci_WebStoreAdminUserFactory) {
            return;
        }
        self::$jci_WebStoreAdminUserFactory = true;
    }

    public function initFields_WebStoreAdminUserFactory(): this {
        return $this;
    }
    public function jinit_WebStoreAdminUserFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_WebStoreAdminUserFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\web\WebStoreAdminUser())->jinit_WebStoreAdminUser_0();
    }
    public function getInstance_1(dynamic $hashMap): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\web\WebStoreAdminUser())->jinit_WebStoreAdminUser_1($hashMap);
    }
}

<<__DynamicallyCallable>>
function jclinit_WebStoreAdminUserFactory(): void {
    \org\allbinary\business\user\modules\admin\store\web\WebStoreAdminUserFactory::jclinit();
}

