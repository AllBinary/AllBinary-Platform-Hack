// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\event\handler;

class UserEmailEventHandler extends \java\lang\Object_ {
    public dynamic $emailVector = null;
    public dynamic $emailInfo = null;
    public dynamic $userEmailEventNameData = null;
    public static bool $jci_UserEmailEventHandler = false;

    public static function jclinit(): void {
        if (self::$jci_UserEmailEventHandler) {
            return;
        }
        self::$jci_UserEmailEventHandler = true;
    }

    public function initFields_UserEmailEventHandler(): this {
        return $this;
    }
    public function jinit_UserEmailEventHandler_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UserEmailEventHandler();
        $this->emailVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function receiveEmailInfo_2(dynamic $userEmailEventNameData, dynamic $emailInfo): void {
        $this->userEmailEventNameData = $userEmailEventNameData;
        $this->emailInfo = $emailInfo;
        $this->fireEmailEvent_0();
    }
    public function addListener_1_BasicArrayList(dynamic $vector): void {
        $size = $vector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $userEmailEventListenerInterface = $vector->get_1($index);
            $this->addListener_1($userEmailEventListenerInterface);
        }
    }
    public function addListener_1_UserEmailEventListenerInterface(dynamic $emailEventListenerInterface): void {
        $this->emailVector->add_1($emailEventListenerInterface);
    }
    public function removeListener_1(dynamic $emailEventListenerInterface): void {
        $this->emailVector->remove_1($emailEventListenerInterface);
    }
    public function fireEmailEvent_0(): void {
        $emailEvent = (new \org\allbinary\logic\communication\smtp\event\EmailEvent())->jinit_EmailEvent_4($this, $this->userEmailEventNameData, $this->emailInfo, 0);
        $size = $this->emailVector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $emailEventListenerInterface = $this->emailVector->get_1($index);
            $emailEventListenerInterface->onEmailSendRequest_1($emailEvent);
        }
    }
    public function addListener_1(dynamic $a1): void {
        if ((\JR::isA($a1, 'BasicArrayList') || $a1 === null)) {
            $this->addListener_1_BasicArrayList($a1); return;
        }
        if ((\JR::isA($a1, 'UserEmailEventListenerInterface') || $a1 === null)) {
            $this->addListener_1_UserEmailEventListenerInterface($a1); return;
        }
        $this->addListener_1_BasicArrayList($a1); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_UserEmailEventHandler(): void {
    \org\allbinary\logic\communication\smtp\event\handler\UserEmailEventHandler::jclinit();
}

