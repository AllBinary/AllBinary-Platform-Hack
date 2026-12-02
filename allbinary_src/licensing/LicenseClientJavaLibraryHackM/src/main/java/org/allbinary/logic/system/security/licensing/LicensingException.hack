// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class LicensingException extends \java\lang\Exception {
    public static bool $jci_LicensingException = false;
    public static int $serialVersionUID = 1;

    public static function jclinit(): void {
        if (self::$jci_LicensingException) {
            return;
        }
        self::$jci_LicensingException = true;
    }

    public function initFields_LicensingException(): this {
        return $this;
    }
    public function jinit_LicensingException_0(): this {
        $this->jinit_Exception_0();
        $this->initFields_LicensingException();
        return $this;
    }
    public function jinit_LicensingException_1(dynamic $msg): this {
        $this->jinit_Exception_1($msg);
        $this->initFields_LicensingException();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_LicensingException(): void {
    \org\allbinary\logic\system\security\licensing\LicensingException::jclinit();
}

