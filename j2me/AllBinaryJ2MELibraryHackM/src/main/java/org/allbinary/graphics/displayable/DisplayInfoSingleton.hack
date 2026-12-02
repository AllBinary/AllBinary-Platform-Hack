// Generated Code Do Not Modify
namespace org\allbinary\graphics\displayable;

class DisplayInfoSingleton extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonLabels = null;
    public dynamic $commonSeps = null;
    public dynamic $commonStrings = null;
    public dynamic $ORIENTATION = null;
    public dynamic $ADJUSTING_FOR_SCALING_IN_PORTRAIT = null;
    public dynamic $ADJUSTING_FOR_SCALING_IN_LANDSCAPE = null;
    public dynamic $last = null;
    public dynamic $lastHalf = null;
    public dynamic $full = null;
    public int $top = 0;
    public int $left = 0;
    public int $xOffset = 0;
    public int $yOffset = 0;
    public num $scaleLargestTo = 0.0;
    public int $WIDTH = 0;
    public int $HEIGHT = 0;
    public int $CUSTOM_WIDTH = 0;
    public int $CUSTOM_HEIGHT = 0;
    public dynamic $scalableListener = null;
    public num $displayRatio = 0.0;
    public num $ratio = 0.0;
    public dynamic $SET_LAST_SIZE_METHOD_NAME = null;
    public dynamic $FULL_WIDTH = null;
    public dynamic $FULL_HEIGHT = null;
    public dynamic $LAST_WIDTH = null;
    public dynamic $LAST_HEIGHT = null;
    public dynamic $PORTRAIT = null;
    public dynamic $LANDSCAPE = null;
    public dynamic $displayChangeEvent = null;
    public dynamic $FIRE_METHOD_NAME = null;
    public dynamic $REASON = null;
    public dynamic $UPDATE_FROM_ORIENTATION_CHANGE = null;
    public dynamic $list = null;
    public dynamic $DISPLAY_INFO = null;
    public dynamic $FULL = null;
    public dynamic $LAST = null;
    public dynamic $LAST_HALF = null;
    public static bool $jci_DisplayInfoSingleton = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_DisplayInfoSingleton) {
            return;
        }
        self::$jci_DisplayInfoSingleton = true;
        self::$SINGLETON = (new \org\allbinary\graphics\displayable\DisplayInfoSingleton())->jinit_DisplayInfoSingleton_0();
    }

    public function initFields_DisplayInfoSingleton(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonLabels = \org\allbinary\string\CommonLabels::getInstance_0();
        $this->commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->ORIENTATION = 'ORIENTATION';
        $this->ADJUSTING_FOR_SCALING_IN_PORTRAIT = 'Adjusting for Scaling in portrait display ratio: ';
        $this->ADJUSTING_FOR_SCALING_IN_LANDSCAPE = 'Adjusting for Scaling in landscape display ratio: ';
        $this->last = \JR::newArray(4, 0);
        $this->lastHalf = \JR::newArray(4, 0);
        $this->full = \JR::newArray(4, 0);
        $this->WIDTH = 0;
        $this->HEIGHT = 1;
        $this->CUSTOM_WIDTH = 2;
        $this->CUSTOM_HEIGHT = 3;
        $this->scalableListener = (new \org\allbinary\graphics\displayable\BaseScalable())->jinit_BaseScalable_0();
        $this->ratio = \JR::f32(1.0);
        $this->SET_LAST_SIZE_METHOD_NAME = 'setLastSize';
        $this->FULL_WIDTH = ' FullWidth: ';
        $this->FULL_HEIGHT = ' FullHeight: ';
        $this->LAST_WIDTH = 'LastWidth: ';
        $this->LAST_HEIGHT = ' LastHeight: ';
        $this->PORTRAIT = 'Portrait';
        $this->LANDSCAPE = 'Landscape';
        $this->displayChangeEvent = (new \org\allbinary\graphics\displayable\event\DisplayChangeEvent())->jinit_DisplayChangeEvent_1($this);
        $this->FIRE_METHOD_NAME = 'fire';
        $this->REASON = 'reason: ';
        $this->UPDATE_FROM_ORIENTATION_CHANGE = 'Updating from Orientation Change ';
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->DISPLAY_INFO = 'Display Info: ';
        $this->FULL = 'full';
        $this->LAST = 'last';
        $this->LAST_HALF = 'lastHalf';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_DisplayInfoSingleton_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DisplayInfoSingleton();
        $size = \JR::alen($this->last);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $this->last->a[$index] = 0;
            $this->lastHalf->a[$index] = 0;
            $this->full->a[$index] = 0;
        }
        if (\org\allbinary\AndroidUtil::isAndroid_0()) {
            $this->scaleLargestTo = 640.0;
        } else {
            $this->scaleLargestTo = 1080.0;
        }
        return $this;
    }
    public function getLastHalf_0(): dynamic {
        return $this->lastHalf;
    }
    public function getLast_0(): dynamic {
        return $this->last;
    }
    public function getFull_0(): dynamic {
        return $this->full;
    }
    public function getScaleLargestTo_0(): num {
        return $this->scaleLargestTo;
    }
    public function setScaleLargestTo_1(int $scaleLargestTo): void {
        $this->scaleLargestTo = \JR::f32($scaleLargestTo);
    }
    public function setLastSize_3(int $aLastWidth, int $aLastHeight, dynamic $reason): void {
        if ((($this->full->a[$this->WIDTH] != $aLastWidth) || ($this->full->a[$this->HEIGHT] != $aLastHeight))) {
            $this->setLastSizeForce_3($aLastWidth, $aLastHeight, $reason);
        }
    }
    public function setLastSizeForce_3(int $aLastWidth, int $aLastHeight, dynamic $reason): void {
        $stringMaker = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $this->logUtil->putF_3($stringMaker->append_1(\org\allbinary\string\CommonLabels::getInstance_0()->START_LABEL)->append_1($reason)->toString_0(), $this, $this->SET_LAST_SIZE_METHOD_NAME);
        $aFullWidth = $aLastWidth;
        $aFullHeight = $aLastHeight;
        $stringMaker->delete_2(0, $stringMaker->length_0());
        $this->logUtil->putF_3($stringMaker->append_1($this->FULL_WIDTH)->appendint_1($aFullWidth)->append_1($this->FULL_HEIGHT)->appendint_1($aFullHeight)->append_1($this->toString_0())->toString_0(), $this, $this->SET_LAST_SIZE_METHOD_NAME);
        $operatingSystemInterface = \org\allbinary\logic\system\os\OperatingSystemFactory::getInstance_0()->getOperatingSystemInstance_0();
        if ($operatingSystemInterface->isOverScan_0()) {
            $aLastWidth = \JR::idiv(\JR::i32($aLastWidth * $operatingSystemInterface->getOverScanXPercent_0()), 100);
            $aLastHeight = \JR::idiv(\JR::i32($aLastHeight * $operatingSystemInterface->getOverScanYPercent_0()), 100);
        }
        if ($operatingSystemInterface->isScalable_0()) {
            if ($this->isPortraitWH_2($aLastWidth, $aLastHeight)) {
                if ((\JR::f32($aLastHeight) > $this->scaleLargestTo)) {
                    $this->displayRatio = \JR::f32(\JR::ddiv($this->scaleLargestTo, \JR::f32($aLastHeight)));
                    $this->ratio = \JR::f32(\JR::ddiv(\JR::f32($aLastHeight), $this->scaleLargestTo));
                    $stringMaker->delete_2(0, $stringMaker->length_0());
                    $this->logUtil->putF_3($stringMaker->append_1($this->ADJUSTING_FOR_SCALING_IN_PORTRAIT)->appendfloat_1($this->displayRatio)->toString_0(), $this, $this->SET_LAST_SIZE_METHOD_NAME);
                    $aLastWidth = \JR::d2i((\JR::f32(\JR::f32($aLastWidth) * $this->displayRatio)));
                    $aLastHeight = \JR::d2i((\JR::f32(\JR::f32($aLastHeight) * $this->displayRatio)));
                    $this->scalableListener->scale_1($this->ratio);
                } else {
                    $this->ratio = \JR::f32(1.0);
                    $this->scalableListener->scale_1($this->ratio);
                }
            } else {
                if ((\JR::f32($aLastWidth) > $this->scaleLargestTo)) {
                    $this->displayRatio = \JR::f32(\JR::ddiv($this->scaleLargestTo, \JR::f32($aLastWidth)));
                    $this->ratio = \JR::f32(\JR::ddiv(\JR::f32($aLastWidth), $this->scaleLargestTo));
                    $stringMaker->delete_2(0, $stringMaker->length_0());
                    $this->logUtil->putF_3($stringMaker->append_1($this->ADJUSTING_FOR_SCALING_IN_LANDSCAPE)->appendfloat_1($this->displayRatio)->toString_0(), $this, $this->SET_LAST_SIZE_METHOD_NAME);
                    $aLastWidth = \JR::d2i((\JR::f32(\JR::f32($aLastWidth) * $this->displayRatio)));
                    $aLastHeight = \JR::d2i((\JR::f32(\JR::f32($aLastHeight) * $this->displayRatio)));
                    $this->scalableListener->scale_1($this->ratio);
                } else {
                    $this->ratio = \JR::f32(1.0);
                    $this->scalableListener->scale_1($this->ratio);
                }
            }
        }
        $stringMaker->delete_2(0, $stringMaker->length_0());
        $this->logUtil->putF_3($stringMaker->append_1($this->LAST_WIDTH)->appendint_1($aLastWidth)->append_1($this->LAST_HEIGHT)->appendint_1($aLastHeight)->toString_0(), $this, $this->SET_LAST_SIZE_METHOD_NAME);
        $this->xOffset = \JR::i32($aFullWidth - $aLastWidth);
        $this->yOffset = \JR::i32($aFullHeight - $aLastHeight);
        $this->left = $this->scalableListener->getLeft_1($this->xOffset);
        $this->top = $this->scalableListener->getTop_1($this->yOffset);
        $this->full->a[$this->WIDTH] = $aFullWidth;
        $this->full->a[$this->HEIGHT] = $aFullHeight;
        $this->last->a[$this->WIDTH] = $aLastWidth;
        $this->lastHalf->a[$this->WIDTH] = (\JR::shr($this->last->a[$this->WIDTH], 1));
        $this->last->a[$this->HEIGHT] = $aLastHeight;
        $this->lastHalf->a[$this->HEIGHT] = (\JR::shr($this->last->a[$this->HEIGHT], 1));
        \org\allbinary\graphics\threed\SWTJOGLProcessor::getInstance_0()->setCustom_3($aLastWidth, $aLastHeight, $this->ratio);
        $this->add_1($this->SET_LAST_SIZE_METHOD_NAME);
    }
    public function isPortraitWH_2(int $lastWidth, int $lastHeight): bool {
        if (($lastHeight > $lastWidth)) {
            return true;
        } else {
            return false;
        }
    }
    public function isPortrait_0(): bool {
        return $this->isPortraitWH_2($this->last->a[$this->WIDTH], $this->last->a[$this->HEIGHT]);
    }
    public function add_1(dynamic $reason): void {
        $stringMaker = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $this->logUtil->putF_3($stringMaker->append_1($this->REASON)->append_1($reason)->toString_0(), $this, $this->FIRE_METHOD_NAME);
        $stringMaker->delete_2(0, $stringMaker->length_0());
        $this->logUtil->putF_3($this->toStringAppend_1($stringMaker), $this, $this->FIRE_METHOD_NAME);
        $this->list->add_1($reason);
    }
    public function process_0(): void {
        try {
            if (($this->list->size_0() > 0)) {
                $this->processForced_0();
            }
            $this->list->clear_0();
        } catch (\Throwable $jxN83363) {
            $jcN83363 = \JR::caught($jxN83363);
            if (($jcN83363 is \java\lang\Exception)) {
                $e = $jcN83363;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this, $this->FIRE_METHOD_NAME, $e);
            } else {
                throw $jxN83363;
            }
        }
    }
    public function processForced_0(): void {
        try {
            $swtJOGLProcessor = \org\allbinary\graphics\threed\SWTJOGLProcessor::getInstance_0();
            $swtJOGLProcessor->clear_0();
            \org\allbinary\graphics\displayable\event\DisplayChangeEventHandler::getInstance_0()->fireEvent_1($this->displayChangeEvent);
            \org\allbinary\graphics\displayable\event\LastDisplayChangeEventHandler::getInstance_0()->fireEvent_1($this->displayChangeEvent);
            $swtJOGLProcessor->onSurfaceChanged_0();
        } catch (\Throwable $jxN83572) {
            $jcN83572 = \JR::caught($jxN83572);
            if (($jcN83572 is \java\lang\Exception)) {
                $e = $jcN83572;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->commonStrings->EXCEPTION, $this, $this->FIRE_METHOD_NAME, $e);
            } else {
                throw $jxN83572;
            }
        }
    }
    public function update_2(dynamic $displayable, dynamic $reason): void {
        $aLastWidth = $displayable->getWidth_0();
        $aLastHeight = $displayable->getHeight_0();
        $aFullWidth = $aLastWidth;
        $aFullHeight = $aLastHeight;
        $stringMaker = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $this->logUtil->putF_3($stringMaker->append_1(\org\allbinary\string\CommonLabels::getInstance_0()->START_LABEL)->append_1($reason)->append_1($this->LAST_WIDTH)->appendint_1($aLastWidth)->append_1($this->LAST_HEIGHT)->appendint_1($aLastHeight)->append_1($this->commonSeps->SPACE)->append_1($this->toString_0())->toString_0(), $this, $this->commonStrings->UPDATE);
        if ((($aLastWidth > 0) && ($aLastHeight > 0))) {
            $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
            $openGLFeatureFactory = \org\allbinary\graphics\opengles\OpenGLFeatureFactory::getInstance_0();
            if ((((!$features->isDefault_1($openGLFeatureFactory->OPENGL)) || ($this->last->a[$this->WIDTH] != $aLastWidth)) || ($this->last->a[$this->HEIGHT] != $aLastHeight))) {
                $stringMaker->delete_2(0, $stringMaker->length_0());
                $this->logUtil->putF_3($stringMaker->append_1($this->UPDATE_FROM_ORIENTATION_CHANGE)->toString_0(), $this, $this->commonStrings->UPDATE);
                $operatingSystemInterface = \org\allbinary\logic\system\os\OperatingSystemFactory::getInstance_0()->getOperatingSystemInstance_0();
                if ($operatingSystemInterface->isOverScan_0()) {
                    $aLastWidth = \JR::idiv(\JR::i32($aLastWidth * $operatingSystemInterface->getOverScanXPercent_0()), 100);
                    $aLastHeight = \JR::idiv(\JR::i32($aLastHeight * $operatingSystemInterface->getOverScanYPercent_0()), 100);
                }
                if ($operatingSystemInterface->isScalable_0()) {
                    if ($this->isPortraitWH_2($aLastWidth, $aLastHeight)) {
                        if ((\JR::f32($aLastHeight) > $this->scaleLargestTo)) {
                            $this->displayRatio = \JR::f32(\JR::ddiv($this->scaleLargestTo, \JR::f32($aLastHeight)));
                            $this->ratio = \JR::f32(\JR::ddiv(\JR::f32($aLastHeight), $this->scaleLargestTo));
                            $stringMaker->delete_2(0, $stringMaker->length_0());
                            $this->logUtil->putF_3($stringMaker->append_1($this->ADJUSTING_FOR_SCALING_IN_PORTRAIT)->appendfloat_1($this->displayRatio)->toString_0(), $this, $this->commonStrings->UPDATE);
                            $aLastWidth = \JR::d2i((\JR::f32(\JR::f32($aLastWidth) * $this->displayRatio)));
                            $aLastHeight = \JR::d2i((\JR::f32(\JR::f32($aLastHeight) * $this->displayRatio)));
                            $this->scalableListener->scale_1($this->ratio);
                        } else {
                            $this->ratio = \JR::f32(1.0);
                            $this->scalableListener->scale_1($this->ratio);
                        }
                    } else {
                        if ((\JR::f32($aLastWidth) > $this->scaleLargestTo)) {
                            $this->displayRatio = \JR::f32(\JR::ddiv($this->scaleLargestTo, \JR::f32($aLastWidth)));
                            $this->ratio = \JR::f32(\JR::ddiv(\JR::f32($aLastWidth), $this->scaleLargestTo));
                            $stringMaker->delete_2(0, $stringMaker->length_0());
                            $this->logUtil->putF_3($stringMaker->append_1($this->ADJUSTING_FOR_SCALING_IN_LANDSCAPE)->appendfloat_1($this->displayRatio)->toString_0(), $this, $this->commonStrings->UPDATE);
                            $aLastWidth = \JR::d2i((\JR::f32(\JR::f32($aLastWidth) * $this->displayRatio)));
                            $aLastHeight = \JR::d2i((\JR::f32(\JR::f32($aLastHeight) * $this->displayRatio)));
                            $this->scalableListener->scale_1($this->ratio);
                        } else {
                            $this->ratio = \JR::f32(1.0);
                            $this->scalableListener->scale_1($this->ratio);
                        }
                    }
                }
                $stringMaker->delete_2(0, $stringMaker->length_0());
                $this->logUtil->putF_3($stringMaker->append_1($this->UPDATE_FROM_ORIENTATION_CHANGE)->append_1($this->LAST_WIDTH)->appendint_1($aLastWidth)->append_1($this->LAST_HEIGHT)->appendint_1($aLastHeight)->toString_0(), $this, $this->commonStrings->UPDATE);
                $this->xOffset = \JR::i32($aFullWidth - $aLastWidth);
                $this->yOffset = \JR::i32($aFullHeight - $aLastHeight);
                $this->left = $this->scalableListener->getLeft_1($this->xOffset);
                $this->top = $this->scalableListener->getTop_1($this->yOffset);
                $this->full->a[$this->WIDTH] = $aFullWidth;
                $this->full->a[$this->HEIGHT] = $aFullHeight;
                $this->last->a[$this->WIDTH] = $aLastWidth;
                $this->lastHalf->a[$this->WIDTH] = (\JR::shr($this->last->a[$this->WIDTH], 1));
                $this->last->a[$this->HEIGHT] = $aLastHeight;
                $this->lastHalf->a[$this->HEIGHT] = (\JR::shr($this->last->a[$this->HEIGHT], 1));
                \org\allbinary\graphics\threed\SWTJOGLProcessor::getInstance_0()->setCustom_3($aLastWidth, $aLastHeight, $this->ratio);
                $this->add_1($this->commonStrings->UPDATE);
            }
        }
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        return $this->toStringAppend_1($stringBuffer);
    }
    public function toStringAppend_1(dynamic $stringBuffer): dynamic {
        $stringBuffer->append_1($this->DISPLAY_INFO);
        $stringBuffer->append_1($this->FULL);
        $stringBuffer->append_1($this->commonLabels->WIDTH_LABEL);
        $stringBuffer->appendint_1($this->full->a[$this->WIDTH]);
        $stringBuffer->append_1($this->commonSeps->SPACE);
        $stringBuffer->append_1($this->FULL);
        $stringBuffer->append_1($this->commonLabels->HEIGHT_LABEL);
        $stringBuffer->appendint_1($this->full->a[$this->HEIGHT]);
        $stringBuffer->append_1($this->commonSeps->SPACE);
        $stringBuffer->append_1($this->LAST);
        $stringBuffer->append_1($this->commonLabels->WIDTH_LABEL);
        $stringBuffer->appendint_1($this->last->a[$this->WIDTH]);
        $stringBuffer->append_1($this->commonSeps->SPACE);
        $stringBuffer->append_1($this->LAST);
        $stringBuffer->append_1($this->commonLabels->HEIGHT_LABEL);
        $stringBuffer->appendint_1($this->last->a[$this->HEIGHT]);
        $stringBuffer->append_1($this->commonSeps->SPACE);
        $stringBuffer->append_1($this->LAST_HALF);
        $stringBuffer->append_1($this->commonLabels->WIDTH_LABEL);
        $stringBuffer->appendint_1($this->lastHalf->a[$this->WIDTH]);
        $stringBuffer->append_1($this->commonSeps->SPACE);
        $stringBuffer->append_1($this->LAST_HALF);
        $stringBuffer->append_1($this->commonLabels->HEIGHT_LABEL);
        $stringBuffer->appendint_1($this->lastHalf->a[$this->HEIGHT]);
        $stringBuffer->append_1($this->commonSeps->SPACE);
        $stringBuffer->append_1(($this->isPortrait_0() ? $this->PORTRAIT : $this->LANDSCAPE));
        return $stringBuffer->toString_0();
    }
    public function getTop_0(): int {
        return $this->top;
    }
    public function getLeft_0(): int {
        return $this->left;
    }
    public function getLastWidth_0(): int {
        return $this->last->a[$this->WIDTH];
    }
    public function getLastHeight_0(): int {
        return $this->last->a[$this->HEIGHT];
    }
    public function getLastHalfWidth_0(): int {
        return $this->lastHalf->a[$this->WIDTH];
    }
    public function getLastHalfHeight_0(): int {
        return $this->lastHalf->a[$this->HEIGHT];
    }
    public function getCustomLastWidth_0(): int {
        return $this->last->a[$this->CUSTOM_WIDTH];
    }
    public function getCustomLastHeight_0(): int {
        return $this->last->a[$this->CUSTOM_HEIGHT];
    }
    public function getRawLastWidth_0(): int {
        return $this->last->a[$this->WIDTH];
    }
    public function getRawLastHeight_0(): int {
        return $this->last->a[$this->HEIGHT];
    }
    public function setCustom_2(int $width, int $height): void {
        $this->last->a[$this->CUSTOM_WIDTH] = $width;
        $this->lastHalf->a[$this->CUSTOM_WIDTH] = (\JR::shr($this->last->a[$this->CUSTOM_WIDTH], 1));
        $this->last->a[$this->CUSTOM_HEIGHT] = $height;
        $this->lastHalf->a[$this->CUSTOM_HEIGHT] = (\JR::shr($this->last->a[$this->CUSTOM_HEIGHT], 1));
    }
    public function setScalableListener_1(dynamic $scalableListener): void {
        $this->scalableListener = $scalableListener;
    }
    public function getScalableListener_0(): dynamic {
        return $this->scalableListener;
    }
    public function getRatio_0(): num {
        return $this->ratio;
    }
    public function getDisplayRatio_0(): num {
        return $this->displayRatio;
    }
    public function setOffset_2(int $left, int $top): void {
        $this->left = $left;
    }
    public function getxOffset_0(): int {
        return $this->xOffset;
    }
    public function getyOffset_0(): int {
        return $this->yOffset;
    }
}

<<__DynamicallyCallable>>
function jclinit_DisplayInfoSingleton(): void {
    \org\allbinary\graphics\displayable\DisplayInfoSingleton::jclinit();
}

