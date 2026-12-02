// Generated Code Do Not Modify
namespace org\allbinary\canvas;

class GameGlobalsFactory extends \java\lang\Object_ {
    public bool $newCanvas = false;
    public int $newDisplaybleTime = 0;
    public dynamic $point = null;
    public static bool $jci_GameGlobalsFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameGlobalsFactory) {
            return;
        }
        self::$jci_GameGlobalsFactory = true;
        self::$instance = (new \org\allbinary\canvas\GameGlobalsFactory())->jinit_GameGlobalsFactory_0();
    }

    public function initFields_GameGlobalsFactory(): this {
        $this->newCanvas = true;
        $this->newDisplaybleTime = \java\lang\Integer::$MIN_VALUE;
        $this->point = \org\allbinary\graphics\PointFactory::getInstance_0()->ZERO_ZERO;
        return $this;
    }

    public function jinit_GameGlobalsFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameGlobalsFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameGlobalsFactory(): void {
    \org\allbinary\canvas\GameGlobalsFactory::jclinit();
}

