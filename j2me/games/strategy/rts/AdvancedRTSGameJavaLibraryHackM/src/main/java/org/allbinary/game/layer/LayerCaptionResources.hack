// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class LayerCaptionResources extends \java\lang\Object_ {
    public dynamic $RESOURCE = null;
    public static bool $jci_LayerCaptionResources = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LayerCaptionResources) {
            return;
        }
        self::$jci_LayerCaptionResources = true;
        self::$instance = (new \org\allbinary\game\layer\LayerCaptionResources())->jinit_LayerCaptionResources_0();
    }

    public function initFields_LayerCaptionResources(): this {
        $this->RESOURCE = '/unit_message_bubbled_box.png';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_LayerCaptionResources_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LayerCaptionResources();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_LayerCaptionResources(): void {
    \org\allbinary\game\layer\LayerCaptionResources::jclinit();
}

