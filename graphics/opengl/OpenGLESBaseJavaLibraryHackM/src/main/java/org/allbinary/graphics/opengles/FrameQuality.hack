// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class FrameQuality extends \java\lang\Object_ {
    public int $scene = 0;
    public int $previous = 0;
    public int $readyAt = 0;
    public int $elapsed = 0;
    public int $count = 0;
    public int $late = 0;
    public int $slowWindows = 0;
    public int $averageMs = 0;
    public int $latePercent = 0;
    public static bool $jci_FrameQuality = false;
    public static int $LEGACY = 0;
    public static int $LOW = 1;
    public static int $MEDIUM = 2;
    public static int $HIGH = 3;
    public static int $ULTRA = 4;
    public static int $NONE = 0;
    public static int $DEMO = 1;
    public static int $GAME_START = 2;
    public static dynamic $NAMES = null;
    public static int $WINDOW_MS = 3000;
    public static int $CLOCK_TOLERANCE_MS = 1;
    public static int $LATE_LIMIT_PERCENT = 20;

    public static function jclinit(): void {
        if (self::$jci_FrameQuality) {
            return;
        }
        self::$jci_FrameQuality = true;
        self::$NAMES = \JR::arr(vec['Legacy', 'Low', 'Medium', 'High', 'Ultra']);
    }

    public function initFields_FrameQuality(): this {
        return $this;
    }

    public function jinit_FrameQuality_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FrameQuality();
        return $this;
    }
    public function averageMs_0(): int {
        return $this->averageMs;
    }
    public function latePercent_0(): int {
        return $this->latePercent;
    }
    public static function name_1(int $level): dynamic {
        return self::$NAMES->a[$level];
    }
    public function reset_0(): void {
        $this->scene = self::$NONE;
        $this->slowWindows = 0;
    }
    public function sample_4(int $now, int $currentScene, int $targetMs, int $level): int {
        $delta = \JR::lsub($now, $this->previous);
        $this->previous = $now;
        if ((((($currentScene != self::$DEMO) || ($currentScene != $this->scene)) || ($delta <= 0)) || ($delta > 500))) {
            $this->scene = $currentScene;
            $this->readyAt = \JR::ladd($now, self::$WINDOW_MS);
            $this->elapsed = 0;
            $this->count = 0;
            $this->late = 0;
            $this->slowWindows = 0;
            return -1;
        }
        if (($now < $this->readyAt)) {
            return -1;
        }
        $this->elapsed = \JR::ladd($this->elapsed, $delta);
        $this->count = \JR::i32($this->count + 1);
        if (($delta > \JR::i32($targetMs + self::$CLOCK_TOLERANCE_MS))) {
            $this->late = \JR::i32($this->late + 1);
        }
        if (($this->elapsed < self::$WINDOW_MS)) {
            return -1;
        }
        $this->averageMs = \JR::i32((\JR::ldiv((\JR::ladd($this->elapsed, \JR::idiv($this->count, 2))), $this->count)));
        $this->latePercent = \JR::idiv(\JR::i32($this->late * 100), $this->count);
        $slow = (($this->latePercent >= self::$LATE_LIMIT_PERCENT) || ((($this->latePercent >= 10) && ($this->averageMs > \JR::i32($targetMs + self::$CLOCK_TOLERANCE_MS)))));
        $this->elapsed = 0;
        $this->count = 0;
        $this->late = 0;
        if ((!$slow)) {
            $this->slowWindows = 0;
            return $level;
        }
        $this->slowWindows = \JR::i32($this->slowWindows + 1);
        if ((($this->slowWindows < 2) && ($this->averageMs < \JR::idiv(\JR::i32($targetMs * 3), 2)))) {
            return -1;
        }
        $this->slowWindows = 0;
        $this->readyAt = \JR::ladd($now, 750);
        return \java\lang\Math::max_2(self::$LEGACY, \JR::i32($level - 1));
    }
}

<<__DynamicallyCallable>>
function jclinit_FrameQuality(): void {
    \org\allbinary\graphics\opengles\FrameQuality::jclinit();
}

