// Generated Code Do Not Modify
namespace org\allbinary\data\tables\transform\info;

class TransformInfoEntityBuilder extends \java\lang\Object_ {
    public static bool $jci_TransformInfoEntityBuilder = false;

    public static function jclinit(): void {
        if (self::$jci_TransformInfoEntityBuilder) {
            return;
        }
        self::$jci_TransformInfoEntityBuilder = true;
    }

    public function initFields_TransformInfoEntityBuilder(): this {
        return $this;
    }

    public function jinit_TransformInfoEntityBuilder_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TransformInfoEntityBuilder();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return \org\allbinary\data\tables\transform\info\TransformInfoEntityFactory::getInstance_3(\org\allbinary\logic\visual\transform\info\objectConfig\generator\TransformInfoObjectConfigGeneratorFactory::getInstance_0(), \org\allbinary\logic\visual\transform\info\objectConfig\TransformInfoObjectConfigAndManipulatorFactory::getInstance_0(), \org\allbinary\logic\visual\transform\info\TransformInfoHttpStoreFactory::getInstance_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoEntityBuilder(): void {
    \org\allbinary\data\tables\transform\info\TransformInfoEntityBuilder::jclinit();
}

