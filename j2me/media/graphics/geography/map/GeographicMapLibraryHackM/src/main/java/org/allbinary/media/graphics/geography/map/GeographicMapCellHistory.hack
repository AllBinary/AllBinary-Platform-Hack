// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map;

class GeographicMapCellHistory extends \java\lang\Object_ implements \org\allbinary\graphics\font\UpdateMyFontInterface {
    public dynamic $logUtil = null;
    public dynamic $booleanFactory = null;
    public dynamic $list = null;
    public dynamic $visitedList = null;
    public dynamic $MISSED_INFO = null;
    public dynamic $animation = null;
    public dynamic $myFontProcessor = null;
    public int $totalVisited = 0;
    public int $halfWidth = 0;
    public int $fontHeight = 0;
    public int $RED = 0;
    public static bool $jci_GeographicMapCellHistory = false;
    public static dynamic $NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = null;

    public static function jclinit(): void {
        if (self::$jci_GeographicMapCellHistory) {
            return;
        }
        self::$jci_GeographicMapCellHistory = true;
        self::$NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = \JR::newArray(0, null);
    }

    public function initFields_GeographicMapCellHistory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->booleanFactory = \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0();
        $this->MISSED_INFO = 'Missed';
        $this->animation = (new \org\allbinary\animation\text\TextAnimation())->jinit_TextAnimation_2($this->MISSED_INFO, \org\allbinary\animation\AnimationBehavior::getInstance_0());
        $this->myFontProcessor = (new \org\allbinary\graphics\font\UpdateMyFontProcessor())->jinit_UpdateMyFontProcessor_1($this);
        $this->halfWidth = 0;
        $this->fontHeight = 0;
        $this->RED = \JV::intValue_0(\org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->RED);
        return $this;
    }
    public function jinit_GeographicMapCellHistory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GeographicMapCellHistory();
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->visitedList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->init_0();
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $font = $graphics->getFont_0();
        $this->fontHeight = $font->getHeight_0();
        $this->myFontProcessor = \org\allbinary\graphics\font\MyFontProcessor::getInstance_0();
    }
    public function getTotalVisited_0(): int {
        return $this->totalVisited;
    }
    public function getTotalNotVisited_0(): int {
        return \JR::i32($this->getSize_0() - $this->totalVisited);
    }
    public function getSize_0(): int {
        return $this->list->size_0();
    }
    public function trackAll_1(dynamic $list): void {
        $size = $list->size_0();
        $this->list->ensureCapacity_1($size);
        $this->visitedList->ensureCapacity_1($size);
        $geographicMapCellPosition = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $geographicMapCellPosition = $list->get_1($index);
            $this->track_1($geographicMapCellPosition);
        }
    }
    public function track_1(dynamic $geographicMapCellPosition): void {
        if ((!$this->list->contains_1($geographicMapCellPosition))) {
            $this->list->add_1($geographicMapCellPosition);
            $this->visitedList->add_1($this->booleanFactory->FALSE);
        }
    }
    public function getTracked_0(): dynamic {
        return $this->list;
    }
    public function getVisited_0(): dynamic {
        return $this->visitedList;
    }
    public function getAfterIfNotLast_1(dynamic $geographicMapCellPosition): dynamic {
        $localList = $this->list;
        $index = $localList->indexOf_1($geographicMapCellPosition);
        if (($localList->size_0() > \JR::i32($index + 1))) {
            return $localList->get_1(\JR::i32($index + 1));
        }
        return $geographicMapCellPosition;
    }
    public function getFirstUnvisited_0(): dynamic {
        $localList = $this->list;
        $localVisitedList = $this->visitedList;
        $size = $localVisitedList->size_0();
        $value = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $value = $this->visitedList->get_1($index);
            if ((\JR::same($value, $this->booleanFactory->FALSE))) {
                return $localList->get_1($index);
            }
        }
        return $localList->get_1(0);
    }
    public function getFirstUnvisitedIndex_0(): int {
        $localVisitedList = $this->visitedList;
        $size = $localVisitedList->size_0();
        $value = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $value = $this->visitedList->get_1($index);
            if ((\JR::same($value, $this->booleanFactory->FALSE))) {
                return $index;
            }
        }
        return 0;
    }
    public function getInPathButNotTracked_1(dynamic $pathList): dynamic {
        $inPathButNotTrackedList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $localList = $this->list;
        $size = $pathList->size_0();
        $geographicMapCellPosition = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $geographicMapCellPosition = $pathList->get_1($index);
            if ((!$localList->contains_1($geographicMapCellPosition))) {
                $inPathButNotTrackedList->add_1($geographicMapCellPosition);
            }
        }
        return $inPathButNotTrackedList;
    }
    public function isVisited_1(dynamic $geographicMapCellPosition): bool {
        $index = $this->list->indexOf_1($geographicMapCellPosition);
        if (($index != -1)) {
            $value = $this->visitedList->get_1($index);
            if ((\JR::same($value, $this->booleanFactory->TRUE))) {
                return true;
            }
        } else {
        }
        return false;
    }
    public function visit_1(dynamic $geographicMapCellPosition): bool {
        $index = $this->list->indexOf_1($geographicMapCellPosition);
        $value = \JR::nul();
        if (($index != -1)) {
            $value = $this->visitedList->get_1($index);
            $TRUE = $this->booleanFactory->TRUE;
            if (($value !== $TRUE)) {
                $this->visitedList->set_2($index, $TRUE);
                $this->totalVisited = \JR::i32($this->totalVisited + 1);
                return true;
            }
        } else {
        }
        return false;
    }
    public function isAllVisited_0(): bool {
        if (($this->totalVisited == \JR::i32($this->getSize_0() - 1))) {
            return true;
        } else {
            return false;
        }
    }
    public function isAllVisited2_0(): bool {
        if (($this->totalVisited == $this->getSize_0())) {
            return true;
        } else {
            return false;
        }
    }
    public function isPortionVisited_1(dynamic $basicDecimal): bool {
        $size = $this->getSize_0();
        $numberRequired = \JR::idiv((\JR::shl($size, $basicDecimal->getScaledFactor_0())), \JR::i32($basicDecimal->getUnscaled_0()));
        $numberNotVisited = \JR::i32(\JR::i32($this->getSize_0() - 1) - $this->totalVisited);
        if ((\JR::i32($size - $numberNotVisited) > $numberRequired)) {
            return true;
        } else {
            return false;
        }
    }
    public function reset_0(): void {
        $localVisitedList = $this->visitedList;
        $localFalseBoolean = $this->booleanFactory->FALSE;
        $size = $localVisitedList->size_0();
        $index = \JR::i32($size - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $localVisitedList->set_2($index, $localFalseBoolean);
        }
        $this->totalVisited = 0;
    }
    public function paintNotVisitedRelativeToPoint_3(dynamic $graphics, dynamic $tiledLayer, dynamic $point): void {
        $x = \JR::i32($point->getX_0() - $tiledLayer->getXP_0());
        $y = \JR::i32($point->getY_0() - $tiledLayer->getYP_0());
        if (($this->halfWidth == 0)) {
            $this->halfWidth = (\JR::shr($graphics->getFont_0()->stringWidth_1($this->MISSED_INFO), 1));
        }
        $height = \JR::i32(2 * $this->fontHeight);
        $this->animation->paintXY_3($graphics, \JR::i32($x + $this->halfWidth), \JR::i32($y + ($height)));
    }
    public function paintNotVisited_2(dynamic $graphics, dynamic $geographicMapInterface): void {
        try {
            $this->myFontProcessor->process_1($graphics);
            $graphics->setColor_1($this->RED);
            $localVisitedList = $this->visitedList;
            $size = $localVisitedList->size_0();
            $geographicMapCellPosition = \JR::nul();
            $isCellVisitedBoolean = \JR::nul();
            $index = $size;
            for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
                $geographicMapCellPosition = $this->list->get_1($index);
                $isCellVisitedBoolean = $localVisitedList->get_1($index);
                if ((!\JN::booleanValue_0($isCellVisitedBoolean))) {
                    $this->paintNotVisitedRelativeToPoint_3($graphics, $geographicMapInterface->getAllBinaryTiledLayer_0(), $geographicMapCellPosition->getPoint_0());
                }
            }
        } catch (\Throwable $jxN78100) {
            $jcN78100 = \JR::caught($jxN78100);
            if (($jcN78100 is \java\lang\Exception)) {
                $e = $jcN78100;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'paintNotVisited', $e);
            } else {
                throw $jxN78100;
            }
        }
    }
    public function init_0(): void {
        $this->list->clear_0();
        $this->visitedList->clear_0();
        $this->totalVisited = 0;
    }
}

<<__DynamicallyCallable>>
function jclinit_GeographicMapCellHistory(): void {
    \org\allbinary\media\graphics\geography\map\GeographicMapCellHistory::jclinit();
}

