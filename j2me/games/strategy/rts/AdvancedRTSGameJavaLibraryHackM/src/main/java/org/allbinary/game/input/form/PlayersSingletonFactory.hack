// Generated Code Do Not Modify
namespace org\allbinary\game\input\form;

class PlayersSingletonFactory extends \java\lang\Object_ {
    public static bool $jci_PlayersSingletonFactory = false;
    public static int $total = 0;

    public static function jclinit(): void {
        if (self::$jci_PlayersSingletonFactory) {
            return;
        }
        self::$jci_PlayersSingletonFactory = true;
    }

    public function initFields_PlayersSingletonFactory(): this {
        return $this;
    }

    public function jinit_PlayersSingletonFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PlayersSingletonFactory();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_PlayersSingletonFactory(): void {
    \org\allbinary\game\input\form\PlayersSingletonFactory::jclinit();
}

