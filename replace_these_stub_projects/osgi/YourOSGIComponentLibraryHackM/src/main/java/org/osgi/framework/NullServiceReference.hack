// Generated Code Do Not Modify
namespace org\osgi\framework;

class NullServiceReference extends \java\lang\Object_ {
    public static bool $jci_NullServiceReference = false;

    public static function jclinit(): void {
        if (self::$jci_NullServiceReference) {
            return;
        }
        self::$jci_NullServiceReference = true;
    }

    public function initFields_NullServiceReference(): this {
        return $this;
    }

    public function jinit_NullServiceReference_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullServiceReference();
        return $this;
    }
    public function getProperty_1(dynamic $key): dynamic {
        return \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }
    public function getPropertyKeys_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->getArrayInstance_0();
    }
    public function compareTo_1(dynamic $o): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_NullServiceReference(): void {
    \org\osgi\framework\NullServiceReference::jclinit();
}

