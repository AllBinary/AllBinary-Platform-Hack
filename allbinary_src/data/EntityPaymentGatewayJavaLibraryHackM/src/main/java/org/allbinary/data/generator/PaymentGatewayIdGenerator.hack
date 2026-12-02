// Generated Code Do Not Modify
namespace org\allbinary\data\generator;

class PaymentGatewayIdGenerator extends \org\allbinary\data\generator\UniqueIdGenerator {
    public dynamic $IDFILE = null;
    public static bool $jci_PaymentGatewayIdGenerator = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentGatewayIdGenerator) {
            return;
        }
        self::$jci_PaymentGatewayIdGenerator = true;
    }

    public function initFields_PaymentGatewayIdGenerator(): this {
        $this->IDFILE = 'paymentgatewayId';
        return $this;
    }
    public function jinit_PaymentGatewayIdGenerator_0(): this {
        $this->jinit_UniqueIdGenerator_0();
        $this->initFields_PaymentGatewayIdGenerator();
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1(\org\allbinary\globals\URLGLOBALS::getMainPath_0());
        $stringBuffer->append_1(\org\allbinary\globals\PATH_GLOBALS::getInstance_0()->INIT_PATH);
        $stringBuffer->append_1($this->IDFILE);
        $stringBuffer->append_1(\org\allbinary\data\generator\UniqueIdGenerator::$EXT);
        parent::setFile_2($stringBuffer->toString_0(), $this->IDFILE);
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentGatewayIdGenerator(): void {
    \org\allbinary\data\generator\PaymentGatewayIdGenerator::jclinit();
}

