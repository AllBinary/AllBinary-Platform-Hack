// Generated Code Do Not Modify
namespace admin\taghelpers;

class CustomLoaderHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_CustomLoaderHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.CustomLoaderHelper';
    public static dynamic $FACTORYNAME = 'CustomLoaderHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_CustomLoaderHelperFactory) {
            return;
        }
        self::$jci_CustomLoaderHelperFactory = true;
    }

    public function initFields_CustomLoaderHelperFactory(): this {
        return $this;
    }
    public function jinit_CustomLoaderHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CustomLoaderHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        $abeClientInformation = \org\allbinary\logic\system\security\licensing\ServiceClientInformationInterfaceFactory::getInstance_0();
        return \admin\taghelpers\HelperFactory::getInstance_5($abeClientInformation, self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
    public function getInstance_1(dynamic $abeClientInformation): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_3($abeClientInformation, self::$FACTORYNAME, self::$CLASSNAME);
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomLoaderHelperFactory(): void {
    \admin\taghelpers\CustomLoaderHelperFactory::jclinit();
}

