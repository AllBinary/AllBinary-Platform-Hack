// Generated Code Do Not Modify
namespace org\allbinary\input\automation\robot\osgi;

class InputAutomationRobotOSGIServiceVisitor extends \java\lang\Object_ implements \org\allbinary\osgi\OSGIServiceVisitorInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public static bool $jci_InputAutomationRobotOSGIServiceVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationRobotOSGIServiceVisitor) {
            return;
        }
        self::$jci_InputAutomationRobotOSGIServiceVisitor = true;
    }

    public function initFields_InputAutomationRobotOSGIServiceVisitor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_InputAutomationRobotOSGIServiceVisitor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationRobotOSGIServiceVisitor();
        return $this;
    }
    public function visit_1_Any(dynamic $anyType): dynamic {
        return $this->visit_1($anyType);
    }
    public function visit_1_OSGIServiceInterface(dynamic $osgiServiceInterface): dynamic {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'visit');
            $inputAutomationRobotServiceInterface = $osgiServiceInterface;
            $inputRobotInterfaceArray = $inputAutomationRobotServiceInterface->getInputRobotInterfaceArray_0();
            $index = 0;
            for (; ($index < \JR::alen($inputRobotInterfaceArray)); $index = \JR::i32($index + 1)) {
                $this->logUtil->putF_3(('Adding: ' . \JR::s($inputRobotInterfaceArray->a[$index]->getName_0())), $this, 'visit');
                \org\allbinary\input\automation\robot\InputRobotFactory::getInstance_0()->add_1($inputRobotInterfaceArray->a[$index]);
            }
            return true;
        } catch (\Throwable $jxN68822) {
            $jcN68822 = \JR::caught($jxN68822);
            if (($jcN68822 is \java\lang\Exception)) {
                $e = $jcN68822;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'visit', $e);
            return false;
            } else {
                throw $jxN68822;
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
function jclinit_InputAutomationRobotOSGIServiceVisitor(): void {
    \org\allbinary\input\automation\robot\osgi\InputAutomationRobotOSGIServiceVisitor::jclinit();
}

