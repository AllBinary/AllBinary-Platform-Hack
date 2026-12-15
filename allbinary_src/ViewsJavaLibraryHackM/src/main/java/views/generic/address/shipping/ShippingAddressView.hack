// Generated Code Do Not Modify
namespace views\generic\address\shipping;

class ShippingAddressView extends \views\business\context\modules\storefront\HttpStoreComponentView implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $request = null;
    public dynamic $streetAddress = null;
    public static bool $jci_ShippingAddressView = false;

    public static function jclinit(): void {
        if (self::$jci_ShippingAddressView) {
            return;
        }
        self::$jci_ShippingAddressView = true;
    }

    public function initFields_ShippingAddressView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_ShippingAddressView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_ShippingAddressView();
        $httpTransformInfoInterface = $this->getTransformInfoInterface_0();
        $this->request = $httpTransformInfoInterface->getPageContext_0()->getRequest_0();
        return $this;
    }
    public function getRequest_0(): dynamic {
        return $this->request;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        try {
            $formNode = $document->createElement_1(\org\allbinary\business\user\address\StreetAddressData::$FORM);
            $formNode->appendChild_1($this->streetAddress->toXmlNode_1($document));
            return $formNode;
        } catch (\Throwable $jxN71920) {
            $jcN71920 = \JR::caught($jxN71920);
            if (($jcN71920 is \java\lang\Exception)) {
                $e = $jcN71920;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->XSLLOGGINGERROR)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'toXmlNode', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN71920;
            }
        }
    }
    public function addDomNodeInterfaces_0(): void {
        $this->addDomNodeInterface_1($this);
        $this->addDomNodeInterface_1((new \views\generic\address\StatesView())->jinit_StatesView_0());
    }
    public function view_0(): dynamic {
        try {
            $this->addDomNodeInterfaces_0();
            return parent::view_0();
        } catch (\Throwable $jxN72386) {
            $jcN72386 = \JR::caught($jxN72386);
            if (($jcN72386 is \java\lang\Exception)) {
                $e = $jcN72386;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN72386;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ShippingAddressView(): void {
    \views\generic\address\shipping\ShippingAddressView::jclinit();
}

