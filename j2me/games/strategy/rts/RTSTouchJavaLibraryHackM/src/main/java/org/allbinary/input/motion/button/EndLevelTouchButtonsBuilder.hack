// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class EndLevelTouchButtonsBuilder extends \org\allbinary\input\motion\button\TouchButtonsListBuilder {
    public dynamic $logUtil = null;
    public static bool $jci_EndLevelTouchButtonsBuilder = false;

    public static function jclinit(): void {
        if (self::$jci_EndLevelTouchButtonsBuilder) {
            return;
        }
        self::$jci_EndLevelTouchButtonsBuilder = true;
    }

    public function initFields_EndLevelTouchButtonsBuilder(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }

    public function jinit_EndLevelTouchButtonsBuilder_0(): this {
        $this->jinit_TouchButtonsListBuilder_0();
        $this->initFields_EndLevelTouchButtonsBuilder();
        return $this;
    }
    public function getList_0(): dynamic {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CONSTRUCTOR);
            $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $list->addAllList_1((new \org\allbinary\input\motion\button\BasicTouchButtonsBuilder())->jinit_BasicTouchButtonsBuilder_0()->getList_0());
            $list->addAllList_1((new \org\allbinary\input\motion\button\BuildingScrollTouchButtonsBuilder())->jinit_BuildingScrollTouchButtonsBuilder_0()->getList_0());
            $list->addAllList_1((new \org\allbinary\input\motion\button\UpgradeDowngradeTouchButtonsBuilder())->jinit_UpgradeDowngradeTouchButtonsBuilder_0()->getList_0());
            $this->addList_1($list);
            return $list;
        } catch (\Throwable $jxN67974) {
            $jcN67974 = \JR::caught($jxN67974);
            if (($jcN67974 is \java\lang\Exception)) {
                $e = $jcN67974;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CONSTRUCTOR, $e);
            return \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0();
            } else {
                throw $jxN67974;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_EndLevelTouchButtonsBuilder(): void {
    \org\allbinary\input\motion\button\EndLevelTouchButtonsBuilder::jclinit();
}

