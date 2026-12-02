// Generated Code Do Not Modify
namespace org\allbinary\game\paint;

class BasicGameDemoPaintable extends \org\allbinary\graphics\paint\StatePaintable {
    public dynamic $mainDemoStatePaintable = null;
    public dynamic $ownershipPaintable = null;
    public dynamic $helpPaintableInterface = null;
    public dynamic $currentStatePaintable = null;
    public static bool $jci_BasicGameDemoPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_BasicGameDemoPaintable) {
            return;
        }
        self::$jci_BasicGameDemoPaintable = true;
    }

    public function initFields_BasicGameDemoPaintable(): this {
        $this->currentStatePaintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        return $this;
    }
    public function jinit_BasicGameDemoPaintable_3(dynamic $mainDemoStatePaintable, dynamic $ownershipPaintable, dynamic $helpPaintableInterface): this {
        $this->jinit_StatePaintable_0();
        $this->initFields_BasicGameDemoPaintable();
        $this->mainDemoStatePaintable = $mainDemoStatePaintable;
        $this->setCurrentStatePaintable_1(\org\allbinary\graphics\paint\NullPaintable::getInstance_0());
        $this->ownershipPaintable = $ownershipPaintable;
        $this->helpPaintableInterface = $helpPaintableInterface;
        return $this;
    }
    public function setState_1(int $state): void {
        if (($state == 0)) {
            $this->setCurrentStatePaintable_1($this->getMainDemoStatePaintable_0());
        } else if (($state == 1)) {
            $this->setCurrentStatePaintable_1($this->helpPaintableInterface);
        } else {
            $this->setCurrentStatePaintable_1($this->ownershipPaintable);
        }
    }
    public function paint_1(dynamic $graphics): void {
        $this->getCurrentStatePaintable_0()->paint_1($graphics);
    }
    public function getHelpPaintableInterface_0(): dynamic {
        return $this->helpPaintableInterface;
    }
    public function setCurrentStatePaintable_1(dynamic $currentStatePaintable): void {
        $this->currentStatePaintable = $currentStatePaintable;
    }
    public function getCurrentStatePaintable_0(): dynamic {
        return $this->currentStatePaintable;
    }
    public function getMainDemoStatePaintable_0(): dynamic {
        return $this->mainDemoStatePaintable;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicGameDemoPaintable(): void {
    \org\allbinary\game\paint\BasicGameDemoPaintable::jclinit();
}

