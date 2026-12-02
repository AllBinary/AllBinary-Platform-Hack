// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me\workarea\tools;

class SelectionToolFactory extends \java\lang\Object_ implements \org\allbinary\graphics\j2me\workarea\tools\GraphicsItemInterfaceFactoryInterface {
    public static bool $jci_SelectionToolFactory = false;

    public static function jclinit(): void {
        if (self::$jci_SelectionToolFactory) {
            return;
        }
        self::$jci_SelectionToolFactory = true;
    }

    public function initFields_SelectionToolFactory(): this {
        return $this;
    }

    public function jinit_SelectionToolFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SelectionToolFactory();
        return $this;
    }
    public function getInstance_1(dynamic $canvasJPanel): dynamic {
        return (new \org\allbinary\graphics\j2me\workarea\tools\SelectionTool())->jinit_SelectionTool_1($canvasJPanel);
    }
}

<<__DynamicallyCallable>>
function jclinit_SelectionToolFactory(): void {
    \org\allbinary\graphics\j2me\workarea\tools\SelectionToolFactory::jclinit();
}

