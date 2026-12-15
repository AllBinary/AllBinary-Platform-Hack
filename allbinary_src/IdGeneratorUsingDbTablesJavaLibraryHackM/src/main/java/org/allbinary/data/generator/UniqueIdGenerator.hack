// Generated Code Do Not Modify
namespace org\allbinary\data\generator;

class UniqueIdGenerator extends \java\lang\Object_ implements \org\allbinary\data\generator\IdGeneratorInterface {
    public dynamic $logUtil = null;
    public dynamic $idGeneratorEntity = null;
    public dynamic $name = null;
    public static bool $jci_UniqueIdGenerator = false;
    public static dynamic $EXT = '.unq';

    public static function jclinit(): void {
        if (self::$jci_UniqueIdGenerator) {
            return;
        }
        self::$jci_UniqueIdGenerator = true;
    }

    public function initFields_UniqueIdGenerator(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_UniqueIdGenerator_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UniqueIdGenerator();
        $this->idGeneratorEntity = \org\allbinary\data\tables\generator\IdGeneratorEntityFactory::getInstance_0();
        return $this;
    }
    public function initialize_1(int $value): void {
        try {
            $vector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $vector->add_1($this->name);
            $vector->add_1(\JS::toString_0(\java\lang\Long::valueOf_1($value)));
            $this->idGeneratorEntity->insert_1($vector);
        } catch (\Throwable $jxN73303) {
            $jcN73303 = \JR::caught($jxN73303);
            if (($jcN73303 is \java\lang\Exception)) {
                $e = $jcN73303;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->IDLOGGING)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'initialize', $e);
            }
            } else {
                throw $jxN73303;
            }
        }
    }
    public function setFile_2(dynamic $filePathName, dynamic $name): void {
        $this->name = $name;
    }
    public function getNext_0(): dynamic {
        try {
            $idLong = $this->idGeneratorEntity->get_1($this->name);
            $newValue = \java\lang\Long::valueOf_1(\JR::ladd(\JN::longValue_0($idLong), 1));
            $this->idGeneratorEntity->update_2($this->name, $newValue);
            return \JN::toString_0($idLong);
        } catch (\Throwable $jxN73827) {
            $jcN73827 = \JR::caught($jxN73827);
            if (($jcN73827 is \java\lang\Exception)) {
                $e = $jcN73827;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->IDLOGGING)) {
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'getNext', $e);
            }
            return 'Error';
            } else {
                throw $jxN73827;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_UniqueIdGenerator(): void {
    \org\allbinary\data\generator\UniqueIdGenerator::jclinit();
}

