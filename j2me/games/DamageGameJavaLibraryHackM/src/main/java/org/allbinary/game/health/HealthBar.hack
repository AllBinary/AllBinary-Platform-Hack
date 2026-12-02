// Generated Code Do Not Modify
namespace org\allbinary\game\health;

class HealthBar extends \org\allbinary\graphics\paint\Paintable implements \org\allbinary\game\health\HealthListenerInterface {
    public dynamic $animationInterface = null;
    public dynamic $healthInterface = null;
    public dynamic $allbinaryLayer = null;
    public static bool $jci_HealthBar = false;

    public static function jclinit(): void {
        if (self::$jci_HealthBar) {
            return;
        }
        self::$jci_HealthBar = true;
    }

    public function initFields_HealthBar(): this {
        return $this;
    }
    public function jinit_HealthBar_4(dynamic $layerInterface, dynamic $healthInterface, dynamic $animationInterface, int $direction): this {
        $this->jinit_Paintable_0();
        $this->initFields_HealthBar();
        $this->allbinaryLayer = $layerInterface;
        $this->animationInterface = $animationInterface;
        $this->healthInterface = $healthInterface;
        $this->healthInterface->addListener_1($this);
        $this->onHealthChange_0();
        return $this;
    }
    public function onHealthChange_0(): void {
        $this->animationInterface->onHealthChange_1(\JR::idiv(\JR::i32($this->healthInterface->getHealth_0() * $this->allbinaryLayer->getWidth_0()), $this->healthInterface->getMaxHealth_0()));
    }
    public function paint_1(dynamic $graphics): void {
        $this->animationInterface->paintXY_3($graphics, 0, 0);
    }
    public function paintThreed_1(dynamic $graphics): void {
        $this->animationInterface->paintThreedXYZ_4($graphics, 0, 0, 0);
    }
}

<<__DynamicallyCallable>>
function jclinit_HealthBar(): void {
    \org\allbinary\game\health\HealthBar::jclinit();
}

