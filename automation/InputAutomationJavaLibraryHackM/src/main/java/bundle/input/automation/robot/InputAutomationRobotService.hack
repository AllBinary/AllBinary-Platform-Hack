// Generated Code Do Not Modify
namespace bundle\input\automation\robot;

class InputAutomationRobotService extends \java\lang\Object_ implements \bundle\input\automation\robot\InputAutomationRobotServiceInterface {
    public dynamic $inputRobotInterfaceArray = null;
    public static bool $jci_InputAutomationRobotService = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationRobotService) {
            return;
        }
        self::$jci_InputAutomationRobotService = true;
    }

    public function initFields_InputAutomationRobotService(): this {
        return $this;
    }
    public function jinit_InputAutomationRobotService_1(dynamic $inputRobotInterfaceArray): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationRobotService();
        $this->setInputRobotInterfaceArray_1($inputRobotInterfaceArray);
        return $this;
    }
    public function getInputRobotInterfaceArray_0(): dynamic {
        return $this->inputRobotInterfaceArray;
    }
    public function setInputRobotInterfaceArray_1(dynamic $inputRobotInterfaceArray): void {
        $this->inputRobotInterfaceArray = $inputRobotInterfaceArray;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationRobotService(): void {
    \bundle\input\automation\robot\InputAutomationRobotService::jclinit();
}

