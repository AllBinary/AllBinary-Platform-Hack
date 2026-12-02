// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store\web\workflow\editor;

class WorkflowEditorWebStoreAdminUser extends \org\allbinary\business\user\modules\User {
    public static bool $jci_WorkflowEditorWebStoreAdminUser = false;

    public static function jclinit(): void {
        if (self::$jci_WorkflowEditorWebStoreAdminUser) {
            return;
        }
        self::$jci_WorkflowEditorWebStoreAdminUser = true;
    }

    public function initFields_WorkflowEditorWebStoreAdminUser(): this {
        return $this;
    }
    public function jinit_WorkflowEditorWebStoreAdminUser_0(): this {
        $this->jinit_User_0();
        $this->initFields_WorkflowEditorWebStoreAdminUser();
        return $this;
    }
    public function jinit_WorkflowEditorWebStoreAdminUser_1(dynamic $userHashMap): this {
        $this->jinit_User_1($userHashMap);
        $this->initFields_WorkflowEditorWebStoreAdminUser();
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
function jclinit_WorkflowEditorWebStoreAdminUser(): void {
    \org\allbinary\business\user\modules\admin\store\web\workflow\editor\WorkflowEditorWebStoreAdminUser::jclinit();
}

