// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class GraphicsStrings extends \java\lang\Object_ {
    public dynamic $ANIMATION = null;
    public dynamic $ANGLE = null;
    public dynamic $MOVEMENT_ANGLE = null;
    public dynamic $ROTATION = null;
    public dynamic $OPACITY = null;
    public dynamic $HTML = null;
    public dynamic $WIDTH = null;
    public dynamic $HEIGHT = null;
    public static bool $jci_GraphicsStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GraphicsStrings) {
            return;
        }
        self::$jci_GraphicsStrings = true;
        self::$instance = (new \org\allbinary\graphics\GraphicsStrings())->jinit_GraphicsStrings_0();
    }

    public function initFields_GraphicsStrings(): this {
        $this->ANIMATION = 'animation';
        $this->ANGLE = 'angle';
        $this->MOVEMENT_ANGLE = 'movement_angle';
        $this->ROTATION = 'rotation';
        $this->OPACITY = 'opacity';
        $this->HTML = 'HTML';
        $this->WIDTH = 'width';
        $this->HEIGHT = 'height';
        return $this;
    }

    public function jinit_GraphicsStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GraphicsStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_GraphicsStrings(): void {
    \org\allbinary\graphics\GraphicsStrings::jclinit();
}

