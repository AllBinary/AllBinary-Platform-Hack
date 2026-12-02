// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store\web\workflow\editor;

class WorkflowEditorWebStoreAdminUserFactory extends \java\lang\Object_ implements \org\allbinary\business\user\UserFactoryInterface {
    public static bool $jci_WorkflowEditorWebStoreAdminUserFactory = false;

    public static function jclinit(): void {
        if (self::$jci_WorkflowEditorWebStoreAdminUserFactory) {
            return;
        }
        self::$jci_WorkflowEditorWebStoreAdminUserFactory = true;
    }

    public function initFields_WorkflowEditorWebStoreAdminUserFactory(): this {
        return $this;
    }
    public function jinit_WorkflowEditorWebStoreAdminUserFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_WorkflowEditorWebStoreAdminUserFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\web\workflow\editor\WorkflowEditorWebStoreAdminUser())->jinit_WorkflowEditorWebStoreAdminUser_0();
    }
    public function getInstance_1(dynamic $hashMap): dynamic {
        return (new \org\allbinary\business\user\modules\admin\store\web\workflow\editor\WorkflowEditorWebStoreAdminUser())->jinit_WorkflowEditorWebStoreAdminUser_1($hashMap);
    }
}

<<__DynamicallyCallable>>
function jclinit_WorkflowEditorWebStoreAdminUserFactory(): void {
    \org\allbinary\business\user\modules\admin\store\web\workflow\editor\WorkflowEditorWebStoreAdminUserFactory::jclinit();
}

