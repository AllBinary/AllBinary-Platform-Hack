// Generated Code Do Not Modify
namespace org\allbinary\game\identification;

class GroupFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $NULL_GROUP_ARRAY = null;
    public dynamic $list = null;
    public int $index = 0;
    public static bool $jci_GroupFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GroupFactory) {
            return;
        }
        self::$jci_GroupFactory = true;
        self::$instance = (new \org\allbinary\game\identification\GroupFactory())->jinit_GroupFactory_0();
    }

    public function initFields_GroupFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->NULL_GROUP_ARRAY = \JR::newArray(0, null);
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->index = 0;
        return $this;
    }

    public function jinit_GroupFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GroupFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getNextGroup_0(): dynamic {
        $group = $this->list->objectArray->a[$this->index];
        $this->index = \JR::i32($this->index + 1);
        return $group;
    }
    public function getNextGroupByName_1(dynamic $name): dynamic {
        $group = $this->getNextGroup_0();
        $group->setName_1($name);
        return $group;
    }
    public function init_2(int $groups, dynamic $nameArray): void {
        $stringMaker = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $TEAM = 'Team ';
        $this->list->clear_0();
        $this->index = 0;
        $size = $this->list->size_0();
        $name = \JR::nul();
        while (($size < $groups)) {
            $name = $stringUtil->EMPTY_STRING;
            if (($size < \JR::alen($nameArray))) {
                $name = $nameArray->a[$size];
            } else {
                $stringMaker->delete_2(0, $stringMaker->length_0());
                $name = $stringMaker->append_1($TEAM)->appendint_1($size)->toString_0();
            }
            $this->list->add_1((new \org\allbinary\game\identification\Group())->jinit_Group_2($name, \JR::i16((\JR::i32($size + 3)))));
            $size = \JR::i32($size + 1);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GroupFactory(): void {
    \org\allbinary\game\identification\GroupFactory::jclinit();
}

