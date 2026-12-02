// Generated Code Do Not Modify
namespace org\allbinary\game\graphics\hud;

class BasicHudFactory extends \java\lang\Object_ {
    public dynamic $DIRECTION_EXCEPTION = null;
    public int $VERTICAL = 0;
    public int $HORIZONTAL = 0;
    public int $BOTTOMLEFT = 0;
    public int $BOTTOMRIGHT = 0;
    public int $TOPLEFT = 0;
    public int $TOPRIGHT = 0;
    public int $BOTTOMCENTER = 0;
    public int $TOPCENTER = 0;
    public int $ABSOLUTE = 0;
    public static bool $jci_BasicHudFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BasicHudFactory) {
            return;
        }
        self::$jci_BasicHudFactory = true;
        self::$instance = (new \org\allbinary\game\graphics\hud\BasicHudFactory())->jinit_BasicHudFactory_0();
    }

    public function initFields_BasicHudFactory(): this {
        $this->DIRECTION_EXCEPTION = 'Only Horizontal Direction is Allowed Currently';
        $this->VERTICAL = 0;
        $this->HORIZONTAL = 1;
        $this->BOTTOMLEFT = 0;
        $this->BOTTOMRIGHT = 1;
        $this->TOPLEFT = 2;
        $this->TOPRIGHT = 3;
        $this->BOTTOMCENTER = 4;
        $this->TOPCENTER = 5;
        $this->ABSOLUTE = 6;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_BasicHudFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicHudFactory();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicHudFactory(): void {
    \org\allbinary\game\graphics\hud\BasicHudFactory::jclinit();
}

