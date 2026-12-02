// Generated Code Do Not Modify
namespace org\allbinary\game\configuration;

class GameConfigurationGauge extends \javax\microedition\lcdui\Gauge {
    public static bool $jci_GameConfigurationGauge = false;

    public static function jclinit(): void {
        if (self::$jci_GameConfigurationGauge) {
            return;
        }
        self::$jci_GameConfigurationGauge = true;
    }

    public function initFields_GameConfigurationGauge(): this {
        return $this;
    }
    public function jinit_GameConfigurationGauge_1(dynamic $gameConfiguration): this {
        $this->jinit_Gauge_4($gameConfiguration->getName_0(), \JV::booleanValue_0($gameConfiguration->isModifiable_0()), \JR::i32(\JV::intValue_0($gameConfiguration->getMaxValue_0()) - \JV::intValue_0($gameConfiguration->getMinValue_0())), \JR::i32(\JV::intValue_0($gameConfiguration->getValue_0()) - \JV::intValue_0($gameConfiguration->getMinValue_0())));
        $this->initFields_GameConfigurationGauge();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameConfigurationGauge(): void {
    \org\allbinary\game\configuration\GameConfigurationGauge::jclinit();
}

