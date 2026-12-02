// Generated Code Do Not Modify
namespace org\allbinary\input\automation\robot\osgi;

class InputAutomationRobotServiceConsumer extends \org\allbinary\osgi\service\InputAutomationServiceConsumer {
    public static bool $jci_InputAutomationRobotServiceConsumer = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationRobotServiceConsumer) {
            return;
        }
        self::$jci_InputAutomationRobotServiceConsumer = true;
    }

    public function initFields_InputAutomationRobotServiceConsumer(): this {
        return $this;
    }
    public function jinit_InputAutomationRobotServiceConsumer_1(dynamic $bundleContext): this {
        $this->jinit_InputAutomationServiceConsumer_3(\JR::classOf('\bundle\input\automation\robot\InputAutomationRobotServiceInterface')->getName_0(), $bundleContext, (new \org\allbinary\input\automation\robot\osgi\InputAutomationRobotOSGIServiceVisitor())->jinit_InputAutomationRobotOSGIServiceVisitor_0());
        $this->initFields_InputAutomationRobotServiceConsumer();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationRobotServiceConsumer(): void {
    \org\allbinary\input\automation\robot\osgi\InputAutomationRobotServiceConsumer::jclinit();
}

