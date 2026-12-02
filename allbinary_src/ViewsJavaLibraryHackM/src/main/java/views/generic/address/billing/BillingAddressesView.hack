// Generated Code Do Not Modify
namespace views\generic\address\billing;

class BillingAddressesView extends \views\business\context\modules\storefront\HttpStoreComponentView implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $request = null;
    public dynamic $streetAddresses = null;
    public static bool $jci_BillingAddressesView = false;

    public static function jclinit(): void {
        if (self::$jci_BillingAddressesView) {
            return;
        }
        self::$jci_BillingAddressesView = true;
    }

    public function initFields_BillingAddressesView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_BillingAddressesView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_BillingAddressesView();
        $httpTransformInfoInterface = $this->getTransformInfoInterface_0();
        $this->request = $httpTransformInfoInterface->getPageContext_0()->getRequest_0();
        return $this;
    }
    public function getRequest_0(): dynamic {
        return $this->request;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        try {
            $billingAddressesNode = $document->createElement_1(\org\allbinary\business\user\address\BillingAddressData::$MULTIPLE);
            $size = $this->streetAddresses->size_0();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $streetAddress = $this->streetAddresses->get_1($index);
                $billingAddressesNode->appendChild_1($streetAddress->toXmlNode_1($document));
            }
            $billingAddressesNode->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\business\user\address\StreetAddressData::$NUMBEROFADDRESSES, \JN::toString_0(\JR::box('Integer', $this->streetAddresses->size_0()))));
            return $billingAddressesNode;
        } catch (\Throwable $jxN71265) {
            $jcN71265 = \JR::caught($jxN71265);
            if (($jcN71265 is \java\lang\Exception)) {
                $e = $jcN71265;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->XSLLOGGINGERROR)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'toXmlNode', $e);
            }
            return null;
            } else {
                throw $jxN71265;
            }
        }
    }
    public function addDomNodeInterfaces_0(): void {
        $this->addDomNodeInterface_1($this);
    }
    public function view_0(): dynamic {
        try {
            $this->addDomNodeInterfaces_0();
            return parent::view_0();
        } catch (\Throwable $jxN71964) {
            $jcN71964 = \JR::caught($jxN71964);
            if (($jcN71964 is \java\lang\Exception)) {
                $e = $jcN71964;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN71964;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BillingAddressesView(): void {
    \views\generic\address\billing\BillingAddressesView::jclinit();
}

