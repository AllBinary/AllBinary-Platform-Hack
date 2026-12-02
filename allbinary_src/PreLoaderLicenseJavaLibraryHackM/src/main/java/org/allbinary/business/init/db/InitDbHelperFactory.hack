// Generated Code Do Not Modify
namespace org\allbinary\business\init\db;

class InitDbHelperFactory extends \java\lang\Object_ {
    public static bool $jci_InitDbHelperFactory = false;
    public static dynamic $CLASSNAME = 'org.allbinary.business.installer.InitDbCrypted';

    public static function jclinit(): void {
        if (self::$jci_InitDbHelperFactory) {
            return;
        }
        self::$jci_InitDbHelperFactory = true;
    }

    public function initFields_InitDbHelperFactory(): this {
        return $this;
    }
    public function jinit_InitDbHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InitDbHelperFactory();
        return $this;
    }
    public static function getInstance_2(dynamic $abeClientInformation, dynamic $databaseConnectionInfoInterface): dynamic {
        $params = \JR::newArray(1, null);
        $classes = \JR::newArray(1, null);
        $classes->a[0] = \JR::classOf('\org\allbinary\business\init\db\DatabaseConnectionInfoInterface');
        $params->a[0] = $databaseConnectionInfoInterface;
        $anyType = \org\allbinary\logic\system\loader\AbeFactory::getInstance_0()->getInstance_4($abeClientInformation, self::$CLASSNAME, $classes, $params);
        return $anyType;
    }
    public static function getInstance_1(dynamic $abeClientInformation): dynamic {
        $anyType = \org\allbinary\logic\system\loader\AbeFactory::getInstance_0()->getInstance_4($abeClientInformation, self::$CLASSNAME, null, null);
        return $anyType;
    }
}

<<__DynamicallyCallable>>
function jclinit_InitDbHelperFactory(): void {
    \org\allbinary\business\init\db\InitDbHelperFactory::jclinit();
}

