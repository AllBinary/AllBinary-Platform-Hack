// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class CommandCurrentSelectionForm extends \org\allbinary\graphics\form\ScrollCurrentSelectionForm implements \org\allbinary\graphics\font\UpdateMyFontInterface {
    public dynamic $selectedAnimationArray = null;
    public dynamic $unSelectedAnimationArray = null;
    public static bool $jci_CommandCurrentSelectionForm = false;
    public static int $BUTTON_GAP = 3;

    public static function jclinit(): void {
        if (self::$jci_CommandCurrentSelectionForm) {
            return;
        }
        self::$jci_CommandCurrentSelectionForm = true;
    }

    public function initFields_CommandCurrentSelectionForm(): this {
        $this->selectedAnimationArray = \JR::newArray(16, null);
        $this->unSelectedAnimationArray = \JR::newArray(16, null);
        return $this;
    }
    public function centeredLeft_1(int $width): int {
        return \JR::idiv((\JR::i32($this->rectangle->getMaxX_0() - $width)), 2);
    }
    public function getXVerticalForm_4(int $index, dynamic $item, int $dx, int $dy): int {
        $buttonWidth = \JR::arith('MINUS', \JR::arith('PLUS', $item->getMinimumWidth_0(), $this->border), self::$BUTTON_GAP);
        return \JR::arith('PLUS', \JR::arith('PLUS', \JR::i32($this->centeredLeft_1($buttonWidth) - $dx), $this->halfBorder), self::$BUTTON_GAP);
    }
    public function getSelectedIndexForPointVerticalDx_4(int $index, dynamic $item, int $dx, int $dy): int {
        return $this->centeredLeft_1(\JR::arith('PLUS', $item->getMinimumWidth_0(), $this->border));
    }
    public function jinit_CommandCurrentSelectionForm_6(dynamic $title, dynamic $items, int $border, bool $moveForSmallScreen, dynamic $backgroundBasicColor, dynamic $foregroundBasicColor): this {
        $this->jinit_ScrollCurrentSelectionForm_8($title, $items, \org\allbinary\graphics\form\ItemPaintableFactory::getInstance_0(), $border, -3, $moveForSmallScreen, $backgroundBasicColor, $foregroundBasicColor);
        $this->initFields_CommandCurrentSelectionForm();
        $this->initAnimations_0();
        $this->addAll_1($items);
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $this->updateAll_2($graphics, $this->getAllitems_0());
        parent::updateMeasurement_1($graphics);
    }
    public function initAnimations_0(): void {
        $nullAnimation = \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->getInstance_1(0);
        $index = \JR::alen($this->selectedAnimationArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $this->selectedAnimationArray->a[$index] = $nullAnimation;
        }
        $index = \JR::alen($this->unSelectedAnimationArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $this->unSelectedAnimationArray->a[$index] = $nullAnimation;
        }
    }
    public function addAll_1(dynamic $items): void {
        $index = \JR::alen($items);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $this->addAt_2($index, $items->a[$index]);
        }
    }
    public function addAt_2(int $index, dynamic $item): void {
        $basicColorFactory = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0();
        $buttonColor = $basicColorFactory->TRANSPARENT_GREY;
        $selectedButtonColor = $basicColorFactory->TRANSPARENT_RED;
        $width = $item->getMinimumWidth_0();
        $height = $item->getMinimumHeight_0();
        $adjustedBorder = self::$BUTTON_GAP;
        $offset = (-(\JR::arith('PLUS', $this->halfBorder, $adjustedBorder)));
        $rectWidth = \JR::arith('MINUS', \JR::arith('PLUS', $width, $this->border), $adjustedBorder);
        $rectHeight = \JR::arith('MINUS', \JR::arith('PLUS', $height, $this->border), $adjustedBorder);
        if ((\org\allbinary\J2MEUtil::isJ2ME_0() || \org\allbinary\J2MEUtil::isHTML_0())) {
            $this->selectedAnimationArray->a[$index] = (new \org\allbinary\animation\vector\RectangleAdjustedAnimation())->jinit_RectangleAdjustedAnimation_5($rectWidth, $rectHeight, $offset, $offset, $selectedButtonColor);
        } else {
            $this->selectedAnimationArray->a[$index] = (new \org\allbinary\animation\vector\RectangleFilledAdjustedAnimation())->jinit_RectangleFilledAdjustedAnimation_5($rectWidth, $rectHeight, $offset, $offset, $selectedButtonColor);
        }
        $adjustedBorder = 4;
        if ((\org\allbinary\J2MEUtil::isJ2ME_0() || \org\allbinary\J2MEUtil::isHTML_0())) {
            $this->unSelectedAnimationArray->a[$index] = (new \org\allbinary\animation\vector\RectangleAdjustedAnimation())->jinit_RectangleAdjustedAnimation_5($rectWidth, $rectHeight, $offset, $offset, $buttonColor);
        } else {
            $this->unSelectedAnimationArray->a[$index] = (new \org\allbinary\animation\vector\RectangleFilledAdjustedAnimation())->jinit_RectangleFilledAdjustedAnimation_5($rectWidth, $rectHeight, $offset, $offset, $buttonColor);
        }
    }
    public function updateAll_2(dynamic $graphics, dynamic $items): void {
        $index = \JR::alen($items);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $items->a[$index]->preMeasurement_1($graphics);
            $this->updateAt_2($index, $items->a[$index]);
        }
    }
    public function updateAt_2(int $index, dynamic $item): void {
        $basicColorFactory = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0();
        $buttonColor = $basicColorFactory->TRANSPARENT_GREY;
        $selectedButtonColor = $basicColorFactory->TRANSPARENT_RED;
        $width = $item->getMinimumWidth_0();
        $height = $item->getMinimumHeight_0();
        $adjustedBorder = self::$BUTTON_GAP;
        $offset = (-(\JR::arith('PLUS', $this->halfBorder, $adjustedBorder)));
        $rectWidth = \JR::arith('MINUS', \JR::arith('PLUS', $width, $this->border), $adjustedBorder);
        $rectHeight = \JR::arith('MINUS', \JR::arith('PLUS', $height, $this->border), $adjustedBorder);
        if ((\org\allbinary\J2MEUtil::isJ2ME_0() || \org\allbinary\J2MEUtil::isHTML_0())) {
            $rectangleAdjustedAnimation = $this->selectedAnimationArray->a[$index];
            $rectangleAdjustedAnimation->setWidth_1($rectWidth);
            $rectangleAdjustedAnimation->setHeight_1($rectHeight);
            $rectangleAdjustedAnimation->setOffsetX_1($offset);
            $rectangleAdjustedAnimation->setOffsetY_1($offset);
            $rectangleAdjustedAnimation->setBasicColorP_1($selectedButtonColor);
        } else {
            $rectangleAdjustedAnimation = $this->selectedAnimationArray->a[$index];
            $rectangleAdjustedAnimation->setWidth_1($rectWidth);
            $rectangleAdjustedAnimation->setHeight_1($rectHeight);
            $rectangleAdjustedAnimation->setOffsetX_1($offset);
            $rectangleAdjustedAnimation->setOffsetY_1($offset);
            $rectangleAdjustedAnimation->setBasicColorP_1($selectedButtonColor);
        }
        $adjustedBorder = 4;
        if ((\org\allbinary\J2MEUtil::isJ2ME_0() || \org\allbinary\J2MEUtil::isHTML_0())) {
            $rectangleAdjustedAnimation = $this->unSelectedAnimationArray->a[$index];
            $rectangleAdjustedAnimation->setWidth_1($rectWidth);
            $rectangleAdjustedAnimation->setHeight_1($rectHeight);
            $rectangleAdjustedAnimation->setOffsetX_1($offset);
            $rectangleAdjustedAnimation->setOffsetY_1($offset);
            $rectangleAdjustedAnimation->setBasicColorP_1($buttonColor);
        } else {
            $rectangleAdjustedAnimation = $this->unSelectedAnimationArray->a[$index];
            $rectangleAdjustedAnimation->setWidth_1($rectWidth);
            $rectangleAdjustedAnimation->setHeight_1($rectHeight);
            $rectangleAdjustedAnimation->setOffsetX_1($offset);
            $rectangleAdjustedAnimation->setOffsetY_1($offset);
            $rectangleAdjustedAnimation->setBasicColorP_1($buttonColor);
        }
    }
    public function getSelectedCommand_0(): dynamic {
        $index = parent::getSelectedIndex_0();
        $commandTextItem = $this->get_1($index);
        return $commandTextItem->getCommand_0();
    }
    public function append_1(dynamic $item): int {
        $result = parent::append_1($item);
        $this->addAt_2($result, $item);
        return $result;
    }
    public function delete_1(int $itemNum): void {
        parent::delete_1($itemNum);
    }
    public function deleteAll_0(): void {
        $this->initAnimations_0();
        parent::deleteAll_0();
    }
    public function insert_2(int $itemNum, dynamic $item): void {
        parent::insert_2($itemNum, $item);
    }
    public function set_2(int $itemNum, dynamic $item): void {
        parent::set_2($itemNum, $item);
    }
    public function paint_1(dynamic $graphics): void {
        $this->myFontProcessor->process_1($graphics);
        parent::paint_1($graphics);
    }
    public function paintItem_5(dynamic $graphics, int $index, dynamic $item, int $x, int $y): int {
        $this->selectedAnimationArray->a[$index]->paintXY_3($graphics, $x, $y);
        return parent::paintItem_5($graphics, $index, $item, $x, $y);
    }
    public function paintUnselectedItem_5(dynamic $graphics, int $index, dynamic $item, int $x, int $y): int {
        $this->unSelectedAnimationArray->a[$index]->paintXY_3($graphics, $x, $y);
        return parent::paintUnselectedItem_5($graphics, $index, $item, $x, $y);
    }
}

<<__DynamicallyCallable>>
function jclinit_CommandCurrentSelectionForm(): void {
    \org\allbinary\graphics\form\CommandCurrentSelectionForm::jclinit();
}

