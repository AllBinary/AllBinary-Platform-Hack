// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class Scoreable extends \java\lang\Object_ implements \org\allbinary\game\score\ScoreableInterface {
    public int $points = 0;
    public static bool $jci_Scoreable = false;
    public static dynamic $ID = null;

    public static function jclinit(): void {
        if (self::$jci_Scoreable) {
            return;
        }
        self::$jci_Scoreable = true;
        self::$ID = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(3);
    }

    public function initFields_Scoreable(): this {
        return $this;
    }
    public function jinit_Scoreable_1(int $points): this {
        $this->jinit_Object_0();
        $this->initFields_Scoreable();
        $this->points = $points;
        return $this;
    }
    public function addPoints_1(int $points): void {
        $this->points = \JR::i32($this->points + $points);
    }
    public function removePoints_1(int $points): void {
        $this->points = \JR::i32($this->points - $points);
    }
    public function setPoints_1(int $points): void {
        $this->points = $points;
    }
    public function getPoints_0(): int {
        return $this->points;
    }
}

<<__DynamicallyCallable>>
function jclinit_Scoreable(): void {
    \org\allbinary\game\score\Scoreable::jclinit();
}

