// Generated Code Do Not Modify
namespace org\allbinary\graphics\paint;

class StatePaintableFactory extends \java\lang\Object_ {
    public static bool $jci_StatePaintableFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_StatePaintableFactory) {
            return;
        }
        self::$jci_StatePaintableFactory = true;
        self::$instance = (new \org\allbinary\graphics\paint\StatePaintable())->jinit_StatePaintable_0();
    }

    public function initFields_StatePaintableFactory(): this {
        return $this;
    }

    public function jinit_StatePaintableFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StatePaintableFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_StatePaintableFactory(): void {
    \org\allbinary\graphics\paint\StatePaintableFactory::jclinit();
}

