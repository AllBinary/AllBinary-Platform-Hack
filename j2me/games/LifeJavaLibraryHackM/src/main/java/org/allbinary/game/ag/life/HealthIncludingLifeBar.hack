// Generated Code Do Not Modify
namespace org\allbinary\game\ag\life;

class HealthIncludingLifeBar extends \org\allbinary\graphics\paint\Paintable implements \org\allbinary\game\health\HealthListenerInterface {
    public dynamic $animationInterface = null;
    public dynamic $life = null;
    public dynamic $healthInterface = null;
    public dynamic $allbinaryLayer = null;
    public static bool $jci_HealthIncludingLifeBar = false;

    public static function jclinit(): void {
        if (self::$jci_HealthIncludingLifeBar) {
            return;
        }
        self::$jci_HealthIncludingLifeBar = true;
    }

    public function initFields_HealthIncludingLifeBar(): this {
        return $this;
    }
    public static function createHealthIncludingLifeBar_5(dynamic $layerInterface, dynamic $life, dynamic $healthInterface, int $location, int $direction): dynamic {
        return (new \org\allbinary\game\ag\life\HealthIncludingLifeBar())->jinit_HealthIncludingLifeBar_5($layerInterface, $life, $healthInterface, (new \org\allbinary\game\health\HealthBarTwodAnimation())->jinit_HealthBarTwodAnimation_2($layerInterface, $location), $direction);
    }
    public function jinit_HealthIncludingLifeBar_5(dynamic $layerInterface, dynamic $life, dynamic $healthInterface, dynamic $animationInterface, int $direction): this {
        $this->jinit_Paintable_0();
        $this->initFields_HealthIncludingLifeBar();
        $this->allbinaryLayer = $layerInterface;
        $this->animationInterface = $animationInterface;
        $this->life = $life;
        $this->healthInterface = $healthInterface;
        $this->healthInterface->addListener_1($this);
        $this->onHealthChange_0();
        return $this;
    }
    public function onHealthChange_0(): void {
        $this->animationInterface->onHealthChange_1(\JR::idiv((\JR::i32((\JR::i32($this->healthInterface->getHealth_0() + (\JR::i32($this->healthInterface->getMaxHealth_0() * $this->life->get_0())))) * $this->allbinaryLayer->getWidth_0())), (\JR::i32($this->healthInterface->getMaxHealth_0() + (\JR::i32($this->healthInterface->getMaxHealth_0() * $this->life->getStartLives_0()))))));
    }
    public function paint_1(dynamic $graphics): void {
        $this->animationInterface->paintXY_3($graphics, 0, 0);
    }
    public function paintThreed_1(dynamic $graphics): void {
        $this->animationInterface->paintThreedXYZ_4($graphics, 0, 0, 0);
    }
}

<<__DynamicallyCallable>>
function jclinit_HealthIncludingLifeBar(): void {
    \org\allbinary\game\ag\life\HealthIncludingLifeBar::jclinit();
}

