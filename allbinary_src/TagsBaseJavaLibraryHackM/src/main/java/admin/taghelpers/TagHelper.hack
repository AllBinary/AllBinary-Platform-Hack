// Generated Code Do Not Modify
namespace admin\taghelpers;

class TagHelper extends \java\lang\Object_ implements \admin\taghelpers\TagHelperInterface {
    public dynamic $commonStrings = null;
    public static bool $jci_TagHelper = false;

    public static function jclinit(): void {
        if (self::$jci_TagHelper) {
            return;
        }
        self::$jci_TagHelper = true;
    }

    public function initFields_TagHelper(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }

    public function jinit_TagHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TagHelper();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TagHelper(): void {
    \admin\taghelpers\TagHelper::jclinit();
}

