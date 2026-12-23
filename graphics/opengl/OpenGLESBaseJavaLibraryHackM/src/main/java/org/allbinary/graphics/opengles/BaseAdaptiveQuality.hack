// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class BaseAdaptiveQuality extends \java\lang\Object_ {
    public dynamic $QUALITY = null;
    public dynamic $CACHED = null;
    public dynamic $START_METHOD = null;
    public dynamic $MEASURED = null;
    public dynamic $SCENE = null;
    public dynamic $DEMO = null;
    public dynamic $AVERAGE_MS = null;
    public dynamic $TARGET_MS = null;
    public dynamic $LATE_PERCENT = null;
    public dynamic $STABLE = null;
    public dynamic $NEXT_LAUNCH = null;
    public dynamic $MEASURE_METHOD = null;
    public dynamic $sampler = null;
    public dynamic $source = null;
    public dynamic $tag = null;
    public int $saved = 0;
    public int $qualityLevel = 0;
    public bool $reportedStable = false;
    public int $lastScene = 0;
    public bool $pendingLegacy = false;
    public static bool $jci_BaseAdaptiveQuality = false;

    public static function jclinit(): void {
        if (self::$jci_BaseAdaptiveQuality) {
            return;
        }
        self::$jci_BaseAdaptiveQuality = true;
    }

    public function initFields_BaseAdaptiveQuality(): this {
        $this->QUALITY = ' quality=';
        $this->CACHED = ' cached=';
        $this->START_METHOD = 'start';
        $this->MEASURED = ' measured=';
        $this->SCENE = ' scene=';
        $this->DEMO = 'demo';
        $this->AVERAGE_MS = ' averageMs=';
        $this->TARGET_MS = ' targetMs=';
        $this->LATE_PERCENT = ' latePercent=';
        $this->STABLE = ' stable=';
        $this->NEXT_LAUNCH = ' nextLaunch=';
        $this->MEASURE_METHOD = 'measure';
        $this->sampler = (new \org\allbinary\graphics\opengles\FrameQuality())->jinit_FrameQuality_0();
        return $this;
    }
    public function jinit_BaseAdaptiveQuality_2(dynamic $source, dynamic $tag): this {
        $this->jinit_Object_0();
        $this->initFields_BaseAdaptiveQuality();
        $this->source = $source;
        $this->tag = $tag;
        return $this;
    }
    public function restore_1(int $saved): void {
        $this->saved = $saved;
        $this->qualityLevel = ((($saved >= \org\allbinary\graphics\opengles\FrameQuality::$LEGACY) && ($saved <= \org\allbinary\graphics\opengles\FrameQuality::$ULTRA)) ? $saved : \org\allbinary\graphics\opengles\FrameQuality::$ULTRA);
    }
    public function save_1(int $level): void {
    }
    public function qualityLevel_0(): int {
        return $this->qualityLevel;
    }
    public function legacy_0(): bool {
        return ($this->qualityLevel == \org\allbinary\graphics\opengles\FrameQuality::$LEGACY);
    }
    public function start_1(int $maximum): void {
        $this->qualityLevel = \java\lang\Math::min_2($maximum, $this->qualityLevel);
        $this->sampler->reset_0();
        $this->lastScene = \org\allbinary\graphics\opengles\FrameQuality::$NONE;
        $this->reportedStable = false;
        \org\allbinary\logic\communication\log\LogUtil::getInstance_0()->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->tag)->append_1($this->QUALITY)->append_1(\org\allbinary\graphics\opengles\FrameQuality::name_1($this->qualityLevel))->append_1($this->CACHED)->appendboolean_1(($this->saved == $this->qualityLevel))->toString_0(), $this, $this->START_METHOD);
    }
    public function samplingDemo_0(): bool {
        if (($this->source->scene_0() == \org\allbinary\graphics\opengles\FrameQuality::$DEMO)) {
            return true;
        }
        if (($this->lastScene != \org\allbinary\graphics\opengles\FrameQuality::$NONE)) {
            $this->lastScene = \org\allbinary\graphics\opengles\FrameQuality::$NONE;
            $this->sampler->reset_0();
            $this->reportedStable = false;
        }
        return false;
    }
    public function measure_3(int $now, bool $drewScene, bool $canRestartDemo): bool {
        if (($this->legacy_0() || $this->pendingLegacy)) {
            return false;
        }
        $scene = ($drewScene ? $this->source->scene_0() : \org\allbinary\graphics\opengles\FrameQuality::$NONE);
        if (($scene != $this->lastScene)) {
            $this->lastScene = $scene;
            $this->reportedStable = false;
            $this->sampler->reset_0();
        }
        if (($scene != \org\allbinary\graphics\opengles\FrameQuality::$DEMO)) {
            return false;
        }
        $target = $this->source->targetMs_0();
        $result = $this->sampler->sample_4($now, $scene, $target, $this->qualityLevel);
        if (($result < 0)) {
            return false;
        }
        $stable = ($result == $this->qualityLevel);
        if (($stable && $this->reportedStable)) {
            return false;
        }
        $this->reportedStable = $stable;
        $this->pendingLegacy = (($result == \org\allbinary\graphics\opengles\FrameQuality::$LEGACY) && (!$canRestartDemo));
        \org\allbinary\logic\communication\log\LogUtil::getInstance_0()->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->tag)->append_1($this->MEASURED)->append_1(\org\allbinary\graphics\opengles\FrameQuality::name_1($this->qualityLevel))->append_1($this->SCENE)->append_1($this->DEMO)->append_1($this->AVERAGE_MS)->appendint_1($this->sampler->averageMs_0())->append_1($this->TARGET_MS)->appendint_1($target)->append_1($this->LATE_PERCENT)->appendint_1($this->sampler->latePercent_0())->append_1($this->QUALITY)->append_1(\org\allbinary\graphics\opengles\FrameQuality::name_1($result))->append_1($this->STABLE)->appendboolean_1($stable)->append_1($this->NEXT_LAUNCH)->appendboolean_1($this->pendingLegacy)->toString_0(), $this, $this->MEASURE_METHOD);
        if (($result != $this->saved)) {
            $this->save_1($result);
            $this->saved = $result;
        }
        if (($stable || $this->pendingLegacy)) {
            return false;
        }
        $this->qualityLevel = $result;
        return true;
    }
    public static function scaledSize_2(int $size, int $level): int {
        if ((($level == \org\allbinary\graphics\opengles\FrameQuality::$LOW) || ($level == \org\allbinary\graphics\opengles\FrameQuality::$MEDIUM))) {
            return \java\lang\Math::max_2(1, \JR::idiv(\JR::i32($size * ((($level == \org\allbinary\graphics\opengles\FrameQuality::$MEDIUM) ? 3 : 2))), 4));
        }
        return $size;
    }
}

<<__DynamicallyCallable>>
function jclinit_BaseAdaptiveQuality(): void {
    \org\allbinary\graphics\opengles\BaseAdaptiveQuality::jclinit();
}

