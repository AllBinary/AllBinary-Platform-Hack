// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\shipping\modules;

class PickUpShippingModuleView extends \org\allbinary\business\user\commerce\shipping\modules\PickUpShippingModule implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public static bool $jci_PickUpShippingModuleView = false;

    public static function jclinit(): void {
        if (self::$jci_PickUpShippingModuleView) {
            return;
        }
        self::$jci_PickUpShippingModuleView = true;
    }

    public function initFields_PickUpShippingModuleView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PickUpShippingModuleView_0(): this {
        $this->jinit_PickUpShippingModule_0();
        $this->initFields_PickUpShippingModuleView();
        return $this;
    }
    public function isValid_0(): dynamic {
        return null;
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function toXmlDoc_0(): dynamic {
        return null;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        try {
            $shippingMethodNode = $document->createElement_1(\org\allbinary\business\user\commerce\shipping\ShippingMethodData::$NAME);
            $shippingMethodNode->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\business\user\commerce\shipping\ShippingMethodData::$NAME, $this->getName_0()));
            $shippingMethodNode->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\business\user\commerce\shipping\ShippingMethodData::$DESCRIPTION, $this->getDescription_0()));
            return $shippingMethodNode;
        } catch (\Throwable $jxN69526) {
            $jcN69526 = \JR::caught($jxN69526);
            if (($jcN69526 is \java\lang\Exception)) {
                $e = $jcN69526;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'toXmlNode', $e);
            }
            return null;
            } else {
                throw $jxN69526;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        return null;
    }
    public function view_0(): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_PickUpShippingModuleView(): void {
    \org\allbinary\business\user\commerce\shipping\modules\PickUpShippingModuleView::jclinit();
}

