// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class SelectAdvancedRTSLayerVisitorFactory extends \java\lang\Object_ implements \org\allbinary\game\input\SelectRTSLayerVisitorFactoryInterface {
    public static bool $jci_SelectAdvancedRTSLayerVisitorFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_SelectAdvancedRTSLayerVisitorFactory) {
            return;
        }
        self::$jci_SelectAdvancedRTSLayerVisitorFactory = true;
        self::$instance = (new \org\allbinary\game\input\SelectAdvancedRTSLayerVisitorFactory())->jinit_SelectAdvancedRTSLayerVisitorFactory_0();
    }

    public function initFields_SelectAdvancedRTSLayerVisitorFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_SelectAdvancedRTSLayerVisitorFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SelectAdvancedRTSLayerVisitorFactory();
        return $this;
    }
    public function create_1(dynamic $selectedRTSLayersPlayerGameInput): dynamic {
        return (new \org\allbinary\game\input\SelectAdvancedRTSLayerVisitor())->jinit_SelectAdvancedRTSLayerVisitor_1($selectedRTSLayersPlayerGameInput);
    }
}

<<__DynamicallyCallable>>
function jclinit_SelectAdvancedRTSLayerVisitorFactory(): void {
    \org\allbinary\game\input\SelectAdvancedRTSLayerVisitorFactory::jclinit();
}

