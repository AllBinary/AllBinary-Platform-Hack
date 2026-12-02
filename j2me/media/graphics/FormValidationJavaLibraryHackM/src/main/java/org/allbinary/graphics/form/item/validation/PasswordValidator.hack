// Generated Code Do Not Modify
namespace org\allbinary\graphics\form\item\validation;

class PasswordValidator extends \org\allbinary\graphics\form\item\validation\TextFieldItemValidator {
    public static bool $jci_PasswordValidator = false;

    public static function jclinit(): void {
        if (self::$jci_PasswordValidator) {
            return;
        }
        self::$jci_PasswordValidator = true;
    }

    public function initFields_PasswordValidator(): this {
        return $this;
    }
    public function jinit_PasswordValidator_4(dynamic $textFieldItem, int $min, int $max, bool $allowOnEmpty): this {
        $this->jinit_TextFieldItemValidator_4($textFieldItem, $min, $max, $allowOnEmpty);
        $this->initFields_PasswordValidator();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_PasswordValidator(): void {
    \org\allbinary\graphics\form\item\validation\PasswordValidator::jclinit();
}

