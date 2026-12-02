// Generated Code Do Not Modify
namespace org\allbinary\animation\caption;

class CaptionResources extends \java\lang\Object_ {
    public static bool $jci_CaptionResources = false;
    public static dynamic $RESOURCE = '/character_message_bubbled_box.png';

    public static function jclinit(): void {
        if (self::$jci_CaptionResources) {
            return;
        }
        self::$jci_CaptionResources = true;
    }

    public function initFields_CaptionResources(): this {
        return $this;
    }

    public function jinit_CaptionResources_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CaptionResources();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_CaptionResources(): void {
    \org\allbinary\animation\caption\CaptionResources::jclinit();
}

