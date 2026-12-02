// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\info\objectConfig\generator;

class BasicGenerator extends \org\allbinary\logic\visual\transform\info\objectConfig\generator\TransformInfoObjectConfigGenerator {
    public dynamic $logUtil = null;
    public static bool $jci_BasicGenerator = false;

    public static function jclinit(): void {
        if (self::$jci_BasicGenerator) {
            return;
        }
        self::$jci_BasicGenerator = true;
    }

    public function initFields_BasicGenerator(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_BasicGenerator_0(): this {
        $this->jinit_TransformInfoObjectConfigGenerator_0();
        $this->initFields_BasicGenerator();
        return $this;
    }
    public function process_1(dynamic $input): dynamic {
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3('Processing', $this, $this->commonStrings->PROCESS);
        }
        return $input;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicGenerator(): void {
    \org\allbinary\logic\visual\transform\info\objectConfig\generator\BasicGenerator::jclinit();
}

