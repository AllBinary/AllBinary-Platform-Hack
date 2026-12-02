// Generated Code Do Not Modify
namespace org\allbinary\graphics\form\item;

class CommandTextItemArrayFactory extends \java\lang\Object_ {
    public dynamic $list = null;
    public dynamic $visitorInterface = null;
    public static bool $jci_CommandTextItemArrayFactory = false;

    public static function jclinit(): void {
        if (self::$jci_CommandTextItemArrayFactory) {
            return;
        }
        self::$jci_CommandTextItemArrayFactory = true;
    }

    public function initFields_CommandTextItemArrayFactory(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_CommandTextItemArrayFactory_1(dynamic $visitorInterface): this {
        $this->jinit_Object_0();
        $this->initFields_CommandTextItemArrayFactory();
        $this->visitorInterface = $visitorInterface;
        return $this;
    }
    public function getInstance_3(dynamic $vector, dynamic $backgroundBasicColor, dynamic $foregroundBasicColor): dynamic {
        $vectorUtil = \org\allbinary\logic\VectorUtil::getInstance_0();
        $size = $vectorUtil->getSize_1($vector);
        $this->list->clear_0();
        $textItem = \JR::nul();
        $priorityLimit = 7;
        $displayInfo = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $isLargeEnoughDisplayForBigMenu = ((($displayInfo->isPortrait_0() && ($displayInfo->getLastHeight_0() >= \org\allbinary\graphics\form\ScreenInfo::getInstance_0()->MEDIUM_WIDTH))) || (((!$displayInfo->isPortrait_0()) && ($displayInfo->getLastWidth_0() >= \org\allbinary\graphics\form\ScreenInfo::getInstance_0()->MEDIUM_WIDTH))));
        if (((!$isLargeEnoughDisplayForBigMenu) && ($size > 3))) {
            $priorityLimit = 3;
        }
        $command = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $command = $vectorUtil->elementAt_2($vector, $index);
            if (($command->getPriority_0() < $priorityLimit)) {
                $aBoolean = $this->visitorInterface->visit_1($command);
                if (\JN::booleanValue_0($aBoolean)) {
                    $textItem = (new \org\allbinary\graphics\form\item\CommandTextItem())->jinit_CommandTextItem_5($command, \javax\microedition\lcdui\ImageItem::$LAYOUT_DEFAULT, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, $backgroundBasicColor, $foregroundBasicColor);
                    $this->list->add_1($textItem);
                }
            }
        }
        $textItemArray = \JR::newArray($this->list->size_0(), null);
        $size2 = \JR::alen($textItemArray);
        $index = 0;
        for (; ($index < $size2); $index = \JR::i32($index + 1)) {
            $textItemArray->a[$index] = $this->list->objectArray->a[$index];
        }
        return $textItemArray;
    }
}

<<__DynamicallyCallable>>
function jclinit_CommandTextItemArrayFactory(): void {
    \org\allbinary\graphics\form\item\CommandTextItemArrayFactory::jclinit();
}

