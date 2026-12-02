// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store\web\view\editor;

class ViewEditorWebStoreAdminUserFactory extends \java\lang\Object_ implements \org\allbinary\business\user\UserFactoryInterface {
    public static bool $jci_ViewEditorWebStoreAdminUserFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ViewEditorWebStoreAdminUserFactory) {
            return;
        }
        self::$jci_ViewEditorWebStoreAdminUserFactory = true;
    }

    public function initFields_ViewEditorWebStoreAdminUserFactory(): this {
        return $this;
    }
    public function jinit_ViewEditorWebStoreAdminUserFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ViewEditorWebStoreAdminUserFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\web\view\editor\ViewEditorWebStoreAdminUser())->jinit_ViewEditorWebStoreAdminUser_0();
    }
    public function getInstance_1(dynamic $hashMap): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\web\view\editor\ViewEditorWebStoreAdminUser())->jinit_ViewEditorWebStoreAdminUser_1($hashMap);
    }
}

<<__DynamicallyCallable>>
function jclinit_ViewEditorWebStoreAdminUserFactory(): void {
    \org\allbinary\business\user\modules\admin\store\web\view\editor\ViewEditorWebStoreAdminUserFactory::jclinit();
}

