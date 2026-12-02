// Generated Code Do Not Modify
namespace org\allbinary\game\configuration;

class GameSpeed extends \java\lang\Object_ {
    public static bool $jci_GameSpeed = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameSpeed) {
            return;
        }
        self::$jci_GameSpeed = true;
        self::$instance = (new \org\allbinary\game\configuration\GameSpeed())->jinit_GameSpeed_0();
    }

    public function initFields_GameSpeed(): this {
        return $this;
    }

    public function jinit_GameSpeed_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameSpeed();
        return $this;
    }
    public function getSpeed_0(): int {
        $speedGameConfiguration = \org\allbinary\game\configuration\GameConfigurationCentral::getInstance_0()->SPEED;
        return (\JR::i32(\JR::i32(\JV::intValue_0($speedGameConfiguration->getMaxValue_0()) - \JV::intValue_0($speedGameConfiguration->getValue_0())) + 1));
    }
    public function getDelay_0(): int {
        $speedGameConfiguration = \org\allbinary\game\configuration\GameConfigurationCentral::getInstance_0()->SPEED;
        return \JR::i32(19 * (\JR::i32(\JV::intValue_0($speedGameConfiguration->getMaxValue_0()) - \JV::intValue_0($speedGameConfiguration->getValue_0()))));
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameSpeed(): void {
    \org\allbinary\game\configuration\GameSpeed::jclinit();
}

