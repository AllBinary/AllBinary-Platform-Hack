// Generated Code Do Not Modify
namespace org\allbinary\time;

class StupidTimer extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $nullUtil = null;
    public dynamic $threadObjectUtil = null;
    public static bool $jci_StupidTimer = false;

    public static function jclinit(): void {
        if (self::$jci_StupidTimer) {
            return;
        }
        self::$jci_StupidTimer = true;
    }

    public function initFields_StupidTimer(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->nullUtil = \org\allbinary\logic\NullUtil::getInstance_0();
        $this->threadObjectUtil = \org\allbinary\thread\ThreadObjectUtil::getInstance_0();
        return $this;
    }

    public function jinit_StupidTimer_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StupidTimer();
        return $this;
    }
    public function visitBool_1(dynamic $visitorInterface): bool {
        $result = $visitorInterface->visit_1($this->nullUtil->NULL_OBJECT);
        $result2 = \JN::booleanValue_0($result);
        return $result2;
    }
    public function visit_2(dynamic $visitorInterface, dynamic $timeDelayHelper): void {
        $tookTooLong = false;
        $WAITING_FOR = 'Waiting for: ';
        \org\allbinary\logic\communication\log\PreLogUtil::put_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($WAITING_FOR)->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($visitorInterface))->toString_0(), $this, $this->commonStrings->VISIT);
        $index = 0;
        while ($this->visitBool_1($visitorInterface)) {
            if ((\JR::irem($index, 10) == 0)) {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($WAITING_FOR)->appendint_1($index)->toString_0(), $this, $this->commonStrings->VISIT);
            }
            $index = \JR::i32($index + 1);
            {
                $this->threadObjectUtil->waitObjectFor_2($this, 1800);
            }
            if ($timeDelayHelper->isTimeTNT_0()) {
                $tookTooLong = true;
                break;
            }
        }
        if ($tookTooLong) {
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->VISIT, (new \java\lang\Exception())->jinit_Exception_1((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Took Too Long: ')->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($visitorInterface))->toString_0()));
        } else {
            \org\allbinary\logic\communication\log\PreLogUtil::put_3($timeDelayHelper->toString_0(), $this, $this->commonStrings->VISIT);
        }
    }
    public function stopWaiting_0(): void {
        {
            $this->threadObjectUtil->notifyObject_1($this);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StupidTimer(): void {
    \org\allbinary\time\StupidTimer::jclinit();
}

