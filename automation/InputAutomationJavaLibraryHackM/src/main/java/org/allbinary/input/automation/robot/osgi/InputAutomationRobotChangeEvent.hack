// Generated Code Do Not Modify
namespace org\allbinary\input\automation\robot\osgi;

class InputAutomationRobotChangeEvent extends \java\lang\Object_ {
    public dynamic $inputAutomationRobotInterfaceWrapper = null;
    public static bool $jci_InputAutomationRobotChangeEvent = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationRobotChangeEvent) {
            return;
        }
        self::$jci_InputAutomationRobotChangeEvent = true;
    }

    public function initFields_InputAutomationRobotChangeEvent(): this {
        return $this;
    }
    public function jinit_InputAutomationRobotChangeEvent_1(dynamic $inputAutomationRobotInterfaceWrapper): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationRobotChangeEvent();
        $this->setInputAutomationRobotInterfaceWrapper_1($inputAutomationRobotInterfaceWrapper);
        return $this;
    }
    public function getInputAutomationRobotInterfaceWrapper_0(): dynamic {
        return $this->inputAutomationRobotInterfaceWrapper;
    }
    public function setInputAutomationRobotInterfaceWrapper_1(dynamic $inputAutomationRobotInterfaceWrapper): void {
        $this->inputAutomationRobotInterfaceWrapper = $inputAutomationRobotInterfaceWrapper;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationRobotChangeEvent(): void {
    \org\allbinary\input\automation\robot\osgi\InputAutomationRobotChangeEvent::jclinit();
}

