// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me\workarea\tools;

class GraphicItemFactory extends \java\lang\Object_ {
    public dynamic $graphicItems = null;
    public dynamic $DEFAULT = null;
    public static bool $jci_GraphicItemFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GraphicItemFactory) {
            return;
        }
        self::$jci_GraphicItemFactory = true;
        self::$instance = (new \org\allbinary\graphics\j2me\workarea\tools\GraphicItemFactory())->jinit_GraphicItemFactory_0();
    }

    public function initFields_GraphicItemFactory(): this {
        $this->DEFAULT = (new \org\allbinary\graphics\j2me\workarea\tools\SelectionToolFactory())->jinit_SelectionToolFactory_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_GraphicItemFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GraphicItemFactory();
        $this->graphicItems = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $this->graphicItems->put_2(\org\allbinary\graphics\j2me\workarea\tools\LinesGraphicItem::getStaticName_0(), (new \org\allbinary\graphics\j2me\workarea\tools\LinesGraphicItemFactory())->jinit_LinesGraphicItemFactory_0());
        return $this;
    }
    public function getInstance_1_String(dynamic $itemName): dynamic {
        $graphicsItemInterfaceFactoryInterface = $this->graphicItems->get_1($itemName);
        if (($graphicsItemInterfaceFactoryInterface === null)) {
            $graphicsItemInterfaceFactoryInterface = $this->DEFAULT;
        }
        return $graphicsItemInterfaceFactoryInterface;
    }
    public function getInstance_1_BasicArrayList(dynamic $graphicItemNodeList): dynamic {
        $numberOfItems = $graphicItemNodeList->size_0();
        $graphicItemHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        if (\org\allbinary\log\LOGGING::contains_1(\org\allbinary\log\LOGGING::$MENUEVENT)) {
        }
        $index = 0;
        for (; ($index < $numberOfItems); $index = \JR::i32($index + 1)) {
            $graphicItem = \org\allbinary\graphics\j2me\workarea\tools\GraphicItemBuilder::getInstance_1($graphicItemNodeList->get_1($index));
            $graphicItemHashMap->put_2($graphicItem->getTreeNode_0(), $graphicItem);
        }
        return $graphicItemHashMap;
    }
    public function getInstance_1(dynamic $a1): dynamic {
        if ((\JR::isStr($a1) || $a1 === null)) {
            return $this->getInstance_1_String($a1);
        }
        if ((\JR::isA($a1, 'BasicArrayList') || $a1 === null)) {
            return $this->getInstance_1_BasicArrayList($a1);
        }
        return $this->getInstance_1_String($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_GraphicItemFactory(): void {
    \org\allbinary\graphics\j2me\workarea\tools\GraphicItemFactory::jclinit();
}

