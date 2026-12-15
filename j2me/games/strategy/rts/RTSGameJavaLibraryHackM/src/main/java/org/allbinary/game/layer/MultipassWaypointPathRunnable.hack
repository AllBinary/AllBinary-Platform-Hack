// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class MultipassWaypointPathRunnable extends \org\allbinary\game\layer\WaypointPathRunnableBase {
    public dynamic $logUtil = null;
    public dynamic $basicArrayListUtil = null;
    public dynamic $multipassState = null;
    public bool $done = false;
    public dynamic $list = null;
    public dynamic $pathFindingInfo = null;
    public dynamic $FIRST_RUNNABLE = null;
    public dynamic $SECOND_RUNNABLE = null;
    public dynamic $END_RUNNABLE = null;
    public dynamic $ALREADY_ENDED_RUNNABLE = null;
    public dynamic $currentPassRunnable = null;
    public static bool $jci_MultipassWaypointPathRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_MultipassWaypointPathRunnable) {
            return;
        }
        self::$jci_MultipassWaypointPathRunnable = true;
    }

    public function initFields_MultipassWaypointPathRunnable(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->basicArrayListUtil = \org\allbinary\util\BasicArrayListUtil::getInstance_0();
        $this->multipassState = (new \org\allbinary\media\graphics\geography\pathfinding\MultipassState())->jinit_MultipassState_0();
        $this->done = false;
        $this->list = $this->basicArrayListUtil->getImmutableInstance_0();
        $this->pathFindingInfo = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
        $this->FIRST_RUNNABLE = (new \org\allbinary\game\layer\MultipassWaypointPathRunnable_FirstRunnable())->jinit_MultipassWaypointPathRunnable_FirstRunnable_1($this, $this);
        $this->SECOND_RUNNABLE = (new \org\allbinary\game\layer\MultipassWaypointPathRunnable_SecondRunnable())->jinit_MultipassWaypointPathRunnable_SecondRunnable_1($this, $this);
        $this->END_RUNNABLE = (new \org\allbinary\game\layer\MultipassWaypointPathRunnable_EndRunnable())->jinit_MultipassWaypointPathRunnable_EndRunnable_1($this, $this);
        $this->ALREADY_ENDED_RUNNABLE = (new \org\allbinary\game\layer\MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1())->jinit_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1_0();
        $this->currentPassRunnable = $this->FIRST_RUNNABLE;
        return $this;
    }
    public function jinit_MultipassWaypointPathRunnable_0(): this {
        $this->jinit_WaypointPathRunnableBase_0();
        $this->initFields_MultipassWaypointPathRunnable();
        return $this;
    }
    public function setRunning_1(bool $isRunning): void {
        $this->runningP = $isRunning;
        if ($this->runningP) {
            $this->reset_0();
            $this->done = false;
        }
    }
    public function run_0(): void {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            $this->currentPassRunnable->run_0();
        } catch (\Throwable $jxN72341) {
            $jcN72341 = \JR::caught($jxN72341);
            if (($jcN72341 is \java\lang\Exception)) {
                $e = $jcN72341;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
            $this->setRunning_1(false);
            } else {
                throw $jxN72341;
            }
        }
    }
    public function reset2_0(): void {
        $this->multipassState->step = 0;
        $this->multipassState->iteration = 0;
        $this->multipassState->iteration2 = 0;
        $this->pathFindingInfo = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }
    public function finish_0(): void {
        $this->reset2_0();
        $this->currentPassRunnable = $this->ALREADY_ENDED_RUNNABLE;
        $this->done = true;
    }
    public function isDone_0(): bool {
        return $this->done;
    }
    public function reset_0(): void {
        $this->reset2_0();
        $this->currentPassRunnable = $this->FIRST_RUNNABLE;
        $this->done = false;
    }
    public function processFirstRunnable_0(): void {
        try {
            $this->pathFindingLayer->getWaypointRunnableLogHelper_0()->start_1($this->pathFindingLayer);
            $this->reset2_0();
            $geographicMapCellPosition = $this->pathFindingLayer->getCurrentGeographicMapCellPosition_0();
            if (($geographicMapCellPosition === null)) {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Should never be running here'));
            }
            $this->pathFindingInfo = $this->targetPathFindingLayer->getWaypointBehavior_0()->getWaypoint_0()->getPathFindingInfo_1($geographicMapCellPosition);
            $localPathFindingInfo = $this->pathFindingInfo;
            $this->list = $this->targetPathFindingLayer->getWaypointBehavior_0()->getWaypoint_0()->getPathsList_3($geographicMapCellPosition, $localPathFindingInfo, $this->multipassState);
            if ((!\JR::same($this->list, $this->basicArrayListUtil->getImmutableInstance_0()))) {
                $this->END_RUNNABLE->run_0();
            } else {
                $this->currentPassRunnable = $this->SECOND_RUNNABLE;
            }
        } catch (\Throwable $jxN73007) {
            $jcN73007 = \JR::caught($jxN73007);
            if (($jcN73007 is \java\lang\Exception)) {
                $e = $jcN73007;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
            $this->setRunning_1(false);
            $this->finish_0();
            } else {
                throw $jxN73007;
            }
        }
    }
    public function processSecondRunnable_0(): void {
        try {
            $geographicMapCellPosition = $this->pathFindingLayer->getCurrentGeographicMapCellPosition_0();
            $localPathFindingInfo = $this->pathFindingInfo;
            $this->list = $this->targetPathFindingLayer->getWaypointBehavior_0()->getWaypoint_0()->getPathsList_3($geographicMapCellPosition, $localPathFindingInfo, $this->multipassState);
            if ((!\JR::same($this->list, $this->basicArrayListUtil->getImmutableInstance_0()))) {
                $this->END_RUNNABLE->run_0();
            }
        } catch (\Throwable $jxN73717) {
            $jcN73717 = \JR::caught($jxN73717);
            if (($jcN73717 is \java\lang\Exception)) {
                $e = $jcN73717;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
            $this->setRunning_1(false);
            $this->finish_0();
            } else {
                throw $jxN73717;
            }
        }
    }
    public function processEndRunnable_0(): void {
        try {
            $waypointBehavior = $this->pathFindingLayer->getWaypointBehavior_0();
            $waypointBehavior->setWaypointPathsList_1($this->list);
            $this->pathFindingLayer->getWaypointRunnableLogHelper_0()->end_1($this->pathFindingLayer);
        } catch (\Throwable $jxN74213) {
            $jcN74213 = \JR::caught($jxN74213);
            if (($jcN74213 is \java\lang\Exception)) {
                $e = $jcN74213;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
            $this->setRunning_1(false);
            } else {
                throw $jxN74213;
            }
        }
        $this->finish_0();
    }
}

class MultipassWaypointPathRunnable_FirstRunnable extends \org\allbinary\thread\ARunnable {
    public dynamic $jouter = null;
    public dynamic $multipassWaypointPathRunnable = null;
    public static bool $jci_MultipassWaypointPathRunnable_FirstRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_MultipassWaypointPathRunnable_FirstRunnable) {
            return;
        }
        self::$jci_MultipassWaypointPathRunnable_FirstRunnable = true;
    }

    public function initFields_MultipassWaypointPathRunnable_FirstRunnable(): this {
        return $this;
    }
        public function jinit_MultipassWaypointPathRunnable_FirstRunnable_1(dynamic $jouter, dynamic $multipassWaypointPathRunnable): this {
            $this->jouter = $jouter;
            $this->jinit_ARunnable_0();
            $this->initFields_MultipassWaypointPathRunnable_FirstRunnable();
            $this->multipassWaypointPathRunnable = $multipassWaypointPathRunnable;
            return $this;
        }
        public function run_0(): void {
            $this->multipassWaypointPathRunnable->processFirstRunnable_0();
        }
}

class MultipassWaypointPathRunnable_SecondRunnable extends \org\allbinary\thread\ARunnable {
    public dynamic $jouter = null;
    public dynamic $multipassWaypointPathRunnable = null;
    public static bool $jci_MultipassWaypointPathRunnable_SecondRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_MultipassWaypointPathRunnable_SecondRunnable) {
            return;
        }
        self::$jci_MultipassWaypointPathRunnable_SecondRunnable = true;
    }

    public function initFields_MultipassWaypointPathRunnable_SecondRunnable(): this {
        return $this;
    }
        public function jinit_MultipassWaypointPathRunnable_SecondRunnable_1(dynamic $jouter, dynamic $multipassWaypointPathRunnable): this {
            $this->jouter = $jouter;
            $this->jinit_ARunnable_0();
            $this->initFields_MultipassWaypointPathRunnable_SecondRunnable();
            $this->multipassWaypointPathRunnable = $multipassWaypointPathRunnable;
            return $this;
        }
        public function run_0(): void {
            $this->multipassWaypointPathRunnable->processSecondRunnable_0();
        }
}

class MultipassWaypointPathRunnable_EndRunnable extends \org\allbinary\thread\ARunnable {
    public dynamic $jouter = null;
    public dynamic $multipassWaypointPathRunnable = null;
    public static bool $jci_MultipassWaypointPathRunnable_EndRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_MultipassWaypointPathRunnable_EndRunnable) {
            return;
        }
        self::$jci_MultipassWaypointPathRunnable_EndRunnable = true;
    }

    public function initFields_MultipassWaypointPathRunnable_EndRunnable(): this {
        return $this;
    }
        public function jinit_MultipassWaypointPathRunnable_EndRunnable_1(dynamic $jouter, dynamic $multipassWaypointPathRunnable): this {
            $this->jouter = $jouter;
            $this->jinit_ARunnable_0();
            $this->initFields_MultipassWaypointPathRunnable_EndRunnable();
            $this->multipassWaypointPathRunnable = $multipassWaypointPathRunnable;
            return $this;
        }
        public function run_0(): void {
            $this->multipassWaypointPathRunnable->processEndRunnable_0();
        }
}

class MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1 extends \org\allbinary\thread\ARunnable {
    public static bool $jci_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1 = false;

    public static function jclinit(): void {
        if (self::$jci_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1) {
            return;
        }
        self::$jci_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1 = true;
    }

    public function initFields_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1(): this {
        return $this;
    }
        public function jinit_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1_0(): this {
            $this->jinit_ARunnable_0();
            $this->initFields_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1();
            return $this;
        }
        public function run_0(): void {
            throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
        }
}

<<__DynamicallyCallable>>
function jclinit_MultipassWaypointPathRunnable(): void {
    \org\allbinary\game\layer\MultipassWaypointPathRunnable::jclinit();
    \org\allbinary\game\layer\MultipassWaypointPathRunnable_FirstRunnable::jclinit();
    \org\allbinary\game\layer\MultipassWaypointPathRunnable_SecondRunnable::jclinit();
    \org\allbinary\game\layer\MultipassWaypointPathRunnable_EndRunnable::jclinit();
    \org\allbinary\game\layer\MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1::jclinit();
}

