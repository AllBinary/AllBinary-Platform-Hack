// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class SelectRTSLayerVisitorFactory extends \java\lang\Object_ implements \org\allbinary\game\input\SelectRTSLayerVisitorFactoryInterface {
    public static bool $jci_SelectRTSLayerVisitorFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_SelectRTSLayerVisitorFactory) {
            return;
        }
        self::$jci_SelectRTSLayerVisitorFactory = true;
        self::$instance = (new \org\allbinary\game\input\SelectRTSLayerVisitorFactory())->jinit_SelectRTSLayerVisitorFactory_0();
    }

    public function initFields_SelectRTSLayerVisitorFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_SelectRTSLayerVisitorFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SelectRTSLayerVisitorFactory();
        return $this;
    }
    public function create_1(dynamic $selectedRTSLayersPlayerGameInput): dynamic {
        return (new \org\allbinary\game\input\SelectRTSLayerVisitor())->jinit_SelectRTSLayerVisitor_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SelectRTSLayerVisitorFactory(): void {
    \org\allbinary\game\input\SelectRTSLayerVisitorFactory::jclinit();
}

