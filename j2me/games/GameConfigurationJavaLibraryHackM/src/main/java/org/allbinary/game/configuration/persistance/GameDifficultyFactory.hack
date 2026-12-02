// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\persistance;

class GameDifficultyFactory extends \java\lang\Object_ {
    public int $level = 0;
    public static bool $jci_GameDifficultyFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameDifficultyFactory) {
            return;
        }
        self::$jci_GameDifficultyFactory = true;
        self::$instance = (new \org\allbinary\game\configuration\persistance\GameDifficultyFactory())->jinit_GameDifficultyFactory_0();
    }

    public function initFields_GameDifficultyFactory(): this {
        $this->level = 0;
        return $this;
    }

    public function jinit_GameDifficultyFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameDifficultyFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function setLevel_1(int $level): void {
        $this->level = $level;
    }
    public function getLevel_0(): int {
        return $this->level;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameDifficultyFactory(): void {
    \org\allbinary\game\configuration\persistance\GameDifficultyFactory::jclinit();
}

