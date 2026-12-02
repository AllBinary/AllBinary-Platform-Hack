// Generated Code Do Not Modify
namespace org\allbinary\game;

class BasicGameInfoFactory extends \java\lang\Object_ {
    public int $currentReleaseIndex = 0;
    public int $currentDestroyIndex = 0;
    public int $total = 0;
    public static bool $jci_BasicGameInfoFactory = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_BasicGameInfoFactory) {
            return;
        }
        self::$jci_BasicGameInfoFactory = true;
        self::$SINGLETON = (new \org\allbinary\game\BasicGameInfoFactory())->jinit_BasicGameInfoFactory_0();
    }

    public function initFields_BasicGameInfoFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_BasicGameInfoFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicGameInfoFactory();
        return $this;
    }
    public function init_1(int $total): void {
        $this->currentReleaseIndex = 0;
        $this->currentDestroyIndex = 0;
        $this->total = $total;
    }
    public function isPeaked_0(): bool {
        if (($this->currentDestroyIndex >= $this->total)) {
            return true;
        } else {
            return false;
        }
    }
    public function howManyLeft_0(): int {
        return \JR::i32($this->total - $this->currentDestroyIndex);
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicGameInfoFactory(): void {
    \org\allbinary\game\BasicGameInfoFactory::jclinit();
}

