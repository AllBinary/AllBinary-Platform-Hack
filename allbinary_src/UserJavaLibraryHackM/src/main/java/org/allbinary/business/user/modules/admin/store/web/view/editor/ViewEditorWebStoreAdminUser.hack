// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\store\web\view\editor;

class ViewEditorWebStoreAdminUser extends \org\allbinary\business\user\modules\User {
    public static bool $jci_ViewEditorWebStoreAdminUser = false;

    public static function jclinit(): void {
        if (self::$jci_ViewEditorWebStoreAdminUser) {
            return;
        }
        self::$jci_ViewEditorWebStoreAdminUser = true;
    }

    public function initFields_ViewEditorWebStoreAdminUser(): this {
        return $this;
    }
    public function jinit_ViewEditorWebStoreAdminUser_0(): this {
        $this->jinit_User_0();
        $this->initFields_ViewEditorWebStoreAdminUser();
        return $this;
    }
    public function jinit_ViewEditorWebStoreAdminUser_1(dynamic $userHashMap): this {
        $this->jinit_User_1($userHashMap);
        $this->initFields_ViewEditorWebStoreAdminUser();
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
function jclinit_ViewEditorWebStoreAdminUser(): void {
    \org\allbinary\business\user\modules\admin\store\web\view\editor\ViewEditorWebStoreAdminUser::jclinit();
}

