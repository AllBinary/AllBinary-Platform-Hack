// Generated Code Do Not Modify
namespace org\allbinary;

class PostGameCommandFactory extends \java\lang\Object_ {
    public static bool $jci_PostGameCommandFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PostGameCommandFactory) {
            return;
        }
        self::$jci_PostGameCommandFactory = true;
        self::$instance = (new \org\allbinary\PostGameCommandFactory())->jinit_PostGameCommandFactory_0();
    }

    public function initFields_PostGameCommandFactory(): this {
        return $this;
    }

    public function jinit_PostGameCommandFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PostGameCommandFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function addCommands_1(dynamic $canvas): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_PostGameCommandFactory(): void {
    \org\allbinary\PostGameCommandFactory::jclinit();
}

