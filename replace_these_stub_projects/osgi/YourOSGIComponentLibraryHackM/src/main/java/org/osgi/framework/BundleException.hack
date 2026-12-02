// Generated Code Do Not Modify
namespace org\osgi\framework;

class BundleException extends \java\lang\Exception {
    public static bool $jci_BundleException = false;

    public static function jclinit(): void {
        if (self::$jci_BundleException) {
            return;
        }
        self::$jci_BundleException = true;
    }

    public function initFields_BundleException(): this {
        return $this;
    }

    public function jinit_BundleException_0(): this {
        $this->jinit_Exception_0();
        $this->initFields_BundleException();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_BundleException(): void {
    \org\osgi\framework\BundleException::jclinit();
}

