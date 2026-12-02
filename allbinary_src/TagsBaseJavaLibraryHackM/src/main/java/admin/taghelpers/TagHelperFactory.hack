// Generated Code Do Not Modify
namespace admin\taghelpers;

class TagHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public dynamic $commonStrings = null;
    public static bool $jci_TagHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_TagHelperFactory) {
            return;
        }
        self::$jci_TagHelperFactory = true;
    }

    public function initFields_TagHelperFactory(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }

    public function jinit_TagHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TagHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_TagHelperFactory(): void {
    \admin\taghelpers\TagHelperFactory::jclinit();
}

