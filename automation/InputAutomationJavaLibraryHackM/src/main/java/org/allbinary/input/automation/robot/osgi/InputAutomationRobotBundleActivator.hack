// Generated Code Do Not Modify
namespace org\allbinary\input\automation\robot\osgi;

class InputAutomationRobotBundleActivator extends \java\lang\Object_ implements \org\osgi\framework\BundleActivator {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $inputRobotInterface = null;
    public dynamic $serviceFactory = null;
    public static bool $jci_InputAutomationRobotBundleActivator = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationRobotBundleActivator) {
            return;
        }
        self::$jci_InputAutomationRobotBundleActivator = true;
    }

    public function initFields_InputAutomationRobotBundleActivator(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_InputAutomationRobotBundleActivator_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationRobotBundleActivator();
        $this->init_0();
        return $this;
    }
    public function init_0(): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function registerAsService_1(dynamic $bundleContext): void {
        \org\allbinary\osgi\OSGIActivatorUtil::registerAsService_3($bundleContext, $this->getServiceFactory_0(), \JR::classOf('\bundle\input\automation\robot\InputAutomationRobotServiceInterface')->getName_0());
    }
    public function getInputAutomationRobotChangeListener_1(dynamic $context): dynamic {
        $serviceReference = $context->getServiceReference_1(\JR::classOf('\bundle\input\automation\robot\InputAutomationRobotChangeListener')->getName_0());
        if (($serviceReference !== null)) {
            $inputAutomationRobotChangeListener = $context->getService_1($serviceReference);
            if (($inputAutomationRobotChangeListener === null)) {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No Service For ServiceReference'));
            }
            return $inputAutomationRobotChangeListener;
        } else {
            $this->logUtil->putF_3(('No ServiceReference: ' . \JR::s(\JR::classOf('\bundle\input\automation\robot\InputAutomationRobotChangeListener')->getName_0())), $this, 'getInputAutomationRobotChangeListener');
            return null;
        }
    }
    public function addRobots_1(dynamic $context): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'addRobots');
            $inputAutomationRobotChangeListener = $this->getInputAutomationRobotChangeListener_1($context);
            if (($inputAutomationRobotChangeListener !== null)) {
                $index = 0;
                for (; ($index < \JR::alen($this->getInputRobotInterface_0())); $index = \JR::i32($index + 1)) {
                    $inputAutomationRobotChangeEvent = \org\allbinary\input\automation\robot\osgi\InputAutomationRobotUtil::getChangeEvent_1($this->getInputRobotInterface_0()->a[$index]);
                    $inputAutomationRobotChangeListener->onAdd_1($inputAutomationRobotChangeEvent);
                }
            }
        } catch (\Throwable $jxN69291) {
            $jcN69291 = \JR::caught($jxN69291);
            if (($jcN69291 is \java\lang\Exception)) {
                $e = $jcN69291;
            $this->logUtil->putF_3($this->commonStrings->EXCEPTION, $this, 'addModules');
            } else {
                throw $jxN69291;
            }
        }
    }
    public function removeRobots_1(dynamic $context): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'removeRobots');
            $inputAutomationRobotChangeListener = $this->getInputAutomationRobotChangeListener_1($context);
            if (($inputAutomationRobotChangeListener !== null)) {
                $index = 0;
                for (; ($index < \JR::alen($this->getInputRobotInterface_0())); $index = \JR::i32($index + 1)) {
                    $inputAutomationRobotChangeEvent = \org\allbinary\input\automation\robot\osgi\InputAutomationRobotUtil::getChangeEvent_1($this->getInputRobotInterface_0()->a[$index]);
                    $inputAutomationRobotChangeListener->onRemove_1($inputAutomationRobotChangeEvent);
                }
            }
        } catch (\Throwable $jxN69744) {
            $jcN69744 = \JR::caught($jxN69744);
            if (($jcN69744 is \java\lang\Exception)) {
                $e = $jcN69744;
            $this->logUtil->putF_3($this->commonStrings->EXCEPTION, $this, 'removeRobots');
            } else {
                throw $jxN69744;
            }
        }
    }
    public function start_1(dynamic $context): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->START);
        $this->addRobots_1($context);
        $this->registerAsService_1($context);
    }
    public function stop_1(dynamic $context): void {
        $this->logUtil->putF_3('Stop', $this, $this->commonStrings->START);
        $this->removeRobots_1($context);
    }
    public function getServiceFactory_0(): dynamic {
        return $this->serviceFactory;
    }
    public function setServiceFactory_1(dynamic $serviceObject): void {
        $this->serviceFactory = $serviceObject;
    }
    public function getInputRobotInterface_0(): dynamic {
        return $this->inputRobotInterface;
    }
    public function setInputRobotInterface_1(dynamic $inputRobotInterface): void {
        $this->inputRobotInterface = $inputRobotInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationRobotBundleActivator(): void {
    \org\allbinary\input\automation\robot\osgi\InputAutomationRobotBundleActivator::jclinit();
}

