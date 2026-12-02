// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class NumberOnOwnGroupSequenceAIFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_NumberOnOwnGroupSequenceAIFactory = false;

    public static function jclinit(): void {
        if (self::$jci_NumberOnOwnGroupSequenceAIFactory) {
            return;
        }
        self::$jci_NumberOnOwnGroupSequenceAIFactory = true;
    }

    public function initFields_NumberOnOwnGroupSequenceAIFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }

    public function jinit_NumberOnOwnGroupSequenceAIFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NumberOnOwnGroupSequenceAIFactory();
        return $this;
    }
    public function getInstance_4(dynamic $hashtable, dynamic $artificialIntelligenceInterface, dynamic $ownerLayerInterface, dynamic $gameInput): dynamic {
        $integerArray = \org\allbinary\game\ag\ai\NumberInSameGroupSequence::getInstance_0()->NUMBER_ON_SAME_TEAM_SEQUENCE;
        $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $index = 0;
        for (; ($index < \JR::alen($integerArray)); $index = \JR::i32($index + 1)) {
            $integerCanBeNull = $hashtable->get_1($integerArray->a[$index]);
            if (($integerCanBeNull === null)) {
                break;
            }
            $list->add_1($integerCanBeNull);
        }
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('Total AI Properties: ');
        $stringBuffer->appendint_1($list->size_0());
        $stringBuffer->append_1(' == Total AI: ');
        $stringBuffer->appendint_1(\JR::alen($artificialIntelligenceInterface));
        $stringBuffer->append_1(' + 1');
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $commonStrings->GET_INSTANCE);
        if ((\JR::i32(\JR::alen($artificialIntelligenceInterface) - 1) > $list->size_0())) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Not enough AI properties.'));
        }
        if ((\JR::i32(\JR::alen($artificialIntelligenceInterface) - 1) < $list->size_0())) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Too Many AI properties.'));
        }
        $numberOnSameTeam = \JR::newArray($list->size_0(), null);
        $index = 0;
        for (; ($index < \JR::alen($numberOnSameTeam)); $index = \JR::i32($index + 1)) {
            $numberOnSameTeam->a[$index] = $list->objectArray->a[$index];
        }
        return (new \org\allbinary\game\ag\ai\NumberOnOwnGroupSequenceAI())->jinit_NumberOnOwnGroupSequenceAI_4($numberOnSameTeam, $artificialIntelligenceInterface, $ownerLayerInterface, $gameInput);
    }
}

<<__DynamicallyCallable>>
function jclinit_NumberOnOwnGroupSequenceAIFactory(): void {
    \org\allbinary\game\ag\ai\NumberOnOwnGroupSequenceAIFactory::jclinit();
}

