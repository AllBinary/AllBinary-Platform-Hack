// Generated Code Do Not Modify
namespace org\allbinary\debug;

class DebugFactory extends \java\lang\Object_ {
    public static bool $jci_DebugFactory = false;

    public static function jclinit(): void {
        if (self::$jci_DebugFactory) {
            return;
        }
        self::$jci_DebugFactory = true;
    }

    public function initFields_DebugFactory(): this {
        return $this;
    }

    public function jinit_DebugFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DebugFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return \org\allbinary\debug\NoDebug::getInstance_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_DebugFactory(): void {
    \org\allbinary\debug\DebugFactory::jclinit();
}

