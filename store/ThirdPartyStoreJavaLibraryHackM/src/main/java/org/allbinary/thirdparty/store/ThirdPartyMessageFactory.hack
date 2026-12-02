// Generated Code Do Not Modify
namespace org\allbinary\thirdparty\store;

class ThirdPartyMessageFactory extends \java\lang\Object_ {
    public dynamic $AUTHORIZED = null;
    public dynamic $NOT_AUTHORIZED = null;
    public dynamic $LINKAGE_ERROR = null;
    public static bool $jci_ThirdPartyMessageFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ThirdPartyMessageFactory) {
            return;
        }
        self::$jci_ThirdPartyMessageFactory = true;
        self::$instance = (new \org\allbinary\thirdparty\store\ThirdPartyMessageFactory())->jinit_ThirdPartyMessageFactory_0();
    }

    public function initFields_ThirdPartyMessageFactory(): this {
        $this->AUTHORIZED = 'Authorized';
        $this->NOT_AUTHORIZED = 'Not Authorized';
        $this->LINKAGE_ERROR = 'Linkage Error';
        return $this;
    }

    public function jinit_ThirdPartyMessageFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ThirdPartyMessageFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_ThirdPartyMessageFactory(): void {
    \org\allbinary\thirdparty\store\ThirdPartyMessageFactory::jclinit();
}

