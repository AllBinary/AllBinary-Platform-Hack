// Generated Code Do Not Modify
namespace org\allbinary\canvas;

class ProfilingRefreshHelper extends \org\allbinary\canvas\AndroidGameStatistics {
    public bool $firstTime = false;
    public int $bestFrameProcessingTime = 0;
    public int $worstFrameProcessingTime = 0;
    public int $frameProcessingTimeElapsed = 0;
    public static bool $jci_ProfilingRefreshHelper = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ProfilingRefreshHelper) {
            return;
        }
        self::$jci_ProfilingRefreshHelper = true;
        self::$instance = (new \org\allbinary\canvas\ProfilingRefreshHelper())->jinit_ProfilingRefreshHelper_0();
    }

    public function initFields_ProfilingRefreshHelper(): this {
        $this->firstTime = true;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ProfilingRefreshHelper_0(): this {
        $this->jinit_AndroidGameStatistics_0();
        $this->initFields_ProfilingRefreshHelper();
        return $this;
    }
    public function initView_1(dynamic $view): void {
        parent::initView_1($view);
        $this->frameProcessingTimeElapsed = $this->getTimeDelayHelper_0()->getStartTime_0();
        $this->bestFrameProcessingTime = \java\lang\Integer::$MAX_VALUE;
        $this->worstFrameProcessingTime = 0;
    }
    public function nextFrame_0(): void {
        $this->frameProcessingTimeElapsed = \JR::lsub(\java\lang\System::currentTimeMillis_0(), $this->frameProcessingTimeElapsed);
        if (($this->firstTime != true)) {
            if (($this->frameProcessingTimeElapsed > $this->worstFrameProcessingTime)) {
                $this->worstFrameProcessingTime = \JR::i32($this->frameProcessingTimeElapsed);
            }
            if (($this->frameProcessingTimeElapsed < $this->bestFrameProcessingTime)) {
                $this->bestFrameProcessingTime = \JR::i32($this->frameProcessingTimeElapsed);
            }
        } else {
            $this->firstTime = false;
        }
        parent::nextFrame_0();
    }
    public function toString_0(): dynamic {
        return (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(parent::toString_0())->append_1(' Worst: ')->appendint_1($this->worstFrameProcessingTime)->append_1(' Best: ')->appendint_1($this->bestFrameProcessingTime)->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ProfilingRefreshHelper(): void {
    \org\allbinary\canvas\ProfilingRefreshHelper::jclinit();
}

