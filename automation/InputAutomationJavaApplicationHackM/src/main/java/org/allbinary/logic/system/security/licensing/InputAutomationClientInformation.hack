// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class InputAutomationClientInformation extends \org\allbinary\logic\system\security\licensing\AbeClientInformation {
    public static bool $jci_InputAutomationClientInformation = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationClientInformation) {
            return;
        }
        self::$jci_InputAutomationClientInformation = true;
    }

    public function initFields_InputAutomationClientInformation(): this {
        return $this;
    }
    public function jinit_InputAutomationClientInformation_0(): this {
        $this->jinit_AbeClientInformation_4('InputAutomationTool', '0.0.1', 'InputAutomationTool 0.0.1', 'IA');
        $this->initFields_InputAutomationClientInformation();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationClientInformation(): void {
    \org\allbinary\logic\system\security\licensing\InputAutomationClientInformation::jclinit();
}

