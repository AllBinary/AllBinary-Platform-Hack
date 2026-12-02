// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module;

class AbstractInputAutomationFactory extends \org\allbinary\input\automation\module\InputAutomationModuleFactoryInterface {
    public dynamic $name = null;
    public dynamic $jPanel = null;
    public dynamic $helpSet = null;
    public static bool $jci_AbstractInputAutomationFactory = false;

    public static function jclinit(): void {
        if (self::$jci_AbstractInputAutomationFactory) {
            return;
        }
        self::$jci_AbstractInputAutomationFactory = true;
    }

    public function initFields_AbstractInputAutomationFactory(): this {
        return $this;
    }
    public function jinit_AbstractInputAutomationFactory_3(dynamic $name, dynamic $jPanel, dynamic $helpSet): this {
        $this->jinit_InputAutomationModuleFactoryInterface_0();
        $this->initFields_AbstractInputAutomationFactory();
        $this->name = $name;
        $this->jPanel = $jPanel;
        $this->helpSet = $helpSet;
        return $this;
    }
    public function jinit_AbstractInputAutomationFactory_2(dynamic $name, dynamic $jPanel): this {
        $this->jinit_InputAutomationModuleFactoryInterface_0();
        $this->initFields_AbstractInputAutomationFactory();
        $this->name = $name;
        $this->jPanel = $jPanel;
        $url = \JR::getClass($this)->getResource_1('/help/Help.hs');
        $this->helpSet = \org\allbinary\logic\java\help\JavaHelpUtil::getInstance_0()->getHelpSet_1($url);
        return $this;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function getConfigurationJPanel_0(): dynamic {
        return $this->jPanel;
    }
    public function getHelpSet_0(): dynamic {
        return $this->helpSet;
    }
}

<<__DynamicallyCallable>>
function jclinit_AbstractInputAutomationFactory(): void {
    \org\allbinary\input\automation\module\AbstractInputAutomationFactory::jclinit();
}

