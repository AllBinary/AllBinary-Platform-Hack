// Generated Code Do Not Modify
namespace org\allbinary\input\automation\robot\osgi;

class InputAutomationRobotInterfaceWrapper extends \java\lang\Object_ {
    public dynamic $inputRobotInterface = null;
    public static bool $jci_InputAutomationRobotInterfaceWrapper = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationRobotInterfaceWrapper) {
            return;
        }
        self::$jci_InputAutomationRobotInterfaceWrapper = true;
    }

    public function initFields_InputAutomationRobotInterfaceWrapper(): this {
        return $this;
    }
    public function jinit_InputAutomationRobotInterfaceWrapper_1(dynamic $inputRobotInterface): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationRobotInterfaceWrapper();
        $this->setInputRobotInterface_1($inputRobotInterface);
        return $this;
    }
    public function getInputRobotInterface_0(): dynamic {
        return $this->inputRobotInterface;
    }
    public function setInputRobotInterface_1(dynamic $inputRobotInterface): void {
        $this->inputRobotInterface = $inputRobotInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationRobotInterfaceWrapper(): void {
    \org\allbinary\input\automation\robot\osgi\InputAutomationRobotInterfaceWrapper::jclinit();
}

