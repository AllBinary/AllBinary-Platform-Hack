// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\pickup\health;

class HealLayer extends \org\allbinary\layer\AllBinaryLayer implements \org\allbinary\game\health\HealthVisitorInterface {
    public static bool $jci_HealLayer = false;

    public static function jclinit(): void {
        if (self::$jci_HealLayer) {
            return;
        }
        self::$jci_HealLayer = true;
    }

    public function initFields_HealLayer(): this {
        return $this;
    }
    public function jinit_HealLayer_0(): this {
        $this->jinit_AllBinaryLayer_3(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, (new \org\allbinary\graphics\Rectangle())->jinit_Rectangle_3(\org\allbinary\graphics\PointFactory::getInstance_0()->ZERO_ZERO, 0, 0), \org\allbinary\view\ViewPosition::getInstanceD_0());
        $this->initFields_HealLayer();
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
    }
    public function visit_1(dynamic $healthInterface): void {
        if ($healthInterface->isAlive_0()) {
            $healthInterface->healMax_0();
        } else {
            $this->logUtil->putF_3('Heal attempt on dead: Does not currently occur', $this, 'visit');
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_HealLayer(): void {
    \org\allbinary\game\ag\layer\pickup\health\HealLayer::jclinit();
}

