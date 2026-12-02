// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class NoScoreable extends \org\allbinary\game\score\Scoreable {
    public static bool $jci_NoScoreable = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_NoScoreable) {
            return;
        }
        self::$jci_NoScoreable = true;
        self::$SINGLETON = (new \org\allbinary\game\score\NoScoreable())->jinit_NoScoreable_0();
    }

    public function initFields_NoScoreable(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_NoScoreable_0(): this {
        $this->jinit_Scoreable_1(0);
        $this->initFields_NoScoreable();
        return $this;
    }
    public function addPoints_1(int $points): void {
    }
    public function removePoints_1(int $points): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NoScoreable(): void {
    \org\allbinary\game\score\NoScoreable::jclinit();
}

