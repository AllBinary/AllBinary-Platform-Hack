// Generated Code Do Not Modify
namespace views\generic\address\shipping;

class AddTaxValidationView extends \views\generic\address\shipping\ShippingAddressView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_AddTaxValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_AddTaxValidationView) {
            return;
        }
        self::$jci_AddTaxValidationView = true;
    }

    public function initFields_AddTaxValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_AddTaxValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_ShippingAddressView_1($transformInfoInterface);
        $this->initFields_AddTaxValidationView();
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            $this->streetAddress = (new \org\allbinary\business\user\address\StreetAddress())->jinit_StreetAddress_1($this->getRequest_0());
            $storeFrontInterface = \org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($this->getTransformInfoInterface_0()->getStoreName_0());
            $taxInterface = \org\allbinary\business\user\commerce\money\tax\TaxFactory::getInstance_0()->getInstance_2($this->abeClientInformation, $storeFrontInterface);
            if (($taxInterface === null)) {
                return false;
            }
            if ((\JR::same($taxInterface->isValid_2($this->streetAddress, $storeFrontInterface), false))) {
                return false;
            }
            $billingAddressesEntity = (new \org\allbinary\data\tables\user\address\shipping\ShippingAddressesEntity())->jinit_ShippingAddressesEntity_1($this->getWeblisketSession_0()->getUserName_0());
            $streetAddressList = $billingAddressesEntity->get_0();
            if (($streetAddressList === null)) {
                return false;
            }
            $size = $streetAddressList->size_0();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $aStreetAddress = $streetAddressList->get_1($index);
                if ((\JS::compareTo_1($aStreetAddress->getName_0(), \org\allbinary\business\user\address\ShippingAddressData::$TAX) == 0)) {
                    return false;
                }
            }
            return true;
        } catch (\Throwable $jxN75155) {
            $jcN75155 = \JR::caught($jxN75155);
            if (($jcN75155 is \java\lang\Exception)) {
                $e = $jcN75155;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN75155;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $storeFrontInterface = \org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($this->getTransformInfoInterface_0()->getStoreName_0());
            $taxInterface = \org\allbinary\business\user\commerce\money\tax\TaxFactory::getInstance_0()->getInstance_2($this->abeClientInformation, $storeFrontInterface);
            if (($taxInterface === null)) {
                $stringBuffer->append_1('Unable to Load Tax Component<br/>');
            } else {
                if ((\JR::same($taxInterface->isValid_2($this->streetAddress, $storeFrontInterface), false))) {
                    $stringBuffer->append_1('Unable to validate address with Tax Component<br/>');
                }
            }
            $billingAddressesEntity = (new \org\allbinary\data\tables\user\address\shipping\ShippingAddressesEntity())->jinit_ShippingAddressesEntity_1($this->getWeblisketSession_0()->getUserName_0());
            $streetAddressList = $billingAddressesEntity->get_0();
            $size = $streetAddressList->size_0();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $aStreetAddress = $streetAddressList->get_1($index);
                if ((\JS::compareTo_1($aStreetAddress->getName_0(), \org\allbinary\business\user\address\ShippingAddressData::$TAX) == 0)) {
                    $stringBuffer->append_1('Not a valid tax location<br/>');
                }
            }
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN76146) {
            $jcN76146 = \JR::caught($jxN76146);
            if (($jcN76146 is \java\lang\Exception)) {
                $e = $jcN76146;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to create validateInfo', $this, 'validationInfo()', $e);
            }
            return 'Error Creating ValidationInfo';
            } else {
                throw $jxN76146;
            }
        }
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
function jclinit_AddTaxValidationView(): void {
    \views\generic\address\shipping\AddTaxValidationView::jclinit();
}

