// Generated Code Do Not Modify
namespace tags;

class CustomTagSupport extends \javax\servlet\jsp\tagext\TagSupport {
    public dynamic $commonStrings = null;
    public dynamic $tagStrings = null;
    public static bool $jci_CustomTagSupport = false;

    public static function jclinit(): void {
        if (self::$jci_CustomTagSupport) {
            return;
        }
        self::$jci_CustomTagSupport = true;
    }

    public function initFields_CustomTagSupport(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->tagStrings = \tags\TagStrings::getInstance_0();
        return $this;
    }

    public function jinit_CustomTagSupport_0(): this {
        $this->jinit_TagSupport_0();
        $this->initFields_CustomTagSupport();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomTagSupport(): void {
    \tags\CustomTagSupport::jclinit();
}

