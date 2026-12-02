// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\event;

class EmailEvent extends \java\util\EventObject {
    public dynamic $emailInfo = null;
    public dynamic $userEmailEventNameData = null;
    public int $attempts = 0;
    public static bool $jci_EmailEvent = false;

    public static function jclinit(): void {
        if (self::$jci_EmailEvent) {
            return;
        }
        self::$jci_EmailEvent = true;
    }

    public function initFields_EmailEvent(): this {
        return $this;
    }
    public function jinit_EmailEvent_4(dynamic $emailEventHandler, dynamic $userEmailEventNameData, dynamic $emailInfo, int $attempts): this {
        $this->jinit_EventObject_1($emailEventHandler);
        $this->initFields_EmailEvent();
        $this->userEmailEventNameData = $userEmailEventNameData;
        $this->emailInfo = $emailInfo;
        return $this;
    }
    public function getEmailInfo_0(): dynamic {
        return $this->emailInfo;
    }
    public function getAttempts_0(): int {
        return $this->attempts;
    }
    public function setAttempts_1(int $attempts): void {
        $this->attempts = $attempts;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1("EmailEvent Log: \n");
        $stringBuffer->append_1('Event Name: ');
        $stringBuffer->append_1($this->userEmailEventNameData->toString_0());
        $stringBuffer->append_1($this->getEmailInfo_0()->toString_0());
        $stringBuffer->append_1("\nNumber of Attempts: ");
        $stringBuffer->appendint_1($this->getAttempts_0());
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_EmailEvent(): void {
    \org\allbinary\logic\communication\smtp\event\EmailEvent::jclinit();
}

