// Generated Code Do Not Modify
namespace org\allbinary\graphics\color;

class BasicColorUtilFactory extends \java\lang\Object_ {
    public static bool $jci_BasicColorUtilFactory = false;

    public static function jclinit(): void {
        if (self::$jci_BasicColorUtilFactory) {
            return;
        }
        self::$jci_BasicColorUtilFactory = true;
    }

    public function initFields_BasicColorUtilFactory(): this {
        return $this;
    }

    public function jinit_BasicColorUtilFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicColorUtilFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return \org\allbinary\graphics\color\BasicColorUtil::getInstance_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicColorUtilFactory(): void {
    \org\allbinary\graphics\color\BasicColorUtilFactory::jclinit();
}

