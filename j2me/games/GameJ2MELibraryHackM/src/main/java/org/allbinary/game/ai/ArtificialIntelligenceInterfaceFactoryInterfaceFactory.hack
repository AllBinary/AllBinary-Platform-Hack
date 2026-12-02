// Generated Code Do Not Modify
namespace org\allbinary\game\ai;

class ArtificialIntelligenceInterfaceFactoryInterfaceFactory extends \java\lang\Object_ {
    public dynamic $list = null;
    public static bool $jci_ArtificialIntelligenceInterfaceFactoryInterfaceFactory = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_ArtificialIntelligenceInterfaceFactoryInterfaceFactory) {
            return;
        }
        self::$jci_ArtificialIntelligenceInterfaceFactoryInterfaceFactory = true;
        self::$SINGLETON = (new \org\allbinary\game\ai\ArtificialIntelligenceInterfaceFactoryInterfaceFactory())->jinit_ArtificialIntelligenceInterfaceFactoryInterfaceFactory_0();
    }

    public function initFields_ArtificialIntelligenceInterfaceFactoryInterfaceFactory(): this {
        $this->list = \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0();
        return $this;
    }

    public function jinit_ArtificialIntelligenceInterfaceFactoryInterfaceFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ArtificialIntelligenceInterfaceFactoryInterfaceFactory();
        return $this;
    }
    public function clear_0(): void {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function getInstanceFromCollection_1(dynamic $hashtable): dynamic {
        $typeInteger = $hashtable->get_1(\org\allbinary\game\ai\BasicAI::$ID);
        $type = \JN::intValue_0($typeInteger);
        $artificialIntelligenceInterfaceFactoryInterface = $this->list->objectArray->a[\JR::i32($type - 1)];
        return $artificialIntelligenceInterfaceFactoryInterface;
    }
    public function add_1(dynamic $artificialIntelligenceInterfaceFactoryInterface): void {
        $this->list->add_1($artificialIntelligenceInterfaceFactoryInterface);
    }
}

<<__DynamicallyCallable>>
function jclinit_ArtificialIntelligenceInterfaceFactoryInterfaceFactory(): void {
    \org\allbinary\game\ai\ArtificialIntelligenceInterfaceFactoryInterfaceFactory::jclinit();
}

