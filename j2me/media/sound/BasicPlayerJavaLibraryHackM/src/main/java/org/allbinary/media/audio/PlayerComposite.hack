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
    public function prefetch_0(): void {
        try {
            $this->player->prefetch_0();
        } catch (\Throwable $jxN80451) {
            $jcN80451 = \JR::caught($jxN80451);
            if (($jcN80451 is \java\lang\Exception)) {
                $e = $jcN80451;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'prefetch', $e);
            } else {
                throw $jxN80451;
            }
        }
    }
    public function realize_0(): void {
        try {
            $this->player->realize_0();
        } catch (\Throwable $jxN80617) {
            $jcN80617 = \JR::caught($jxN80617);
            if (($jcN80617 is \java\lang\Exception)) {
                $e = $jcN80617;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'realize', $e);
            } else {
                throw $jxN80617;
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
        } catch (\Throwable $jxN80927) {
            $jcN80927 = \JR::caught($jxN80927);
            if (($jcN80927 is \java\lang\Exception)) {
                $e = $jcN80927;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setMediaTime', $e);
            return -1;
            } else {
                throw $jxN80927;
            }
        }
    }
    public function start_0(): void {
        try {
            if ($this->timeElapsedHelper->isTime_1($this->gameTickTimeDelayHelper->startTime)) {
                $this->player->start_0();
            }
        } catch (\Throwable $jxN81184) {
            $jcN81184 = \JR::caught($jxN81184);
            if (($jcN81184 is \java\lang\Exception)) {
                $e = $jcN81184;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->START_METHOD_NAME, $e);
            } else {
                throw $jxN81184;
            }
        }
    }
    public function stop_0(): void {
        try {
            $this->player->stop_0();
        } catch (\Throwable $jxN81417) {
            $jcN81417 = \JR::caught($jxN81417);
            if (($jcN81417 is \java\lang\Exception)) {
                $e = $jcN81417;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'stop', $e);
            } else {
                throw $jxN81417;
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

