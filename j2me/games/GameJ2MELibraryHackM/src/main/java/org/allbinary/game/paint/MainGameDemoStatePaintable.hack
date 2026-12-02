// Generated Code Do Not Modify
namespace org\allbinary\game\paint;

class MainGameDemoStatePaintable extends \org\allbinary\graphics\paint\Paintable {
    public dynamic $ownershipPaintableInterface = null;
    public dynamic $menuPaintableInterface = null;
    public static bool $jci_MainGameDemoStatePaintable = false;

    public static function jclinit(): void {
        if (self::$jci_MainGameDemoStatePaintable) {
            return;
        }
        self::$jci_MainGameDemoStatePaintable = true;
    }

    public function initFields_MainGameDemoStatePaintable(): this {
        return $this;
    }
    public function jinit_MainGameDemoStatePaintable_2(dynamic $ownershipPaintableInterface, dynamic $menuPaintableInterface): this {
        $this->jinit_Paintable_0();
        $this->initFields_MainGameDemoStatePaintable();
        $this->ownershipPaintableInterface = $ownershipPaintableInterface;
        $this->menuPaintableInterface = $menuPaintableInterface;
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
        $this->menuPaintableInterface->paint_1($graphics);
        $this->ownershipPaintableInterface->paint_1($graphics);
    }
    public function getOwnershipPaintableInterface_0(): dynamic {
        return $this->ownershipPaintableInterface;
    }
    public function getMenuPaintableInterface_0(): dynamic {
        return $this->menuPaintableInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_MainGameDemoStatePaintable(): void {
    \org\allbinary\game\paint\MainGameDemoStatePaintable::jclinit();
}

