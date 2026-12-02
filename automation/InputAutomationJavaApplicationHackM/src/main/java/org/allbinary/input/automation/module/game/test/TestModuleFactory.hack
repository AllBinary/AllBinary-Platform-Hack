// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\game\test;

class TestModuleFactory extends \org\allbinary\input\automation\module\AbstractInputAutomationFactory {
    public dynamic $blankModuleConfigurationJPanel = null;
    public static bool $jci_TestModuleFactory = false;
    public static dynamic $NAME = null;

    public static function jclinit(): void {
        if (self::$jci_TestModuleFactory) {
            return;
        }
        self::$jci_TestModuleFactory = true;
        self::$NAME = ('Test New Game' . \JR::s(\org\allbinary\input\automation\module\InputAutomationModuleData::$MODULE_NAME_END));
    }

    public function initFields_TestModuleFactory(): this {
        return $this;
    }
    public function jinit_TestModuleFactory_0(): this {
        $this->jinit_AbstractInputAutomationFactory_2(self::$NAME, (new \org\allbinary\input\automation\module\configuration\BlankModuleConfigurationJPanel())->jinit_BlankModuleConfigurationJPanel_0());
        $this->initFields_TestModuleFactory();
        return $this;
    }
    public function getName_0(): dynamic {
        return self::$NAME;
    }
    public function getConfigurationJPanel_0(): dynamic {
        return $this->blankModuleConfigurationJPanel;
    }
    public function getInstance_0(): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_TestModuleFactory(): void {
    \org\allbinary\input\automation\module\game\test\TestModuleFactory::jclinit();
}

