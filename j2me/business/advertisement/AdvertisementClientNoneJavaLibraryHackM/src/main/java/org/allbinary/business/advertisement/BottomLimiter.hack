// Generated Code Do Not Modify
namespace org\allbinary\business\advertisement;

class BottomLimiter extends \java\lang\Object_ {
    public int $bottom = 0;
    public int $deltaY = 0;
    public int $lower = 0;
    public int $higher = 0;
    public static bool $jci_BottomLimiter = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BottomLimiter) {
            return;
        }
        self::$jci_BottomLimiter = true;
        self::$instance = (new \org\allbinary\business\advertisement\BottomLimiter())->jinit_BottomLimiter_0();
    }

    public function initFields_BottomLimiter(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_BottomLimiter_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BottomLimiter();
        return $this;
    }
    public function init_2(int $lower, int $higher): void {
        $this->lower = $lower;
        $this->higher = $higher;
    }
    public function update_0(): void {
        $displayInfo = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $gameAdState = \org\allbinary\business\advertisement\GameAdStateFactory::getInstance_0()->getCurrentInstance_0();
        if ($gameAdState->isShowingAt_0()) {
            $this->deltaY = $this->higher;
        } else {
            $this->deltaY = $this->lower;
        }
        $this->bottom = \JR::i32($displayInfo->getLastHeight_0() - $this->deltaY);
    }
    public function getDeltaY_0(): int {
        return $this->deltaY;
    }
    public function getBottom_0(): int {
        return $this->bottom;
    }
}

<<__DynamicallyCallable>>
function jclinit_BottomLimiter(): void {
    \org\allbinary\business\advertisement\BottomLimiter::jclinit();
}

