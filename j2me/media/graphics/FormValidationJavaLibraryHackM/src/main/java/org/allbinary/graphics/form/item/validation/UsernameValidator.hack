// Generated Code Do Not Modify
namespace org\allbinary\graphics\form\item\validation;

class UsernameValidator extends \org\allbinary\graphics\form\item\validation\TextFieldItemValidator {
    public static bool $jci_UsernameValidator = false;

    public static function jclinit(): void {
        if (self::$jci_UsernameValidator) {
            return;
        }
        self::$jci_UsernameValidator = true;
    }

    public function initFields_UsernameValidator(): this {
        return $this;
    }
    public function jinit_UsernameValidator_4(dynamic $textFieldItem, int $min, int $max, bool $allowOnEmpty): this {
        $this->jinit_TextFieldItemValidator_4($textFieldItem, $min, $max, $allowOnEmpty);
        $this->initFields_UsernameValidator();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_UsernameValidator(): void {
    \org\allbinary\graphics\form\item\validation\UsernameValidator::jclinit();
}

