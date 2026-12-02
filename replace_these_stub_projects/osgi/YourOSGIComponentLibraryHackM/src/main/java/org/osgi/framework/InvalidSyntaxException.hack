// Generated Code Do Not Modify
namespace org\osgi\framework;

class InvalidSyntaxException extends \java\lang\Exception {
    public static bool $jci_InvalidSyntaxException = false;

    public static function jclinit(): void {
        if (self::$jci_InvalidSyntaxException) {
            return;
        }
        self::$jci_InvalidSyntaxException = true;
    }

    public function initFields_InvalidSyntaxException(): this {
        return $this;
    }

    public function jinit_InvalidSyntaxException_0(): this {
        $this->jinit_Exception_0();
        $this->initFields_InvalidSyntaxException();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_InvalidSyntaxException(): void {
    \org\osgi\framework\InvalidSyntaxException::jclinit();
}

