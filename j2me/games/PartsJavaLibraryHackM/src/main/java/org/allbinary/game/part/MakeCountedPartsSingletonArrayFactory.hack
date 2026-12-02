// Generated Code Do Not Modify
namespace org\allbinary\game\part;

class MakeCountedPartsSingletonArrayFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $list = null;
    public static bool $jci_MakeCountedPartsSingletonArrayFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_MakeCountedPartsSingletonArrayFactory) {
            return;
        }
        self::$jci_MakeCountedPartsSingletonArrayFactory = true;
        self::$instance = (new \org\allbinary\game\part\MakeCountedPartsSingletonArrayFactory())->jinit_MakeCountedPartsSingletonArrayFactory_0();
    }

    public function initFields_MakeCountedPartsSingletonArrayFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->list = \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0();
        return $this;
    }

    public function jinit_MakeCountedPartsSingletonArrayFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MakeCountedPartsSingletonArrayFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getUpdated_1(dynamic $partInterfaceArray): dynamic {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $index = 0;
        for (; ($index < \JR::alen($partInterfaceArray)); $index = \JR::i32($index + 1)) {
            $this->list->add_1($partInterfaceArray->a[$index]);
        }
        $countedBasicArrayList = \org\allbinary\game\layer\pickup\CountedPickedUpLayerInterfaceFactoryPool::getInstance_0()->getList_0();
        $layerInterfaceFactoryInterface = \JR::nul();
        $size = $countedBasicArrayList->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $layerInterfaceFactoryInterface = $countedBasicArrayList->objectArray->a[$index];
            $this->list->add_1((new \org\allbinary\game\part\CountedLayerInterfaceFactoryPart())->jinit_CountedLayerInterfaceFactoryPart_2(0, $layerInterfaceFactoryInterface));
        }
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('Total Parts: ');
        $stringBuffer->appendint_1($this->list->size_0());
        $stringBuffer->append_1(' Counted: ');
        $stringBuffer->appendint_1($countedBasicArrayList->size_0());
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $commonStrings->GET_INSTANCE);
        $newPartInterfaceArray = \JR::newArray($this->list->size_0(), null);
        $newSize = \JR::alen($newPartInterfaceArray);
        $index = 0;
        for (; ($index < $newSize); $index = \JR::i32($index + 1)) {
            $newPartInterfaceArray->a[$index] = $this->list->get_1($index);
        }
        return $newPartInterfaceArray;
    }
}

<<__DynamicallyCallable>>
function jclinit_MakeCountedPartsSingletonArrayFactory(): void {
    \org\allbinary\game\part\MakeCountedPartsSingletonArrayFactory::jclinit();
}

