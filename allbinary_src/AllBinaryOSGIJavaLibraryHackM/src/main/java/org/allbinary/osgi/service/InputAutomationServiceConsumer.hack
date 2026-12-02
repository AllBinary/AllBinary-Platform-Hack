// Generated Code Do Not Modify
namespace org\allbinary\osgi\service;

class InputAutomationServiceConsumer extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $osgiServiceUtil = null;
    public dynamic $registryName = null;
    public dynamic $bundleContext = null;
    public dynamic $osgiServiceVisitorInterface = null;
    public static bool $jci_InputAutomationServiceConsumer = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationServiceConsumer) {
            return;
        }
        self::$jci_InputAutomationServiceConsumer = true;
    }

    public function initFields_InputAutomationServiceConsumer(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->osgiServiceUtil = \org\allbinary\osgi\service\OSGIServiceUtil::getInstance_0();
        return $this;
    }
    public function jinit_InputAutomationServiceConsumer_3(dynamic $registryName, dynamic $bundleContext, dynamic $osgiServiceVisitorInterface): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationServiceConsumer();
        $this->setRegistryName_1($registryName);
        $this->setBundleContext_1($bundleContext);
        $this->setOsgiServiceVisitorInterface_1($osgiServiceVisitorInterface);
        return $this;
    }
    public function process_0(): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->PROCESS);
        $vector = $this->osgiServiceUtil->getServicesObjectVector_2($this->getBundleContext_0(), $this->getServiceReferences_0());
        $this->logUtil->putF_3((('Processing ' . ($vector->size_0())) . ' Services'), $this, $this->commonStrings->PROCESS);
        $size = $vector->size_0();
        $osgiServiceInterface = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $osgiServiceInterface = $vector->get_1($index);
            if ((!$this->getOsgiServiceVisitorInterface_0()->visit_1($osgiServiceInterface))) {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('Unable to process service: ' . \JR::str($osgiServiceInterface))));
            }
        }
    }
    public function getServiceReferences_0(): dynamic {
        return $this->getBundleContext_0()->getServiceReferences_2($this->getRegistryName_0(), null);
    }
    public function getBundleContext_0(): dynamic {
        return $this->bundleContext;
    }
    public function setBundleContext_1(dynamic $aBundleContext): void {
        $this->bundleContext = $aBundleContext;
    }
    public function getRegistryName_0(): dynamic {
        return $this->registryName;
    }
    public function setRegistryName_1(dynamic $registryName): void {
        $this->registryName = $registryName;
    }
    public function getOsgiServiceVisitorInterface_0(): dynamic {
        return $this->osgiServiceVisitorInterface;
    }
    public function setOsgiServiceVisitorInterface_1(dynamic $osgiServiceVisitorInterface): void {
        $this->osgiServiceVisitorInterface = $osgiServiceVisitorInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationServiceConsumer(): void {
    \org\allbinary\osgi\service\InputAutomationServiceConsumer::jclinit();
}

