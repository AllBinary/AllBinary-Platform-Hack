// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\theme;

class ThemesValidation extends \org\allbinary\logic\control\validate\Validation implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $themeVector = null;
    public static bool $jci_ThemesValidation = false;

    public static function jclinit(): void {
        if (self::$jci_ThemesValidation) {
            return;
        }
        self::$jci_ThemesValidation = true;
    }

    public function initFields_ThemesValidation(): this {
        return $this;
    }
    public function jinit_ThemesValidation_0(): this {
        $this->jinit_Validation_0();
        $this->initFields_ThemesValidation();
        $this->themeVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_ThemesValidation_1_Node(dynamic $node): this {
        $this->jinit_Validation_0();
        $this->initFields_ThemesValidation();
        return $this;
    }
    public function jinit_ThemesValidation_1_HashMap(dynamic $hashMap): this {
        $this->jinit_Validation_0();
        $this->initFields_ThemesValidation();
        return $this;
    }
    public function isValid_0(): dynamic {
        return true;
    }
    public function validationInfo_0(): dynamic {
        return null;
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $node = $document->createElement_1(\org\allbinary\logic\visual\theme\ThemesData::getInstance_0()->NAME);
        $size = $this->themeVector->size_0();
        $i = 0;
        for (; ($i < $size); $i = \JR::i32($i + 1)) {
            $themeDomNodeInterface = $this->themeVector->get_1($i);
            $node->appendChild_1($themeDomNodeInterface->toXmlNode_1($document));
        }
        return $node;
    }
    public function jinit_ThemesValidation_1(dynamic $a1): this {
        if ((\JR::isA($a1, 'Node') || $a1 === null)) {
            return $this->jinit_ThemesValidation_1_Node($a1);
        }
        if ((\JR::isA($a1, 'HashMap') || $a1 === null)) {
            return $this->jinit_ThemesValidation_1_HashMap($a1);
        }
        return $this->jinit_ThemesValidation_1_Node($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_ThemesValidation(): void {
    \org\allbinary\logic\visual\theme\ThemesValidation::jclinit();
}

