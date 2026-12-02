// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class InputProcessorFactory extends \java\lang\Object_ {
    public dynamic $inputProcessor = null;
    public static bool $jci_InputProcessorFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_InputProcessorFactory) {
            return;
        }
        self::$jci_InputProcessorFactory = true;
        self::$instance = (new \org\allbinary\game\input\InputProcessorFactory())->jinit_InputProcessorFactory_0();
    }

    public function initFields_InputProcessorFactory(): this {
        $this->inputProcessor = (new \org\allbinary\game\input\InputProcessor())->jinit_InputProcessor_0();
        return $this;
    }

    public function jinit_InputProcessorFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputProcessorFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getInputProcessor_0(): dynamic {
        return $this->inputProcessor;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputProcessorFactory(): void {
    \org\allbinary\game\input\InputProcessorFactory::jclinit();
}

