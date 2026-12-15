// Generated Code Do Not Modify
namespace org\allbinary\data\tables\generator;

class IdGeneratorEntityFactory extends \java\lang\Object_ {
    public static bool $jci_IdGeneratorEntityFactory = false;

    public static function jclinit(): void {
        if (self::$jci_IdGeneratorEntityFactory) {
            return;
        }
        self::$jci_IdGeneratorEntityFactory = true;
    }

    public function initFields_IdGeneratorEntityFactory(): this {
        return $this;
    }
    public function jinit_IdGeneratorEntityFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_IdGeneratorEntityFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        try {
            return (new \org\allbinary\data\tables\generator\IdGeneratorEntity())->jinit_IdGeneratorEntity_0();
        } catch (\Throwable $jxN70405) {
            $jcN70405 = \JR::caught($jxN70405);
            if (($jcN70405 is \java\lang\Exception)) {
                $e = $jcN70405;
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $logUtil->put_4($commonStrings->EXCEPTION, 'ServerLicenseRequestEntityFactory', $commonStrings->GET_INSTANCE, $e);
            return null;
            } else {
                throw $jxN70405;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_IdGeneratorEntityFactory(): void {
    \org\allbinary\data\tables\generator\IdGeneratorEntityFactory::jclinit();
}

