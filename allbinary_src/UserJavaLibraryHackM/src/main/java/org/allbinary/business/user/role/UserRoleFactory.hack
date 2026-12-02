// Generated Code Do Not Modify
namespace org\allbinary\business\user\role;

class UserRoleFactory extends \java\lang\Object_ {
    public dynamic $basicUserRoleFactory = null;
    public dynamic $INSTALLER = null;
    public dynamic $ADMINISTRATOR = null;
    public dynamic $CUSTOMER = null;
    public dynamic $SUBSCRIBERCUSTOMER = null;
    public dynamic $WHOLESALECUSTOMER = null;
    public dynamic $STOREMANAGER = null;
    public dynamic $PRODUCTMANAGER = null;
    public dynamic $CUSTOMERMANAGER = null;
    public dynamic $PAYMENTMANAGER = null;
    public dynamic $ORDERMANAGER = null;
    public dynamic $WEBMANAGER = null;
    public dynamic $REVIEWER = null;
    public dynamic $SHIPPING = null;
    public dynamic $ADJUSTER = null;
    public dynamic $WORKFLOWEDITOR = null;
    public dynamic $WIZARD = null;
    public dynamic $VIEWEDITOR = null;
    public static bool $jci_UserRoleFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_UserRoleFactory) {
            return;
        }
        self::$jci_UserRoleFactory = true;
        self::$instance = (new \org\allbinary\business\user\role\UserRoleFactory())->jinit_UserRoleFactory_0();
    }

    public function initFields_UserRoleFactory(): this {
        $this->basicUserRoleFactory = \org\allbinary\business\user\role\BasicUserRoleFactory::getInstance_0();
        $this->INSTALLER = (new \org\allbinary\business\user\role\UserRoleB())->jinit_UserRoleB_2($this->basicUserRoleFactory->INSTALLER, null);
        $this->ADMINISTRATOR = (new \org\allbinary\business\user\role\UserRoleB())->jinit_UserRoleB_2($this->basicUserRoleFactory->ADMINISTRATOR, (new \org\allbinary\business\user\modules\admin\AdminUserFactory())->jinit_AdminUserFactory_0());
        $this->CUSTOMER = (new \org\allbinary\business\user\role\UserRoleB())->jinit_UserRoleB_2($this->basicUserRoleFactory->CUSTOMER, (new \org\allbinary\business\user\modules\UserFactory())->jinit_UserFactory_0());
        $this->SUBSCRIBERCUSTOMER = (new \org\allbinary\business\user\role\UserRoleB())->jinit_UserRoleB_2($this->basicUserRoleFactory->SUBSCRIBERCUSTOMER, (new \org\allbinary\business\user\modules\customer\subscriber\SubscriberUserFactory())->jinit_SubscriberUserFactory_0());
        $this->WHOLESALECUSTOMER = (new \org\allbinary\business\user\role\UserRoleB())->jinit_UserRoleB_2($this->basicUserRoleFactory->WHOLESALECUSTOMER, (new \org\allbinary\business\user\modules\customer\wholesale\WholesaleUserFactory())->jinit_WholesaleUserFactory_0());
        $this->STOREMANAGER = (new \org\allbinary\business\user\role\UserRoleB())->jinit_UserRoleB_2($this->basicUserRoleFactory->STOREMANAGER, (new \org\allbinary\business\user\modules\admin\store\StoreAdminUserFactory())->jinit_StoreAdminUserFactory_0());
        $this->PRODUCTMANAGER = (new \org\allbinary\business\user\role\UserRoleB())->jinit_UserRoleB_2($this->basicUserRoleFactory->PRODUCTMANAGER, (new \org\allbinary\business\user\modules\admin\store\product\ProductStoreAdminUserFactory())->jinit_ProductStoreAdminUserFactory_0());
        $this->CUSTOMERMANAGER = (new \org\allbinary\business\user\role\UserRoleB())->jinit_UserRoleB_2($this->basicUserRoleFactory->CUSTOMERMANAGER, (new \org\allbinary\business\user\modules\admin\store\customer\CustomerStoreAdminUserFactory())->jinit_CustomerStoreAdminUserFactory_0());
        $this->PAYMENTMANAGER = (new \org\allbinary\business\user\role\UserRoleB())->jinit_UserRoleB_2($this->basicUserRoleFactory->PAYMENTMANAGER, (new \org\allbinary\business\user\modules\admin\store\payment\PaymentStoreAdminUserFactory())->jinit_PaymentStoreAdminUserFactory_0());
        $this->ORDERMANAGER = (new \org\allbinary\business\user\role\UserRoleB())->jinit_UserRoleB_2($this->basicUserRoleFactory->ORDERMANAGER, (new \org\allbinary\business\user\modules\admin\store\order\OrderStoreAdminUserFactory())->jinit_OrderStoreAdminUserFactory_0());
        $this->WEBMANAGER = (new \org\allbinary\business\user\role\UserRoleB())->jinit_UserRoleB_2($this->basicUserRoleFactory->WEBMANAGER, (new \org\allbinary\business\user\modules\admin\store\web\WebStoreAdminUserFactory())->jinit_WebStoreAdminUserFactory_0());
        $this->REVIEWER = (new \org\allbinary\business\user\role\UserRoleB())->jinit_UserRoleB_2($this->basicUserRoleFactory->REVIEWER, (new \org\allbinary\business\user\modules\admin\store\order\review\ReviewOrderStoreAdminUserFactory())->jinit_ReviewOrderStoreAdminUserFactory_0());
        $this->SHIPPING = (new \org\allbinary\business\user\role\UserRoleB())->jinit_UserRoleB_2($this->basicUserRoleFactory->SHIPPING, (new \org\allbinary\business\user\modules\admin\store\order\ship\ShipOrderStoreAdminUserFactory())->jinit_ShipOrderStoreAdminUserFactory_0());
        $this->ADJUSTER = (new \org\allbinary\business\user\role\UserRoleB())->jinit_UserRoleB_2($this->basicUserRoleFactory->ADJUSTER, (new \org\allbinary\business\user\modules\admin\store\order\adjust\AdjustOrderStoreAdminUserFactory())->jinit_AdjustOrderStoreAdminUserFactory_0());
        $this->WORKFLOWEDITOR = (new \org\allbinary\business\user\role\UserRoleB())->jinit_UserRoleB_2($this->basicUserRoleFactory->WORKFLOWEDITOR, (new \org\allbinary\business\user\modules\admin\store\web\workflow\editor\WorkflowEditorWebStoreAdminUserFactory())->jinit_WorkflowEditorWebStoreAdminUserFactory_0());
        $this->WIZARD = (new \org\allbinary\business\user\role\UserRoleB())->jinit_UserRoleB_2($this->basicUserRoleFactory->WIZARD, (new \org\allbinary\business\user\modules\admin\store\web\wizard\WizardWebStoreAdminUserFactory())->jinit_WizardWebStoreAdminUserFactory_0());
        $this->VIEWEDITOR = (new \org\allbinary\business\user\role\UserRoleB())->jinit_UserRoleB_2($this->basicUserRoleFactory->VIEWEDITOR, (new \org\allbinary\business\user\modules\admin\store\web\view\editor\ViewEditorWebStoreAdminUserFactory())->jinit_ViewEditorWebStoreAdminUserFactory_0());
        return $this;
    }

    public function jinit_UserRoleFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UserRoleFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_UserRoleFactory(): void {
    \org\allbinary\business\user\role\UserRoleFactory::jclinit();
}

