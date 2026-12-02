// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class SelectRTSLayerVisitor extends \org\allbinary\logic\util\visitor\Visitor {
    public static bool $jci_SelectRTSLayerVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_SelectRTSLayerVisitor) {
            return;
        }
        self::$jci_SelectRTSLayerVisitor = true;
    }

    public function initFields_SelectRTSLayerVisitor(): this {
        return $this;
    }
    public function jinit_SelectRTSLayerVisitor_0(): this {
        $this->jinit_Visitor_0();
        $this->initFields_SelectRTSLayerVisitor();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_SelectRTSLayerVisitor(): void {
    \org\allbinary\game\input\SelectRTSLayerVisitor::jclinit();
}

