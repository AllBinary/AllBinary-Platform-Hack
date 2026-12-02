// Generated Code Do Not Modify
namespace org\allbinary\input\automation\robot\osgi;

class InputAutomationRobotUtil extends \java\lang\Object_ {
    public static bool $jci_InputAutomationRobotUtil = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationRobotUtil) {
            return;
        }
        self::$jci_InputAutomationRobotUtil = true;
    }

    public function initFields_InputAutomationRobotUtil(): this {
        return $this;
    }
    public function jinit_InputAutomationRobotUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationRobotUtil();
        return $this;
    }
    public static function getChangeEvent_1(dynamic $inputRobotInterface): dynamic {
        $inputAutomationRobotInterfaceWrapper = (new \org\allbinary\input\automation\robot\osgi\InputAutomationRobotInterfaceWrapper())->jinit_InputAutomationRobotInterfaceWrapper_1($inputRobotInterface);
        $inputAutomationRobotChangeEvent = (new \org\allbinary\input\automation\robot\osgi\InputAutomationRobotChangeEvent())->jinit_InputAutomationRobotChangeEvent_1($inputAutomationRobotInterfaceWrapper);
        return $inputAutomationRobotChangeEvent;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationRobotUtil(): void {
    \org\allbinary\input\automation\robot\osgi\InputAutomationRobotUtil::jclinit();
}

