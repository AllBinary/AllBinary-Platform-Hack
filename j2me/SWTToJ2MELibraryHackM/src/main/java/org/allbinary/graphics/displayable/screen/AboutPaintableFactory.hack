// Generated Code Do Not Modify
namespace org\allbinary\graphics\displayable\screen;

class AboutPaintableFactory extends \java\lang\Object_ {
    public dynamic $paintableArray = null;
    public static bool $jci_AboutPaintableFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AboutPaintableFactory) {
            return;
        }
        self::$jci_AboutPaintableFactory = true;
        self::$instance = (new \org\allbinary\graphics\displayable\screen\AboutPaintableFactory())->jinit_AboutPaintableFactory_0();
    }

    public function initFields_AboutPaintableFactory(): this {
        $this->paintableArray = \JR::arr(vec[\org\allbinary\graphics\paint\NullPaintable::getInstance_0()]);
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_AboutPaintableFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AboutPaintableFactory();
        $INFO = \JR::arr(vec['Built with the', 'AllBinary Platform', \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, 'Comments or Questions:', 'support@allbinary.com']);
        $DEVELOPERS = \JR::arr(vec['Developed By:', 'Travis Berthelot']);
        $this->paintableArray = \org\allbinary\game\paint\AboutPaintable::getInstance_2($INFO, $DEVELOPERS)->getPaintableArrayInstance_0();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AboutPaintableFactory(): void {
    \org\allbinary\graphics\displayable\screen\AboutPaintableFactory::jclinit();
}

