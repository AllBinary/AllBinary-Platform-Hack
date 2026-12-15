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
        } catch (\Throwable $jxN70763) {
            $jcN70763 = \JR::caught($jxN70763);
            if (($jcN70763 is \java\lang\Exception)) {
                $e = $jcN70763;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'toXmlNode', $e);
            }
            return null;
            } else {
                throw $jxN70763;
            }
        }
    }
    public function toXmlDoc_0(): dynamic {
        try {
            $document = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_0();
            return $document;
        } catch (\Throwable $jxN71217) {
            $jcN71217 = \JR::caught($jxN71217);
            if (($jcN71217 is \java\lang\Exception)) {
                $e = $jcN71217;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'toXmlDoc', $e);
            }
            return null;
            } else {
                throw $jxN71217;
            }
        }
    }
    public function view_0(): dynamic {
        try {
            return $this->commonStrings->NOT_IMPLEMENTED;
        } catch (\Throwable $jxN71482) {
            $jcN71482 = \JR::caught($jxN71482);
            if (($jcN71482 is \java\lang\Exception)) {
                $e = $jcN71482;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view', $e);
            }
            return null;
            } else {
                throw $jxN71482;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicWeightShippingModuleView(): void {
    \org\allbinary\business\user\commerce\shipping\modules\BasicWeightShippingModuleView::jclinit();
}

