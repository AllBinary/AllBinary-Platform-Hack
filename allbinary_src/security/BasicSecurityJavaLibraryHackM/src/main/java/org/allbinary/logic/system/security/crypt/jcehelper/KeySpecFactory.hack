// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\crypt\jcehelper;

class KeySpecFactory extends \java\lang\Object_ {
    public dynamic $DES = null;
    public dynamic $DESEDE = null;
    public dynamic $BLOWFISH = null;
    public static bool $jci_KeySpecFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_KeySpecFactory) {
            return;
        }
        self::$jci_KeySpecFactory = true;
        self::$instance = (new \org\allbinary\logic\system\security\crypt\jcehelper\KeySpecFactory())->jinit_KeySpecFactory_0();
    }

    public function initFields_KeySpecFactory(): this {
        $this->DES = 'DES';
        $this->DESEDE = 'DESede';
        $this->BLOWFISH = 'Blowfish';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_KeySpecFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_KeySpecFactory();
        return $this;
    }
    public function getInstance_2(dynamic $algorithm, dynamic $keyData): dynamic {
        try {
            $tsUtil = \org\allbinary\TsUtil::getInstance_0();
            if (($tsUtil->compareTo_2($algorithm, $this->DES) == 0)) {
                return (new \javax\crypto\spec\DESKeySpec())->jinit_DESKeySpec_1($keyData);
            } else if (($tsUtil->compareTo_2($algorithm, $this->DESEDE) == 0)) {
                return (new \javax\crypto\spec\DESedeKeySpec())->jinit_DESedeKeySpec_1($keyData);
            } else {
                throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
            }
        } catch (\Throwable $jxN66866) {
            $jcN66866 = \JR::caught($jxN66866);
            if (($jcN66866 is \java\lang\Exception)) {
                $e = $jcN66866;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
            } else {
                throw $jxN66866;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_KeySpecFactory(): void {
    \org\allbinary\logic\system\security\crypt\jcehelper\KeySpecFactory::jclinit();
}

