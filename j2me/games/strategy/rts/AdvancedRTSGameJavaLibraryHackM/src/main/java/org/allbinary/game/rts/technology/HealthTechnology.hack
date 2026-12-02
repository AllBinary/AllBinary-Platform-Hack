// Generated Code Do Not Modify
namespace org\allbinary\game\rts\technology;

class HealthTechnology extends \java\lang\Object_ implements \org\allbinary\game\layer\RTSInterface {
    public int $level = 0;
    public int $maxLevel = 0;
    public static bool $jci_HealthTechnology = false;

    public static function jclinit(): void {
        if (self::$jci_HealthTechnology) {
            return;
        }
        self::$jci_HealthTechnology = true;
    }

    public function initFields_HealthTechnology(): this {
        return $this;
    }
    public function jinit_HealthTechnology_1(int $maxLevel): this {
        $this->jinit_Object_0();
        $this->initFields_HealthTechnology();
        $this->maxLevel = $maxLevel;
        return $this;
    }
    public function isCompleted_0(): bool {
        return false;
    }
    public function getPercentComplete_0(): int {
        return 0;
    }
    public function getLevel_0(): int {
        return $this->level;
    }
    public function getMaxLevel_0(): int {
        return $this->maxLevel;
    }
    public function getCost_0(): int {
        return 0;
    }
    public function downgrade_0(): void {
    }
    public function getDowngradeCost_0(): int {
        return 0;
    }
    public function isDowngradeable_0(): bool {
        return false;
    }
    public function getUpgradeCost_0(): int {
        return \JR::i32((\JR::i32($this->getLevel_0() * $this->getLevel_0())) * 1000);
    }
    public function isUpgradeable_0(): bool {
        if (($this->getLevel_0() < $this->getMaxLevel_0())) {
            return true;
        } else {
            return false;
        }
    }
    public function upgrade_0(): void {
        $this->level = \JR::i32($this->level + 1);
        $unitTechnologySingletonFactory = \org\allbinary\game\rts\technology\UnitTechnologySingletonFactory::getInstance_0();
        $unitTechnologySingletonFactory->setHealth_1(\JR::i32($unitTechnologySingletonFactory->getHealth_0() + (\JR::i32($this->getLevel_0() * 100))));
    }
    public function isSelfUpgradeable_0(): bool {
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_HealthTechnology(): void {
    \org\allbinary\game\rts\technology\HealthTechnology::jclinit();
}

