// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class PlayerComposite extends \java\lang\Object_ implements \javax\microedition\media\Controllable, \javax\microedition\media\Player {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $player = null;
    public dynamic $timeElapsedHelper = null;
    public dynamic $gameTickTimeDelayHelper = null;
    public static bool $jci_PlayerComposite = false;

    public static function jclinit(): void {
        if (self::$jci_PlayerComposite) {
            return;
        }
        self::$jci_PlayerComposite = true;
    }

    public function initFields_PlayerComposite(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->timeElapsedHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(0);
        $this->gameTickTimeDelayHelper = \org\allbinary\time\GameTickTimeDelayHelperFactory::getInstance_0();
        return $this;
    }
    public function jinit_PlayerComposite_2(dynamic $player, int $repeatTime): this {
        $this->jinit_Object_0();
        $this->initFields_PlayerComposite();
        $this->player = $player;
        $this->timeElapsedHelper->delay = $repeatTime;
        return $this;
    }
    public function addPlayerListener_1(dynamic $playerListener): void {
        $this->player->addPlayerListener_1($playerListener);
    }
    public function removePlayerListener_1(dynamic $playerListener): void {
        $this->player->removePlayerListener_1($playerListener);
    }
    public function close_0(): void {
        $this->player->close_0();
    }
    public function deallocate_0(): void {
        $this->player->deallocate_0();
    }
    public function getContentType_0(): dynamic {
        return $this->player->getContentType_0();
    }
    public function getDuration_0(): int {
        return $this->player->getDuration_0();
    }
    public function getMediaTime_0(): int {
        return $this->player->getMediaTime_0();
    }
    public function getTimeBase_0(): dynamic {
        return ($this->player)->getTimeBase_0();
    }
    public function setTimeBase_1(dynamic $timeBase): void {
        ($this->player)->setTimeBase_1($timeBase);
    }
    public function prefetch_0(): void {
        try {
            $this->player->prefetch_0();
        } catch (\Throwable $jxN80625) {
            $jcN80625 = \JR::caught($jxN80625);
            if (($jcN80625 is \java\lang\Exception)) {
                $e = $jcN80625;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'prefetch', $e);
            } else {
                throw $jxN80625;
            }
        }
    }
    public function realize_0(): void {
        try {
            $this->player->realize_0();
        } catch (\Throwable $jxN80776) {
            $jcN80776 = \JR::caught($jxN80776);
            if (($jcN80776 is \java\lang\Exception)) {
                $e = $jcN80776;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'realize', $e);
            } else {
                throw $jxN80776;
            }
        }
    }
    public function getState_0(): int {
        return $this->player->getState_0();
    }
    public function setLoopCount_1(int $count): void {
        $this->player->setLoopCount_1($count);
    }
    public function setMediaTime_1(int $now): int {
        try {
            return $this->player->setMediaTime_1($now);
        } catch (\Throwable $jxN81053) {
            $jcN81053 = \JR::caught($jxN81053);
            if (($jcN81053 is \java\lang\Exception)) {
                $e = $jcN81053;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setMediaTime', $e);
            return -1;
            } else {
                throw $jxN81053;
            }
        }
    }
    public function start_0(): void {
        try {
            if ($this->timeElapsedHelper->isTime_1($this->gameTickTimeDelayHelper->startTime)) {
                $this->player->start_0();
            }
        } catch (\Throwable $jxN81299) {
            $jcN81299 = \JR::caught($jxN81299);
            if (($jcN81299 is \java\lang\Exception)) {
                $e = $jcN81299;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->START_METHOD_NAME, $e);
            } else {
                throw $jxN81299;
            }
        }
    }
    public function stop_0(): void {
        try {
            $this->player->stop_0();
        } catch (\Throwable $jxN81521) {
            $jcN81521 = \JR::caught($jxN81521);
            if (($jcN81521 is \java\lang\Exception)) {
                $e = $jcN81521;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'stop', $e);
            } else {
                throw $jxN81521;
            }
        }
    }
    public function getControl_1(dynamic $controlType): dynamic {
        return $this->player->getControl_1($controlType);
    }
    public function getControls_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function setVolume_2(int $leftVolume, int $rightVolume): void {
        $controllable2 = ($this->player);
        $controllable2->setVolume_2($leftVolume, $rightVolume);
    }
    public function getPlayerP_0(): dynamic {
        return $this->player;
    }
}

<<__DynamicallyCallable>>
function jclinit_PlayerComposite(): void {
    \org\allbinary\media\audio\PlayerComposite::jclinit();
}

