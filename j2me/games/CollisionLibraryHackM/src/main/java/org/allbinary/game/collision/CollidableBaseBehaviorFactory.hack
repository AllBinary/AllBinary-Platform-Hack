// Generated Code Do Not Modify
namespace org\allbinary\game\collision;

class CollidableBaseBehaviorFactory extends \java\lang\Object_ implements \org\allbinary\game\collision\CollidableBaseBehaviorFactoryInterface {
    public static bool $jci_CollidableBaseBehaviorFactory = false;

    public static function jclinit(): void {
        if (self::$jci_CollidableBaseBehaviorFactory) {
            return;
        }
        self::$jci_CollidableBaseBehaviorFactory = true;
    }

    public function initFields_CollidableBaseBehaviorFactory(): this {
        return $this;
    }

    public function jinit_CollidableBaseBehaviorFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CollidableBaseBehaviorFactory();
        return $this;
    }
    public function createBehavior_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_CollidableBaseBehaviorFactory(): void {
    \org\allbinary\game\collision\CollidableBaseBehaviorFactory::jclinit();
}

