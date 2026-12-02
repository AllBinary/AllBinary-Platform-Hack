// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\template\customizer\includes\meta;

class MetaValidation extends \org\allbinary\logic\control\validate\Validation implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $label = null;
    public dynamic $name = null;
    public dynamic $httpEquiv = null;
    public dynamic $content = null;
    public static bool $jci_MetaValidation = false;

    public static function jclinit(): void {
        if (self::$jci_MetaValidation) {
            return;
        }
        self::$jci_MetaValidation = true;
    }

    public function initFields_MetaValidation(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_MetaValidation_4(dynamic $htmlMetaAttributeData, dynamic $label, dynamic $attributeValue, dynamic $contentValue): this {
        $this->jinit_Validation_0();
        $this->initFields_MetaValidation();
        $this->label = $label;
        if ($htmlMetaAttributeData->equals_1(\org\allbinary\logic\visual\dhtml\html\head\meta\HtmlMetaAttributeDataFactory::getInstance_0()->HTTP_EQUIV)) {
            $this->httpEquiv = $attributeValue;
        } else if ($htmlMetaAttributeData->equals_1(\org\allbinary\logic\visual\dhtml\html\head\meta\HtmlMetaAttributeDataFactory::getInstance_0()->NAME)) {
            $this->name = $attributeValue;
        }
        $this->content = $contentValue;
        return $this;
    }
    public function jinit_MetaValidation_1(dynamic $document): this {
        $this->jinit_Validation_0();
        $this->initFields_MetaValidation();
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(\org\allbinary\string\CommonStrings::getInstance_0()->NOT_IMPLEMENTED));
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            $valid = true;
            return $valid;
        } catch (\Throwable $jxN70897) {
            $jcN70897 = \JR::caught($jxN70897);
            if (($jcN70897 is \java\lang\Exception)) {
                $e = $jcN70897;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4('Failed to validate form', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN70897;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN71175) {
            $jcN71175 = \JR::caught($jxN71175);
            if (($jcN71175 is \java\lang\Exception)) {
                $e = $jcN71175;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
            } else {
                throw $jxN71175;
            }
        }
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $htmlMetaAttributeDataFactory = \org\allbinary\logic\visual\dhtml\html\head\meta\HtmlMetaAttributeDataFactory::getInstance_0();
        $hashMap->put_2(\JS::toString_0(\org\allbinary\logic\visual\dhtml\html\head\meta\HtmlMetaData::getInstance_0()->LABEL), $this->label);
        $hashMap->put_2(\JV::toString_0($htmlMetaAttributeDataFactory->NAME), $this->name);
        $hashMap->put_2(\JV::toString_0($htmlMetaAttributeDataFactory->HTTP_EQUIV), $this->httpEquiv);
        $hashMap->put_2(\JV::toString_0($htmlMetaAttributeDataFactory->CONTENT), $this->content);
        return $hashMap;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $node = \org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \JV::toString_0(\org\allbinary\logic\visual\dhtml\html\head\meta\HtmlMetaData::getInstance_0()->NAME), $this->toHashMap_0());
        return $node;
    }
}

<<__DynamicallyCallable>>
function jclinit_MetaValidation(): void {
    \org\allbinary\logic\visual\transform\template\customizer\includes\meta\MetaValidation::jclinit();
}

