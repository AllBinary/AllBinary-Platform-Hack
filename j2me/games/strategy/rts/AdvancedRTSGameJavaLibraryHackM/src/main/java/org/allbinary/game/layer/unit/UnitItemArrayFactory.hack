// Generated Code Do Not Modify
namespace org\allbinary\game\layer\unit;

class UnitItemArrayFactory extends \java\lang\Object_ implements \org\allbinary\graphics\form\item\ItemArraySingletonFactoryInterface {
    public dynamic $commonSeps = null;
    public dynamic $basicColor = null;
    public dynamic $resources = null;
    public static bool $jci_UnitItemArrayFactory = false;
    public static dynamic $ITEMS = null;

    public static function jclinit(): void {
        if (self::$jci_UnitItemArrayFactory) {
            return;
        }
        self::$jci_UnitItemArrayFactory = true;
        self::$ITEMS = \org\allbinary\graphics\form\item\CustomItemUtil::getInstance_0()->CUSTOM_ITEM_ARRAY;
    }

    public function initFields_UnitItemArrayFactory(): this {
        $this->commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $this->basicColor = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE;
        return $this;
    }
    public function jinit_UnitItemArrayFactory_1(dynamic $resources): this {
        $this->jinit_Object_0();
        $this->initFields_UnitItemArrayFactory();
        $this->resources = $resources;
        return $this;
    }
    public function createFlagItem_2(dynamic $flagResources, dynamic $layerInterfaceFactoryInterface): dynamic {
        $name = $flagResources->NAME;
        $index = \JS::indexOf_1($name, $this->commonSeps->SPACE);
        if (($index >= 0)) {
            $name = \JS::substring_1($name, $index);
        }
        return $this->createNamedFlagItem_3($flagResources, $name, $layerInterfaceFactoryInterface);
    }
    public function createNamedFlagItem_3(dynamic $flagResources, dynamic $name, dynamic $layerInterfaceFactoryInterface): dynamic {
        $IMAGE_CACHE = \org\allbinary\image\GameFeatureImageCacheFactory::getInstance_0();
        $image = $IMAGE_CACHE->getWithKey_1($flagResources->RESOURCE_ICON);
        $item = (new \org\allbinary\game\layer\item\LayerInterfaceFactoryImageItem())->jinit_LayerInterfaceFactoryImageItem_7($name, $image, \javax\microedition\lcdui\ImageItem::$LAYOUT_DEFAULT, $flagResources->NAME, $this->basicColor, \JR::arr(vec[(new \org\allbinary\game\layer\item\RTSLayerTextAnimation())->jinit_RTSLayerTextAnimation_2(\org\allbinary\game\layer\RTSGameStrings::getInstance_0()->DRAGGABLE, $image)]), $layerInterfaceFactoryInterface);
        return $item;
    }
    public function getItems_0(): dynamic {
        return self::$ITEMS;
    }
    public function getResources_0(): dynamic {
        return $this->resources;
    }
    public function indexOf_1(dynamic $basicGameResources): int {
        $index = \JR::i32(\JR::alen($this->resources) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            if (($this->resources->a[$index] === $basicGameResources)) {
                return $index;
            }
        }
        return -1;
    }
}

<<__DynamicallyCallable>>
function jclinit_UnitItemArrayFactory(): void {
    \org\allbinary\game\layer\unit\UnitItemArrayFactory::jclinit();
}

