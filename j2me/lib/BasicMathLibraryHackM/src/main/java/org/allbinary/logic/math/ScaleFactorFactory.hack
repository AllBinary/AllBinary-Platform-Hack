// Generated Code Do Not Modify
namespace org\allbinary\logic\math;

class ScaleFactorFactory extends \java\lang\Object_ {
    public int $DEFAULT_SCALE_FACTOR = 0;
    public int $DEFAULT_SCALE_VALUE = 0;
    public static bool $jci_ScaleFactorFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ScaleFactorFactory) {
            return;
        }
        self::$jci_ScaleFactorFactory = true;
        self::$instance = (new \org\allbinary\logic\math\ScaleFactorFactory())->jinit_ScaleFactorFactory_0();
    }

    public function initFields_ScaleFactorFactory(): this {
        $this->DEFAULT_SCALE_FACTOR = 10;
        $this->DEFAULT_SCALE_VALUE = 1024;
        return $this;
    }

    public function jinit_ScaleFactorFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ScaleFactorFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_ScaleFactorFactory(): void {
    \org\allbinary\logic\math\ScaleFactorFactory::jclinit();
}

