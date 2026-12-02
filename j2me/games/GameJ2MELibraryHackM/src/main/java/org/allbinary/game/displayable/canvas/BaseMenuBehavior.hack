// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class BaseMenuBehavior extends \java\lang\Object_ {
    public static bool $jci_BaseMenuBehavior = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BaseMenuBehavior) {
            return;
        }
        self::$jci_BaseMenuBehavior = true;
        self::$instance = (new \org\allbinary\game\displayable\canvas\BaseMenuBehavior())->jinit_BaseMenuBehavior_0();
    }

    public function initFields_BaseMenuBehavior(): this {
        return $this;
    }

    public function jinit_BaseMenuBehavior_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BaseMenuBehavior();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function onDisplayChangeEvent_2(dynamic $allBinaryGameCanvas, dynamic $displayChangeEvent): void {
    }
    public function initSpecialPaint_1(dynamic $allBinaryGameCanvas): void {
        $allBinaryGameCanvas->setNonBotPaintableP_1(\org\allbinary\graphics\paint\NullPaintable::getInstance_0());
    }
    public function initMenu_1(dynamic $allBinaryGameCanvas): void {
    }
    public function updateMenu_1(dynamic $allBinaryGameCanvas): void {
    }
    public function popupMenu_1(dynamic $allBinaryGameCanvas): void {
    }
    public function closeMenu_1(dynamic $allBinaryGameCanvas): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_BaseMenuBehavior(): void {
    \org\allbinary\game\displayable\canvas\BaseMenuBehavior::jclinit();
}

