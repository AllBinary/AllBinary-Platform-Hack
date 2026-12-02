// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\shipping\modules;

class BasicWeightShippingModuleView extends \org\allbinary\business\user\commerce\shipping\modules\BasicWeightShippingModule implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public static bool $jci_BasicWeightShippingModuleView = false;

    public static function jclinit(): void {
        if (self::$jci_BasicWeightShippingModuleView) {
            return;
        }
        self::$jci_BasicWeightShippingModuleView = true;
    }

    public function initFields_BasicWeightShippingModuleView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_BasicWeightShippingModuleView_0(): this {
        $this->jinit_BasicWeightShippingModule_0();
        $this->initFields_BasicWeightShippingModuleView();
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
    public function validationInfo_0(): dynamic {
        return null;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        try {
            $shippingMethodNode = $document->createElement_1(\org\allbinary\business\user\commerce\shipping\ShippingMethodData::$NAME);
            $shippingMethodNode->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\business\user\commerce\shipping\ShippingMethodData::$NAME, $this->getName_0()));
            $shippingMethodNode->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\business\user\commerce\shipping\ShippingMethodData::$DESCRIPTION, $this->getDescription_0()));
            return $shippingMethodNode;
        } catch (\Throwable $jxN69601) {
            $jcN69601 = \JR::caught($jxN69601);
            if (($jcN69601 is \java\lang\Exception)) {
                $e = $jcN69601;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'toXmlNode', $e);
            }
            return null;
            } else {
                throw $jxN69601;
            }
        }
    }
    public function toXmlDoc_0(): dynamic {
        try {
            $document = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_0();
            return $document;
        } catch (\Throwable $jxN70055) {
            $jcN70055 = \JR::caught($jxN70055);
            if (($jcN70055 is \java\lang\Exception)) {
                $e = $jcN70055;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'toXmlDoc', $e);
            }
            return null;
            } else {
                throw $jxN70055;
            }
        }
    }
    public function view_0(): dynamic {
        try {
            return $this->commonStrings->NOT_IMPLEMENTED;
        } catch (\Throwable $jxN70320) {
            $jcN70320 = \JR::caught($jxN70320);
            if (($jcN70320 is \java\lang\Exception)) {
                $e = $jcN70320;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view', $e);
            }
            return null;
            } else {
                throw $jxN70320;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicWeightShippingModuleView(): void {
    \org\allbinary\business\user\commerce\shipping\modules\BasicWeightShippingModuleView::jclinit();
}

