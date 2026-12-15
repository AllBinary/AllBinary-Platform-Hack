// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\osgi;

class InputAutomationModuleOSGIServiceVisitor extends \java\lang\Object_ implements \org\allbinary\osgi\OSGIServiceVisitorInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public static bool $jci_InputAutomationModuleOSGIServiceVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationModuleOSGIServiceVisitor) {
            return;
        }
        self::$jci_InputAutomationModuleOSGIServiceVisitor = true;
    }

    public function initFields_InputAutomationModuleOSGIServiceVisitor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_InputAutomationModuleOSGIServiceVisitor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationModuleOSGIServiceVisitor();
        return $this;
    }
    public function visit_1_Any(dynamic $anyType): dynamic {
        return $this->visit_1($anyType);
    }
    public function visit_1_OSGIServiceInterface(dynamic $osgiServiceInterface): dynamic {
        try {
            $inputAutomationModuleService = $osgiServiceInterface;
            $inputAutomationModuleInterfaceArray = $inputAutomationModuleService->getInputAutomationModuleInterfaceArray_0();
            $index = 0;
            for (; ($index < \JR::alen($inputAutomationModuleInterfaceArray)); $index = \JR::i32($index + 1)) {
                \org\allbinary\input\automation\InputAutomationJFrame::getInstance_0()->onAdd_1(\org\allbinary\input\automation\configuration\InputAutomationConfigurationUtil::getChangeEvent_1($inputAutomationModuleInterfaceArray->a[$index]));
            }
            return true;
        } catch (\Throwable $jxN68750) {
            $jcN68750 = \JR::caught($jxN68750);
            if (($jcN68750 is \java\lang\Exception)) {
                $e = $jcN68750;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'visit', $e);
            return false;
            } else {
                throw $jxN68750;
            }
        }
    }
    public function visit_1(dynamic $a1): dynamic {
        if ((\JR::isA($a1, 'OSGIServiceInterface') || $a1 === null)) {
            return $this->visit_1_OSGIServiceInterface($a1);
        }
        return $this->visit_1_Any($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationModuleOSGIServiceVisitor(): void {
    \org\allbinary\input\automation\module\osgi\InputAutomationModuleOSGIServiceVisitor::jclinit();
}

