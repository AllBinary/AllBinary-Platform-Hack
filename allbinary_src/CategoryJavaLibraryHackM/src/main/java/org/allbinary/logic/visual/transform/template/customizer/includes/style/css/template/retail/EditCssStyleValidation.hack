// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\template\customizer\includes\style\css\template\retail;

class EditCssStyleValidation extends \org\allbinary\logic\visual\transform\template\customizer\includes\style\css\template\retail\CssStyleValidation implements \org\allbinary\logic\control\validate\ValidationInterface, \org\allbinary\data\tree\dom\DomNodeInterface {
    public static bool $jci_EditCssStyleValidation = false;

    public static function jclinit(): void {
        if (self::$jci_EditCssStyleValidation) {
            return;
        }
        self::$jci_EditCssStyleValidation = true;
    }

    public function initFields_EditCssStyleValidation(): this {
        return $this;
    }
    public function jinit_EditCssStyleValidation_0(): this {
        $this->jinit_CssStyleValidation_0();
        $this->initFields_EditCssStyleValidation();
        return $this;
    }
    public function jinit_EditCssStyleValidation_1_Document(dynamic $document): this {
        $this->jinit_CssStyleValidation_1($document);
        $this->initFields_EditCssStyleValidation();
        return $this;
    }
    public function jinit_EditCssStyleValidation_1_HashMap(dynamic $hashMap): this {
        $this->jinit_CssStyleValidation_1($hashMap);
        $this->initFields_EditCssStyleValidation();
        return $this;
    }
    public function isValid_0(): dynamic {
        return parent::isValid_0();
    }
    public function validationInfo_0(): dynamic {
        return parent::validationInfo_0();
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $node = $document->createElement_1(\org\allbinary\logic\visual\dhtml\style\StylesData::getInstance_0()->NAME);
        $styleNode = $document->createElement_1(\org\allbinary\logic\visual\dhtml\style\StyleData::getInstance_0()->NAME);
        $node->appendChild_1($styleNode);
        $styleNode->appendChild_1((new \org\allbinary\logic\visual\dhtml\style\color\ColorsView())->jinit_ColorsView_0()->toXmlNode_1($document));
        $size = $this->cssStyleElementVector->size_0();
        $i = 0;
        for (; ($i < $size); $i = \JR::i32($i + 1)) {
            $styleDomNodeInterface = $this->cssStyleElementVector->get_1($i);
            $styleNode->appendChild_1($styleDomNodeInterface->toXmlNode_1($document));
        }
        return $node;
    }
    public function jinit_EditCssStyleValidation_1(dynamic $a1): this {
        if ((\JR::isA($a1, 'Document') || $a1 === null)) {
            return $this->jinit_EditCssStyleValidation_1_Document($a1);
        }
        if ((\JR::isA($a1, 'HashMap') || $a1 === null)) {
            return $this->jinit_EditCssStyleValidation_1_HashMap($a1);
        }
        return $this->jinit_EditCssStyleValidation_1_Document($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_EditCssStyleValidation(): void {
    \org\allbinary\logic\visual\transform\template\customizer\includes\style\css\template\retail\EditCssStyleValidation::jclinit();
}

