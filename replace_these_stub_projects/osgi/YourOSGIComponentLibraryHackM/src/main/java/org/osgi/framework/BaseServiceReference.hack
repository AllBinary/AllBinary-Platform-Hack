// Generated Code Do Not Modify
namespace org\osgi\framework;

class BaseServiceReference extends \java\lang\Object_ implements \org\osgi\framework\ServiceReference {
    public static bool $jci_BaseServiceReference = false;

    public static function jclinit(): void {
        if (self::$jci_BaseServiceReference) {
            return;
        }
        self::$jci_BaseServiceReference = true;
    }

    public function initFields_BaseServiceReference(): this {
        return $this;
    }

    public function jinit_BaseServiceReference_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BaseServiceReference();
        return $this;
    }
    public function getProperty_1(dynamic $key): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getPropertyKeys_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function compareTo_1(dynamic $o): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_BaseServiceReference(): void {
    \org\osgi\framework\BaseServiceReference::jclinit();
}

