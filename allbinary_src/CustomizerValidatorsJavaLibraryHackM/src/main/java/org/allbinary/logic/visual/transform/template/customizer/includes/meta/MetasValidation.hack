// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\template\customizer\includes\meta;

class MetasValidation extends \org\allbinary\logic\control\validate\Validation implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $storeFrontInterface = null;
    public dynamic $metaValidationVector = null;
    public static bool $jci_MetasValidation = false;

    public static function jclinit(): void {
        if (self::$jci_MetasValidation) {
            return;
        }
        self::$jci_MetasValidation = true;
    }

    public function initFields_MetasValidation(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_MetasValidation_1_String(dynamic $storeName): this {
        $this->jinit_Validation_0();
        $this->initFields_MetasValidation();
        $this->storeFrontInterface = \org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($storeName);
        $this->metaValidationVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $contentValue = (\JR::s($this->storeFrontInterface->getName_0()) . ' E-Commerce Site');
        $keywordsMetaValidation = (new \org\allbinary\logic\visual\transform\template\customizer\includes\meta\MetaValidation())->jinit_MetaValidation_4(\org\allbinary\logic\visual\dhtml\html\head\meta\HtmlMetaAttributeDataFactory::getInstance_0()->NAME, 'Keywords', \org\allbinary\logic\visual\dhtml\html\head\meta\HtmlMetaAttributeValuesData::getInstance_0()->KEYWORDS, $contentValue);
        $abstractMetaValidation = (new \org\allbinary\logic\visual\transform\template\customizer\includes\meta\MetaValidation())->jinit_MetaValidation_4(\org\allbinary\logic\visual\dhtml\html\head\meta\HtmlMetaAttributeDataFactory::getInstance_0()->NAME, 'Abstract', \org\allbinary\logic\visual\dhtml\html\head\meta\HtmlMetaAttributeValuesData::getInstance_0()->ABSTRACT, $contentValue);
        $descriptionMetaValidation = (new \org\allbinary\logic\visual\transform\template\customizer\includes\meta\MetaValidation())->jinit_MetaValidation_4(\org\allbinary\logic\visual\dhtml\html\head\meta\HtmlMetaAttributeDataFactory::getInstance_0()->NAME, 'Description', \org\allbinary\logic\visual\dhtml\html\head\meta\HtmlMetaAttributeValuesData::getInstance_0()->DESCRIPTION, $contentValue);
        $this->metaValidationVector->add_1($keywordsMetaValidation);
        $this->metaValidationVector->add_1($abstractMetaValidation);
        $this->metaValidationVector->add_1($descriptionMetaValidation);
        return $this;
    }
    public function jinit_MetasValidation_1_Document(dynamic $document): this {
        $this->jinit_Validation_0();
        $this->initFields_MetasValidation();
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(\org\allbinary\string\CommonStrings::getInstance_0()->NOT_IMPLEMENTED));
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            $valid = true;
            return $valid;
        } catch (\Throwable $jxN73803) {
            $jcN73803 = \JR::caught($jxN73803);
            if (($jcN73803 is \java\lang\Exception)) {
                $e = $jcN73803;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4('Failed to validate form', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN73803;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN74081) {
            $jcN74081 = \JR::caught($jxN74081);
            if (($jcN74081 is \java\lang\Exception)) {
                $e = $jcN74081;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
            } else {
                throw $jxN74081;
            }
        }
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $node = $document->createElement_1(\org\allbinary\logic\visual\dhtml\html\head\meta\HtmlMetasData::getInstance_0()->NAME);
        $metaArray = $this->metaValidationVector->toArrayType_1(\JR::newArray($this->metaValidationVector->size_0(), null));
        $size = \JR::alen($metaArray);
        $i = 0;
        for (; ($i < $size); $i = \JR::i32($i + 1)) {
            $metaValidation = $metaArray->a[$i];
            $node->appendChild_1($metaValidation->toXmlNode_1($document));
        }
        return $node;
    }
    public function jinit_MetasValidation_1(dynamic $a1): this {
        if ((\JR::isStr($a1) || $a1 === null)) {
            return $this->jinit_MetasValidation_1_String($a1);
        }
        if ((\JR::isA($a1, 'Document') || $a1 === null)) {
            return $this->jinit_MetasValidation_1_Document($a1);
        }
        return $this->jinit_MetasValidation_1_String($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_MetasValidation(): void {
    \org\allbinary\logic\visual\transform\template\customizer\includes\meta\MetasValidation::jclinit();
}

