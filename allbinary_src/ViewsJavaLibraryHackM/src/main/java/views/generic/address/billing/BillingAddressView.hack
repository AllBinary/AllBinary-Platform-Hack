// Generated Code Do Not Modify
namespace views\generic\address\billing;

class BillingAddressView extends \views\business\context\modules\storefront\HttpStoreComponentView implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $request = null;
    public dynamic $streetAddress = null;
    public static bool $jci_BillingAddressView = false;

    public static function jclinit(): void {
        if (self::$jci_BillingAddressView) {
            return;
        }
        self::$jci_BillingAddressView = true;
    }

    public function initFields_BillingAddressView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_BillingAddressView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_BillingAddressView();
        $this->request = $this->getPageContext_0()->getRequest_0();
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
        } catch (\Throwable $jxN70652) {
            $jcN70652 = \JR::caught($jxN70652);
            if (($jcN70652 is \java\lang\Exception)) {
                $e = $jcN70652;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->XSLLOGGINGERROR)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'toXmlNode', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70652;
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
        } catch (\Throwable $jxN71118) {
            $jcN71118 = \JR::caught($jxN71118);
            if (($jcN71118 is \java\lang\Exception)) {
                $e = $jcN71118;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN71118;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BillingAddressView(): void {
    \views\generic\address\billing\BillingAddressView::jclinit();
}

