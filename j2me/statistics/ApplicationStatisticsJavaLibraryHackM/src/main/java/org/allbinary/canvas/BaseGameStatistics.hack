// Generated Code Do Not Modify
namespace org\allbinary\canvas;

class BaseGameStatistics extends \java\lang\Object_ {
    public dynamic $timeDelayHelper = null;
    public dynamic $updateDelayHelper = null;
    public int $totalRefreshes = 0;
    public int $totalFrames = 0;
    public dynamic $gameTickTimeDelayHelper = null;
    public int $DEFAULT_SCALE_FACTOR = 0;
    public dynamic $NOT = null;
    public dynamic $EMPTY_STRING = null;
    public dynamic $STRING_ARRAY = null;
    public int $SPACE_CHAR = 0;
    public int $PLUS_CHAR = 0;
    public int $X_CHAR = 0;
    public dynamic $CHAR_ARRAY = null;
    public dynamic $primitiveLongSingleton = null;
    public static bool $jci_BaseGameStatistics = false;

    public static function jclinit(): void {
        if (self::$jci_BaseGameStatistics) {
            return;
        }
        self::$jci_BaseGameStatistics = true;
    }

    public function initFields_BaseGameStatistics(): this {
        $this->timeDelayHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(\java\lang\Integer::$MAX_VALUE);
        $this->updateDelayHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(2000);
        $this->gameTickTimeDelayHelper = \org\allbinary\time\GameTickTimeDelayHelperFactory::getInstance_0();
        $this->DEFAULT_SCALE_FACTOR = \org\allbinary\logic\math\ScaleFactorFactory::getInstance_0()->DEFAULT_SCALE_FACTOR;
        $this->NOT = 'Not enough Time to Calculate';
        $this->EMPTY_STRING = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->STRING_ARRAY = \JR::arr(vec[' Total Time: ', $this->EMPTY_STRING, ' Total Frames: ', $this->EMPTY_STRING, ' Frames/10 Sec: ', $this->EMPTY_STRING, ' Total Paints: ', $this->EMPTY_STRING, ' Paints/10 Sec: ', $this->EMPTY_STRING]);
        $this->SPACE_CHAR = 32;
        $this->PLUS_CHAR = 43;
        $this->X_CHAR = 88;
        $this->CHAR_ARRAY = \JR::arr(vec[\JR::arr(vec[70, 114, 97, 109, 101, 115, 47, 49, 48, 32, 83, 101, 99, 58]), \JR::arr(vec[88, 88]), \JR::arr(vec[80, 97, 105, 110, 116, 115, 47, 49, 48, 32, 83, 101, 99, 58]), \JR::arr(vec[88, 88])]);
        $this->primitiveLongSingleton = \org\allbinary\logic\math\PrimitiveLongSingleton::getInstance_0();
        return $this;
    }
    public function jinit_BaseGameStatistics_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BaseGameStatistics();
        return $this;
    }
    public function init_0(): void {
        $this->timeDelayHelper->setStartTimeTNT_0();
        $this->totalRefreshes = 0;
        $this->totalFrames = 0;
    }
    public function add_1(dynamic $string): void {
    }
    public function process_0(): void {
    }
    public function nextFrame_0(): void {
        $this->totalFrames = ($this->totalFrames + 1);
    }
    public function nextRefresh_0(): void {
        $this->totalRefreshes = ($this->totalRefreshes + 1);
    }
    public function getRefreshRate_0(): int {
        $elapsed = $this->timeDelayHelper->getElapsed_1($this->gameTickTimeDelayHelper->startTime);
        if (($elapsed > 1)) {
            $time = \JR::i16((\JR::ldiv($this->totalRefreshes, (\JR::lshr($elapsed, $this->DEFAULT_SCALE_FACTOR)))));
            return $time;
        } else {
            return 0;
        }
    }
    public function getTimeDelayHelper_0(): dynamic {
        return $this->timeDelayHelper;
    }
    public function to2DCharArray_0(): dynamic {
        $totalTime = $this->timeDelayHelper->getElapsed_1($this->gameTickTimeDelayHelper->startTime);
        $totalTime = (\JR::lshr($totalTime, $this->DEFAULT_SCALE_FACTOR));
        if ((($totalTime > 0) && $this->updateDelayHelper->isTime_1($this->gameTickTimeDelayHelper->startTime))) {
            $framesPerSec = \JR::i32((\JR::ldiv($this->totalFrames, $totalTime)));
            if (($framesPerSec < 10)) {
                $this->CHAR_ARRAY->a[1]->a[0] = $this->SPACE_CHAR;
                $this->CHAR_ARRAY->a[1]->a[1] = $this->primitiveLongSingleton->NUMBER_CHAR_ARRAY->a[$framesPerSec];
            } else if (($framesPerSec < 100)) {
                $tens = \JR::idiv($framesPerSec, 10);
                $removeTens = \JR::i32($tens * 10);
                $this->CHAR_ARRAY->a[1]->a[0] = $this->primitiveLongSingleton->NUMBER_CHAR_ARRAY->a[$tens];
                $this->CHAR_ARRAY->a[1]->a[1] = $this->primitiveLongSingleton->NUMBER_CHAR_ARRAY->a[\JR::i32($framesPerSec - $removeTens)];
            } else {
                $this->CHAR_ARRAY->a[1]->a[0] = $this->PLUS_CHAR;
                $this->CHAR_ARRAY->a[1]->a[1] = $this->PLUS_CHAR;
            }
            $refreshesPerSec = \JR::i32((\JR::ldiv($this->totalRefreshes, $totalTime)));
            if (($refreshesPerSec < 10)) {
                $this->CHAR_ARRAY->a[3]->a[0] = $this->X_CHAR;
                $this->CHAR_ARRAY->a[3]->a[1] = $this->primitiveLongSingleton->NUMBER_CHAR_ARRAY->a[$refreshesPerSec];
            } else if (($refreshesPerSec < 100)) {
                $tens = \JR::idiv($refreshesPerSec, 10);
                $removeTens = \JR::i32($tens * 10);
                $this->CHAR_ARRAY->a[3]->a[0] = $this->primitiveLongSingleton->NUMBER_CHAR_ARRAY->a[\JR::idiv($refreshesPerSec, 10)];
                $this->CHAR_ARRAY->a[3]->a[1] = $this->primitiveLongSingleton->NUMBER_CHAR_ARRAY->a[\JR::i32($refreshesPerSec - $removeTens)];
            } else {
                $this->CHAR_ARRAY->a[3]->a[0] = $this->PLUS_CHAR;
                $this->CHAR_ARRAY->a[3]->a[1] = $this->PLUS_CHAR;
            }
        }
        return $this->CHAR_ARRAY;
    }
    public function toStringArray_0(): dynamic {
        $totalTime = $this->timeDelayHelper->getElapsed_1($this->gameTickTimeDelayHelper->startTime);
        $totalTime = (\JR::ldiv($totalTime, 10000));
        if (($totalTime > 0)) {
            $this->STRING_ARRAY->a[1] = \java\lang\Long::toString_1($totalTime);
            $this->STRING_ARRAY->a[3] = \java\lang\Long::toString_1($this->totalFrames);
            $this->STRING_ARRAY->a[5] = \java\lang\Long::toString_1(\JR::ldiv($this->totalFrames, $totalTime));
            $this->STRING_ARRAY->a[7] = \java\lang\Long::toString_1($this->totalRefreshes);
            $this->STRING_ARRAY->a[9] = \java\lang\Long::toString_1(\JR::ldiv($this->totalRefreshes, $totalTime));
        } else {
            $string = $this->EMPTY_STRING;
            $this->STRING_ARRAY->a[1] = $string;
            $this->STRING_ARRAY->a[3] = $string;
            $this->STRING_ARRAY->a[5] = $string;
            $this->STRING_ARRAY->a[7] = $string;
            $this->STRING_ARRAY->a[9] = $string;
        }
        return $this->STRING_ARRAY;
    }
    public function toStringAt_1(int $totalTime): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->STRING_ARRAY->a[0]);
        $stringBuffer->appendlong_1($totalTime);
        $stringBuffer->append_1($this->STRING_ARRAY->a[2]);
        $stringBuffer->appendlong_1($this->totalFrames);
        $stringBuffer->append_1($this->STRING_ARRAY->a[4]);
        $stringBuffer->appendlong_1(\JR::ldiv($this->totalFrames, $totalTime));
        if (($this->totalRefreshes > 0)) {
            $stringBuffer->append_1($this->STRING_ARRAY->a[6]);
            $stringBuffer->appendlong_1($this->totalRefreshes);
            $stringBuffer->append_1($this->STRING_ARRAY->a[8]);
            $stringBuffer->appendlong_1(\JR::ldiv($this->totalRefreshes, $totalTime));
            $stringBuffer->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->NEW_LINE);
        }
        return $stringBuffer->toString_0();
    }
    public function toString_0(): dynamic {
        $totalTime = $this->timeDelayHelper->getElapsed_1($this->gameTickTimeDelayHelper->startTime);
        $totalTime = (\JR::ldiv($totalTime, 1000));
        if (($totalTime > 0)) {
            return $this->toStringAt_1($totalTime);
        } else {
            return $this->NOT;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BaseGameStatistics(): void {
    \org\allbinary\canvas\BaseGameStatistics::jclinit();
}

