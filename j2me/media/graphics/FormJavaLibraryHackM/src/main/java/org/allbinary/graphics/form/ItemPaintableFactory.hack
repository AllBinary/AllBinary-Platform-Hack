// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class ItemPaintableFactory extends \org\allbinary\graphics\form\ItemPaintable {
    public static bool $jci_ItemPaintableFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ItemPaintableFactory) {
            return;
        }
        self::$jci_ItemPaintableFactory = true;
        self::$instance = (new \org\allbinary\graphics\form\ItemPaintableFactory())->jinit_ItemPaintableFactory_0();
    }

    public function initFields_ItemPaintableFactory(): this {
        return $this;
    }

    public function jinit_ItemPaintableFactory_0(): this {
        $this->jinit_ItemPaintable_0();
        $this->initFields_ItemPaintableFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getInstanceItemPaintable_1(dynamic $paintableForm): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_ItemPaintableFactory(): void {
    \org\allbinary\graphics\form\ItemPaintableFactory::jclinit();
}

