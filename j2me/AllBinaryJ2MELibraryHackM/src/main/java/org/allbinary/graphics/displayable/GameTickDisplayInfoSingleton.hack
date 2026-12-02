// Generated Code Do Not Modify
namespace org\allbinary\graphics\displayable;

class GameTickDisplayInfoSingleton extends \java\lang\Object_ {
    public dynamic $displayInfoSingleton = null;
    public int $lastWidth = 0;
    public int $lastHeight = 0;
    public int $lastHalfWidth = 0;
    public int $lastHalfHeight = 0;
    public static bool $jci_GameTickDisplayInfoSingleton = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameTickDisplayInfoSingleton) {
            return;
        }
        self::$jci_GameTickDisplayInfoSingleton = true;
        self::$instance = (new \org\allbinary\graphics\displayable\GameTickDisplayInfoSingleton())->jinit_GameTickDisplayInfoSingleton_0();
    }

    public function initFields_GameTickDisplayInfoSingleton(): this {
        $this->displayInfoSingleton = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $this->lastWidth = $this->displayInfoSingleton->getLastWidth_0();
        $this->lastHeight = $this->displayInfoSingleton->getLastHeight_0();
        $this->lastHalfWidth = $this->displayInfoSingleton->getLastHalfWidth_0();
        $this->lastHalfHeight = $this->displayInfoSingleton->getLastHalfHeight_0();
        return $this;
    }

    public function jinit_GameTickDisplayInfoSingleton_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameTickDisplayInfoSingleton();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function update_0(): void {
        $this->lastWidth = $this->displayInfoSingleton->getLastWidth_0();
        $this->lastHeight = $this->displayInfoSingleton->getLastHeight_0();
        $this->lastHalfWidth = $this->displayInfoSingleton->getLastHalfWidth_0();
        $this->lastHalfHeight = $this->displayInfoSingleton->getLastHalfHeight_0();
    }
    public function getLastWidth_0(): int {
        return $this->lastWidth;
    }
    public function getLastHeight_0(): int {
        return $this->lastHeight;
    }
    public function getLastHalfWidth_0(): int {
        return $this->lastHalfWidth;
    }
    public function getLastHalfHeight_0(): int {
        return $this->lastHalfHeight;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameTickDisplayInfoSingleton(): void {
    \org\allbinary\graphics\displayable\GameTickDisplayInfoSingleton::jclinit();
}

