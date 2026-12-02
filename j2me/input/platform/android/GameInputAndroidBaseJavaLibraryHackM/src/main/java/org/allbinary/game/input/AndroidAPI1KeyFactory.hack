// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class AndroidAPI1KeyFactory extends \org\allbinary\game\input\AndroidKeyFactory {
    public static bool $jci_AndroidAPI1KeyFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AndroidAPI1KeyFactory) {
            return;
        }
        self::$jci_AndroidAPI1KeyFactory = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_AndroidAPI1KeyFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\game\input\AndroidAPI1KeyFactory())->jinit_AndroidAPI1KeyFactory_0();
        }
        return self::$instance;
    }
    public function jinit_AndroidAPI1KeyFactory_0(): this {
        $this->jinit_AndroidKeyFactory_0();
        $this->initFields_AndroidAPI1KeyFactory();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AndroidAPI1KeyFactory(): void {
    \org\allbinary\game\input\AndroidAPI1KeyFactory::jclinit();
}

