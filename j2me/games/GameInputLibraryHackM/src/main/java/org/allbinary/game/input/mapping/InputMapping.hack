// Generated Code Do Not Modify
namespace org\allbinary\game\input\mapping;

class InputMapping extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $hashtable = null;
    public dynamic $mappedList = null;
    public static bool $jci_InputMapping = false;

    public static function jclinit(): void {
        if (self::$jci_InputMapping) {
            return;
        }
        self::$jci_InputMapping = true;
    }

    public function initFields_InputMapping(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->hashtable = \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0();
        $this->mappedList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_InputMapping_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputMapping();
        return $this;
    }
    public function getTotalMapped_0(): int {
        return $this->hashtable->size_0();
    }
    public function isDefaultNew_0(): bool {
        return false;
    }
    public function getDefault_0(): dynamic {
        return \org\allbinary\game\input\mapping\InputToGameKeyMapping::getNullInstance_0();
    }
    public function removeAll_0(): void {
        $this->hashtable->clear_0();
        $this->mappedList->clear_0();
    }
    public function remove_2(dynamic $input, dynamic $mappedToInput): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $stringBuffer->append_1(\org\allbinary\string\CommonLabels::getInstance_0()->START_LABEL);
        $stringBuffer->append_1($stringUtil->toString_1($input));
        $stringBuffer->append_1(' == ');
        $stringBuffer->append_1($stringUtil->toString_1($mappedToInput));
        $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'InputMapping::remove');
        $list = $this->getMappedInput_1($input);
        if ($list->contains_1($mappedToInput)) {
            $list->remove_1($mappedToInput);
            $this->mappedList->remove_1($mappedToInput);
            $stringBuffer->delete_2(0, $stringBuffer->length_0());
            $stringBuffer->append_1('Removed: ');
            $stringBuffer->append_1($stringUtil->toString_1($input));
            $stringBuffer->append_1(' == ');
            $stringBuffer->append_1($stringUtil->toString_1($mappedToInput));
            $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'InputMapping::remove');
        } else {
            $stringBuffer->delete_2(0, $stringBuffer->length_0());
            $stringBuffer->append_1('Not Deleted: ');
            $stringBuffer->append_1($stringUtil->toString_1($input));
            $stringBuffer->append_1(' == ');
            $stringBuffer->append_1($stringUtil->toString_1($mappedToInput));
            $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'InputMapping::remove');
        }
    }
    public function addMapping_1(dynamic $inputToGameKeyMapping): void {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function add_2(dynamic $input, dynamic $mappedToInput): void {
        $list = $this->getMappedInput_1($input);
        if ((!$list->contains_1($mappedToInput))) {
            $list->add_1($mappedToInput);
            $this->mappedList->add_1($mappedToInput);
        }
    }
    public function isMapped_1(dynamic $input): bool {
        return $this->mappedList->contains_1($input);
    }
    public function getMappedInput_1(dynamic $id): dynamic {
        $mappingInputCanBeNullList = $this->hashtable->get_1($id);
        if (($mappingInputCanBeNullList === null)) {
            $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $this->hashtable->put_2($id, $list);
            return $list;
        }
        return $mappingInputCanBeNullList;
    }
    public function getHashtable_0(): dynamic {
        return $this->hashtable;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputMapping(): void {
    \org\allbinary\game\input\mapping\InputMapping::jclinit();
}

