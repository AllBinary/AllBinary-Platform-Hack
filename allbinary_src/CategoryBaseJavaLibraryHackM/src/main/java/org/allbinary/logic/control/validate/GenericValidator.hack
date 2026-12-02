// Generated Code Do Not Modify
namespace org\allbinary\logic\control\validate;

class GenericValidator extends \org\allbinary\logic\control\validate\ValidatorBase {
    public static bool $jci_GenericValidator = false;

    public static function jclinit(): void {
        if (self::$jci_GenericValidator) {
            return;
        }
        self::$jci_GenericValidator = true;
    }

    public function initFields_GenericValidator(): this {
        return $this;
    }
    public function jinit_GenericValidator_0(): this {
        $this->jinit_ValidatorBase_0();
        $this->initFields_GenericValidator();
        return $this;
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_GenericValidator(): void {
    \org\allbinary\logic\control\validate\GenericValidator::jclinit();
}

