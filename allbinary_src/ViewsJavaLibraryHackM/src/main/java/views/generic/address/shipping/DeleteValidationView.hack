// Generated Code Do Not Modify
namespace views\generic\address\shipping;

class DeleteValidationView extends \views\generic\address\shipping\ShippingAddressView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $value = null;
    public static bool $jci_DeleteValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_DeleteValidationView) {
            return;
        }
        self::$jci_DeleteValidationView = true;
    }

    public function initFields_DeleteValidationView(): this {
        return $this;
    }
    public function jinit_DeleteValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_ShippingAddressView_1($transformInfoInterface);
        $this->initFields_DeleteValidationView();
        $httpTransformInfoInterface = $this->getTransformInfoInterface_0();
        $this->value = $httpTransformInfoInterface->getPageContext_0()->getRequest_0()->getParameter_1(\org\allbinary\business\user\address\StreetAddressData::$ID);
        return $this;
    }
    public function isValid_0(): dynamic {
        if (($this->getWeblisketSession_0()->getUserName_0() !== null)) {
            return false;
        }
        $billingAddressesEntity = (new \org\allbinary\data\tables\user\address\shipping\ShippingAddressesEntity())->jinit_ShippingAddressesEntity_1($this->getWeblisketSession_0()->getUserName_0());
        $this->streetAddress = $billingAddressesEntity->get_1(\JR::box('Integer', $this->value));
        if (($this->streetAddress === null)) {
            return false;
        }
        return $this->streetAddress->isValid_0();
    }
    public function validationInfo_0(): dynamic {
        return $this->streetAddress->validationInfo_0();
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function getTransformInfoInterface_0(): dynamic {
        return parent::getTransformInfoInterface_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_DeleteValidationView(): void {
    \views\generic\address\shipping\DeleteValidationView::jclinit();
}

