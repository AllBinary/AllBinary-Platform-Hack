// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class DemoLimitedCommandTextItemArrayFactory extends \java\lang\Object_ {
    public dynamic $commandTextItemArrayFactory = null;
    public static bool $jci_DemoLimitedCommandTextItemArrayFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DemoLimitedCommandTextItemArrayFactory) {
            return;
        }
        self::$jci_DemoLimitedCommandTextItemArrayFactory = true;
        self::$instance = (new \org\allbinary\game\displayable\canvas\DemoLimitedCommandTextItemArrayFactory())->jinit_DemoLimitedCommandTextItemArrayFactory_0();
    }

    public function initFields_DemoLimitedCommandTextItemArrayFactory(): this {
        $this->commandTextItemArrayFactory = (new \org\allbinary\graphics\form\item\CommandTextItemArrayFactory())->jinit_CommandTextItemArrayFactory_1((new \org\allbinary\graphics\form\item\LimitCommandsVisitor())->jinit_LimitCommandsVisitor_0());
        return $this;
    }

    public function jinit_DemoLimitedCommandTextItemArrayFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DemoLimitedCommandTextItemArrayFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getCommandTextItemArrayFactory_0(): dynamic {
        return $this->commandTextItemArrayFactory;
    }
}

<<__DynamicallyCallable>>
function jclinit_DemoLimitedCommandTextItemArrayFactory(): void {
    \org\allbinary\game\displayable\canvas\DemoLimitedCommandTextItemArrayFactory::jclinit();
}

