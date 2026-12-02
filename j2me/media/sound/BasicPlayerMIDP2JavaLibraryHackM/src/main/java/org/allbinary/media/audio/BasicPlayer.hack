// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class BasicPlayer extends \java\lang\Object_ implements \javax\microedition\media\Player, \org\allbinary\media\audio\TimeBaseInterface, \org\allbinary\media\audio\Controllable2 {
    public dynamic $listenersList = null;
    public dynamic $timeBase = null;
    public int $stateP = 0;
    public int $loopCountP = 0;
    public static bool $jci_BasicPlayer = false;
    public static dynamic $CONTROL_TYPE = 'ToneControl';

    public static function jclinit(): void {
        if (self::$jci_BasicPlayer) {
            return;
        }
        self::$jci_BasicPlayer = true;
    }

    public function initFields_BasicPlayer(): this {
        $this->listenersList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_BasicPlayer_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicPlayer();
        $this->setLoopCount_1(0);
        $this->setState_1(\javax\microedition\media\Player_jstatics::$UNREALIZED);
        return $this;
    }
    public function getContentType_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function getControl_1(dynamic $controlType): dynamic {
        return (new \org\allbinary\media\audio\NullControl())->jinit_NullControl_0();
    }
    public function getControls_0(): dynamic {
        return \JR::newArray(0, null);
    }
    public function close_0(): void {
    }
    public function addPlayerListener_1(dynamic $playerListener): void {
        if ((!$this->listenersList->contains_1($playerListener))) {
            $this->listenersList->add_1($playerListener);
        }
    }
    public function removePlayerListener_1(dynamic $playerListener): void {
        $this->listenersList->remove_1($playerListener);
    }
    public function getState_0(): int {
        return $this->stateP;
    }
    public function setState_1(int $state): void {
        $this->stateP = $state;
    }
    public function getDuration_0(): int {
        return 0;
    }
    public function getMediaTime_0(): int {
        return 0;
    }
    public function getTimeBase_0(): dynamic {
        return $this->timeBase;
    }
    public function setTimeBase_1(dynamic $timeBase): void {
        $this->timeBase = $timeBase;
    }
    public function deallocate_0(): void {
    }
    public function prefetch_0(): void {
    }
    public function realize_0(): void {
    }
    public function setLoopCount_1(int $count): void {
        $this->loopCountP = $count;
    }
    public function getLoopCount_0(): int {
        return $this->loopCountP;
    }
    public function setMediaTime_1(int $now): int {
        return 0;
    }
    public function start_0(): void {
        $this->setState_1(\javax\microedition\media\Player_jstatics::$STARTED);
    }
    public function stop_0(): void {
        $this->setState_1(\javax\microedition\media\Player_jstatics::$PREFETCHED);
    }
    public function setVolume_2(int $leftVolume, int $rightVolume): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicPlayer(): void {
    \org\allbinary\media\audio\BasicPlayer::jclinit();
}

