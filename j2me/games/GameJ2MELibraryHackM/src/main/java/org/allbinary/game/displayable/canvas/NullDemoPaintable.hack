// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class NullDemoPaintable extends \java\lang\Object_ implements \org\allbinary\game\displayable\canvas\DemoPaintableInterface {
    public static bool $jci_NullDemoPaintable = false;
    public static dynamic $NULL_DEMO_PAINTABLE = null;

    public static function jclinit(): void {
        if (self::$jci_NullDemoPaintable) {
            return;
        }
        self::$jci_NullDemoPaintable = true;
        self::$NULL_DEMO_PAINTABLE = (new \org\allbinary\game\displayable\canvas\NullDemoPaintable())->jinit_NullDemoPaintable_0();
    }

    public function initFields_NullDemoPaintable(): this {
        return $this;
    }

    public function jinit_NullDemoPaintable_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullDemoPaintable();
        return $this;
    }
    public function showGamePaintable_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullDemoPaintable(): void {
    \org\allbinary\game\displayable\canvas\NullDemoPaintable::jclinit();
}

