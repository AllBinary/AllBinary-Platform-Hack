// Generated Code Do Not Modify
namespace taghelpers;

class ViewHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_ViewHelperFactory = false;
    public static dynamic $CLASSNAME = 'taghelpers.ViewHelper';
    public static dynamic $FACTORYNAME = 'taghelpers.ViewHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_ViewHelperFactory) {
            return;
        }
        self::$jci_ViewHelperFactory = true;
    }

    public function initFields_ViewHelperFactory(): this {
        return $this;
    }
    public function jinit_ViewHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ViewHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $propertiesHashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $propertiesHashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_ViewHelperFactory(): void {
    \taghelpers\ViewHelperFactory::jclinit();
}

