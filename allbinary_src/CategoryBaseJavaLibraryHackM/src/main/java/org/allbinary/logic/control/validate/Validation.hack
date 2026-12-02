// Generated Code Do Not Modify
namespace org\allbinary\logic\control\validate;

class Validation extends \java\lang\Object_ implements \org\allbinary\logic\control\validate\ValidationInterface {
    public dynamic $commonStrings = null;
    public static bool $jci_Validation = false;

    public static function jclinit(): void {
        if (self::$jci_Validation) {
            return;
        }
        self::$jci_Validation = true;
    }

    public function initFields_Validation(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }

    public function jinit_Validation_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Validation();
        return $this;
    }
    public function isValid_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function toValidationInfoDoc_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function validationInfo_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_Validation(): void {
    \org\allbinary\logic\control\validate\Validation::jclinit();
}

