// Generated Code Do Not Modify
namespace org\allbinary\midlet;

class MidletExitProcessorFactory extends \java\lang\Object_ {
    public static bool $jci_MidletExitProcessorFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_MidletExitProcessorFactory) {
            return;
        }
        self::$jci_MidletExitProcessorFactory = true;
        self::$instance = (new \org\allbinary\midlet\MidletExitProcessorFactory())->jinit_MidletExitProcessorFactory_0();
    }

    public function initFields_MidletExitProcessorFactory(): this {
        return $this;
    }

    public function jinit_MidletExitProcessorFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MidletExitProcessorFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getExitInstance_1(dynamic $midlet): dynamic {
        if ((\org\allbinary\AppletUtil::isAppletLoader_1($midlet) || \org\allbinary\J2MEUtil::isJ2ME_0())) {
            return \org\allbinary\canvas\Processor::getInstance_0();
        } else {
            return (new \org\allbinary\midlet\MidletExitProcessor())->jinit_MidletExitProcessor_1($midlet);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_MidletExitProcessorFactory(): void {
    \org\allbinary\midlet\MidletExitProcessorFactory::jclinit();
}

