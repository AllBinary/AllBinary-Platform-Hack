// Generated Code Do Not Modify
namespace org\allbinary\game\paint\help;

class BasicInputMappingHelpPaintable extends \org\allbinary\game\paint\help\HelpPaintable {
    public dynamic $gameInputMappingArray = null;
    public dynamic $NONE = null;
    public static bool $jci_BasicInputMappingHelpPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_BasicInputMappingHelpPaintable) {
            return;
        }
        self::$jci_BasicInputMappingHelpPaintable = true;
    }

    public function initFields_BasicInputMappingHelpPaintable(): this {
        $this->NONE = \org\allbinary\game\input\GameKeyFactory::getInstance_0()->NONE;
        return $this;
    }
    public function jinit_BasicInputMappingHelpPaintable_2(dynamic $gameInputMappingArray, dynamic $basicColor): this {
        $this->jinit_HelpPaintable_3('Help Screen', \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->BLACK, $basicColor);
        $this->initFields_BasicInputMappingHelpPaintable();
        $this->gameInputMappingArray = $gameInputMappingArray;
        $this->update_2($this->NONE, $this->NONE);
        return $this;
    }
    public function update_2(dynamic $selectedGameKey, dynamic $selectedInput): void {
        $gameKeyMapping = \org\allbinary\game\input\PlatformInputMappingFactory::getInstance_0()->getPersistentInputMappingInstance_0();
        $EQUAL = ' = ';
        $stringMaker = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $size = \JR::alen($this->gameInputMappingArray);
        $keyInfo = \JR::newArray($size, null);
        $gameInputMapping = \JR::nul();
        $gameKey = \JR::nul();
        $list = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $gameInputMapping = $this->gameInputMappingArray->a[$index];
            $gameKey = $gameInputMapping->getGameKey_0();
            $list = $gameKeyMapping->getInputMapping_0()->getMappedInput_1($gameKey);
            $stringMaker->delete_2(0, $stringMaker->length_0());
            $keyInfo->a[$index] = $stringMaker->append_1($gameInputMapping->getName_0())->append_1($EQUAL)->append_1($this->get_1($list))->toString_0();
        }
        parent::setInputInfoP_1($keyInfo);
    }
    public function get_1(dynamic $keyList): dynamic {
        $commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $AND = 'and ';
        $key = \JR::nul();
        $size = $keyList->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $key = $keyList->objectArray->a[$index];
            $stringBuffer->append_1($key->getName_0());
            if ((\JR::i32($index + 1) < $keyList->size_0())) {
                if (($keyList->size_0() == 2)) {
                    $stringBuffer->append_1($commonSeps->SPACE)->append_1($AND);
                } else {
                    if ((\JR::i32($index + 2) == $keyList->size_0())) {
                        $stringBuffer->append_1($commonSeps->COMMA_SEP);
                        $stringBuffer->append_1($AND);
                    } else {
                        $stringBuffer->append_1($commonSeps->COMMA_SEP);
                    }
                }
            }
        }
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicInputMappingHelpPaintable(): void {
    \org\allbinary\game\paint\help\BasicInputMappingHelpPaintable::jclinit();
}

