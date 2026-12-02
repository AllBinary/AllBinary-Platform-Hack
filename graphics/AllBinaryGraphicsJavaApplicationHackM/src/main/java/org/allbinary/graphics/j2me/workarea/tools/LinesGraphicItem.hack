// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me\workarea\tools;

class LinesGraphicItem extends \java\lang\Object_ implements \org\allbinary\graphics\j2me\workarea\tools\GraphicItemInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $gameInputStrings = null;
    public dynamic $treeNode = null;
    public dynamic $pointTreeNodeVector = null;
    public dynamic $currentMousePoint = null;
    public dynamic $fulcrumPoint = null;
    public bool $active = false;
    public num $theta = 0.0;
    public dynamic $color = null;
    public dynamic $points = null;
    public static bool $jci_LinesGraphicItem = false;
    public static dynamic $RECT = 'rect';
    public static dynamic $ARC = 'arc';
    public static dynamic $STRING = 'string';
    public static dynamic $CHAR = 'char';
    public static dynamic $IMAGE = 'image';
    public static int $item = 0;
    public static dynamic $NAME = 'Line Tool';

    public static function jclinit(): void {
        if (self::$jci_LinesGraphicItem) {
            return;
        }
        self::$jci_LinesGraphicItem = true;
    }

    public function initFields_LinesGraphicItem(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->gameInputStrings = \org\allbinary\game\input\GameInputStrings::getInstance_0();
        $this->active = false;
        $this->theta = 0.0;
        $this->color = (new \org\allbinary\graphics\j2me\workarea\tools\Color())->jinit_Color_1(\JV::intValue_0(\org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE));
        return $this;
    }
    public function jinit_LinesGraphicItem_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LinesGraphicItem();
        $this->points = (new \org\allbinary\graphics\j2me\workarea\tools\Points())->jinit_Points_0();
        try {
            $this->init_0();
            $this->active = true;
        } catch (\Throwable $jxN77276) {
            $jcN77276 = \JR::caught($jxN77276);
            if (($jcN77276 is \java\lang\Exception)) {
                $e = $jcN77276;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CONSTRUCTOR, $e);
            } else {
                throw $jxN77276;
            }
        }
        return $this;
    }
    public function jinit_LinesGraphicItem_1(dynamic $linesNode): this {
        $this->jinit_Object_0();
        $this->initFields_LinesGraphicItem();
        $this->points = (new \org\allbinary\graphics\j2me\workarea\tools\Points())->jinit_Points_0();
        $this->init_0();
        $this->active = false;
        $lineNodes = \org\allbinary\dom\DomHelper::getInstance_0()->getWithoutTextNodes_1($linesNode->getChildNodes_0());
        $numberOfLines = $lineNodes->size_0();
        $index = 0;
        for (; ($index < $numberOfLines); $index = \JR::i32($index + 1)) {
            $lineNode = $lineNodes->get_1($index);
            $pointNodes = \org\allbinary\dom\DomHelper::getInstance_0()->getWithoutTextNodes_1($lineNode->getChildNodes_0());
            $pointOneNode = \org\allbinary\dom\DomHelper::getInstance_0()->searchNodeList_2(\org\allbinary\graphics\j2me\workarea\tools\PointsDomUtil::getInstance_0()->POINTONE, $pointNodes);
            $this->addPoint_1($pointOneNode->getChildNodes_0());
            if (($index == \JR::i32($numberOfLines - 1))) {
                $pointTwoNode = \org\allbinary\dom\DomHelper::getInstance_0()->searchNodeList_2(\org\allbinary\graphics\j2me\workarea\tools\PointsDomUtil::getInstance_0()->POINTTWO, $pointNodes);
                $this->addPoint_1($pointTwoNode->getChildNodes_0());
            }
        }
        if (($numberOfLines == 0)) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Lines node does not contain a line'));
        }
        return $this;
    }
    public function init_0(): void {
        $this->treeNode = (new \javax\swing\tree\DefaultMutableTreeNode())->jinit_DefaultMutableTreeNode_1((\JR::s(\org\allbinary\graphics\j2me\workarea\tools\PointsDomUtil::getInstance_0()->LINES) . (self::$item)));
        self::$item = \JR::i32(self::$item + 1);
        $this->points->init_0();
        $this->pointTreeNodeVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->fulcrumPoint = \org\allbinary\graphics\PointFactory::getInstance_0()->createXY_2(0, 0);
    }
    public function translate_2(int $x, int $y): void {
        \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatus_1(('Translating: ' . \JR::str($this->points->getPoints_0())));
        $basicGraphicsPipeline = (new \org\allbinary\graphics\pipeline\BasicGraphicsPipeline())->jinit_BasicGraphicsPipeline_1($this->points->getPoints_0());
        $basicGraphicsPipeline->translate_2($x, $y);
        $this->points = (new \org\allbinary\graphics\j2me\workarea\tools\Points())->jinit_Points_0();
        $this->points->addPoints_1($basicGraphicsPipeline->getMatrix_0());
    }
    public function setRotate_1(num $theta): void {
        while (($theta > (2.0 * \java\lang\Math::$PI))) {
            $theta = ($theta - (2.0 * \java\lang\Math::$PI));
        }
        while (($theta < 0.0)) {
            $theta = ($theta + (2.0 * \java\lang\Math::$PI));
        }
        $this->theta = $theta;
    }
    public function addRotate_1(num $theta): void {
        $this->setRotate_1(($this->theta + $theta));
    }
    public function setAngle_1(num $angle): void {
        $this->setRotate_1(\java\lang\Math::toRadians_1($angle));
    }
    public function addAngle_1(num $angle): void {
        $this->setRotate_1(($this->theta + \java\lang\Math::toRadians_1($angle)));
    }
    public function getTreeNode_0(): dynamic {
        return $this->treeNode;
    }
    public function getName_0(): dynamic {
        return self::$NAME;
    }
    public static function getStaticName_0(): dynamic {
        return self::$NAME;
    }
    public function addPoint_1_NodeList(dynamic $pointNodes): void {
        $list = \org\allbinary\dom\DomHelper::getInstance_0()->getWithoutTextNodes_1($pointNodes);
        $xNode = \org\allbinary\dom\DomHelper::getInstance_0()->searchNodeList_2(\org\allbinary\math\PositionStrings::getInstance_0()->X, $list);
        $xTextNode = $xNode->getFirstChild_0();
        $xInteger = \JR::box('Integer', $xTextNode->getNodeValue_0());
        $yNode = \org\allbinary\dom\DomHelper::getInstance_0()->searchNodeList_2(\org\allbinary\math\PositionStrings::getInstance_0()->Y, $list);
        $yTextNode = $yNode->getFirstChild_0();
        $yInteger = \JR::box('Integer', $yTextNode->getNodeValue_0());
        $point = \org\allbinary\graphics\PointFactory::getInstance_0()->createXY_2(\JN::intValue_0($xInteger), \JN::intValue_0($yInteger));
        $this->addPoint_1($point);
    }
    public function addPoint_1_GPoint(dynamic $point): void {
        $this->points->getPoints_0()->add_1($point);
        $this->logUtil->putF_3($point->toString_0(), $this, 'addPoint');
        $this->pointTreeNodeVector->add_1((new \javax\swing\tree\DefaultMutableTreeNode())->jinit_DefaultMutableTreeNode_1($point->toString_0()));
        $this->treeNode->add_1($this->pointTreeNodeVector->get_1(\JR::i32($this->pointTreeNodeVector->size_0() - 1)));
    }
    public function removePoint_0(): dynamic {
        $point = \JR::nul();
        if (($this->points->getSize_0() > 0)) {
            $lastPoint = \JR::i32($this->points->getSize_0() - 1);
            $point = $this->points->getPoints_0()->removeAt_1($lastPoint);
            $index = \JR::i32($this->pointTreeNodeVector->size_0() - 1);
            if (($index > 0)) {
                $this->treeNode->remove_1($this->pointTreeNodeVector->get_1($index));
                $this->pointTreeNodeVector->remove_1($index);
            }
        }
        return $point;
    }
    public function isActive_0(): bool {
        return $this->active;
    }
    public function deactivate_0(): void {
        $this->active = false;
    }
    public function activate_0(): void {
        $this->active = true;
    }
    public function duplicatePoints_1(dynamic $list): void {
        $size = $list->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $point = $list->get_1($index);
            if (($point !== null)) {
                $this->points->getPoints_0()->add_1(\org\allbinary\graphics\PointFactory::getInstance_0()->createXY_2($point->getX_0(), $point->getY_0()));
                $this->pointTreeNodeVector->add_1((new \javax\swing\tree\DefaultMutableTreeNode())->jinit_DefaultMutableTreeNode_1($point->toString_0()));
                $this->treeNode->add_1($this->pointTreeNodeVector->get_1(\JR::i32($this->pointTreeNodeVector->size_0() - 1)));
            }
        }
    }
    public function duplicate_0(): dynamic {
        $linesGraphicItem = (new \org\allbinary\graphics\j2me\workarea\tools\LinesGraphicItem())->jinit_LinesGraphicItem_0();
        $linesGraphicItem->duplicatePoints_1($this->points->getPoints_0());
        $linesGraphicItem->deactivate_0();
        return $linesGraphicItem;
    }
    public function getAngle_0(): num {
        return \java\lang\Math::toDegrees_1($this->theta);
    }
    public function setFulcrumPoint_1(dynamic $point): void {
        $this->fulcrumPoint = $point;
    }
    public function paint_5(dynamic $g, dynamic $canvasAngle, dynamic $dimension, int $x, int $y): void {
        try {
            $graphics = $g;
            $graphics->setColor_1($this->getColor_0());
            $graphics->setStroke_1((new \org\allbinary\graphics\j2me\workarea\tools\BasicStroke())->jinit_BasicStroke_1($x));
            if (($this->isActive_0() && ($this->currentMousePoint !== null))) {
                $this->points->getPoints_0()->add_1($this->currentMousePoint);
            }
            $tempPointVector = \org\allbinary\graphics\j2me\workarea\tools\PointsUtil::getInstance_0()->doTransforms_3($this->points->getPoints_0(), $canvasAngle, \org\allbinary\graphics\PointFactory::getInstance_0()->createXY_2($dimension->getWidth_0(), $dimension->getHeight_0()));
            if (($this->isActive_0() && ($this->currentMousePoint !== null))) {
                $this->currentMousePoint = $this->points->getPoints_0()->removeAt_1(\JR::i32($this->points->getSize_0() - 1));
            }
            $size = $tempPointVector->size_0();
            $firstPoint = \JR::nul();
            if (($size > 0)) {
                $firstPoint = $tempPointVector->get_1(0);
            }
            $index = 1;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $secondPoint = $tempPointVector->get_1($index);
                $graphics->drawLine_4(\JR::i32((\JR::i32($firstPoint->getX_0() * $x)) - (\JR::idiv($x, 4))), \JR::i32((\JR::i32($firstPoint->getY_0() * $y)) - (\JR::idiv($y, 4))), \JR::i32((\JR::i32($secondPoint->getX_0() * $x)) - (\JR::idiv($x, 4))), \JR::i32((\JR::i32($secondPoint->getY_0() * $y)) - (\JR::idiv($y, 4))));
                $firstPoint = $secondPoint;
            }
        } catch (\Throwable $jxN81741) {
            $jcN81741 = \JR::caught($jxN81741);
            if (($jcN81741 is \java\lang\Exception)) {
                $e = $jcN81741;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'mouseMoved', $e);
            } else {
                throw $jxN81741;
            }
        }
    }
    public function toDom_1(dynamic $canvasDom): dynamic {
        return \org\allbinary\graphics\j2me\workarea\tools\PointsDomUtil::getInstance_0()->toDom_2($canvasDom, $this->points->getPoints_0());
    }
    public function isValid_0(): bool {
        return $this->points->isValid_0();
    }
    public function getPointsInterface_0(): dynamic {
        return $this->points;
    }
    public function setPointsInterface_1(dynamic $points): void {
        $this->points = $points;
    }
    public function getColor_0(): dynamic {
        return $this->color;
    }
    public function setColor_1(dynamic $color): void {
        $this->color = $color;
    }
    public function mouseClicked_3(dynamic $mouseEvent, int $x, int $y): void {
        try {
            $mousePoint = \org\allbinary\graphics\PointFactory::getInstance_0()->createXY_2($mouseEvent->getPoint_0()->x, $mouseEvent->getPoint_0()->y);
            if ((\JR::same((\JR::bitop('BINARY_AND', $mouseEvent->getModifiers_0(), $mouseEvent->BUTTON1_MASK)), $mouseEvent->BUTTON1_MASK))) {
                $point = \org\allbinary\graphics\PointFactory::getInstance_0()->createXY_2(\JR::idiv($mousePoint->getX_0(), $x), \JR::idiv($mousePoint->getY_0(), $y));
                \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatus_1(('Line Point Added: ' . \JR::s($point->toString_0())));
                $this->addPoint_1($point);
            } else if ((\JR::same((\JR::bitop('BINARY_AND', $mouseEvent->getModifiers_0(), $mouseEvent->BUTTON3_MASK)), $mouseEvent->BUTTON3_MASK))) {
                \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatus_1('Line Point Removed');
                $this->removePoint_0();
            }
            $this->currentMousePoint = $mousePoint;
        } catch (\Throwable $jxN83423) {
            $jcN83423 = \JR::caught($jxN83423);
            if (($jcN83423 is \java\lang\Exception)) {
                $e = $jcN83423;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'mouseMoved', $e);
            } else {
                throw $jxN83423;
            }
        }
    }
    public function mouseEntered_1(dynamic $mouseEvent): void {
    }
    public function mouseExited_1(dynamic $mouseEvent): void {
    }
    public function mousePressed_3(dynamic $mouseEvent, int $xPixelsPerCell, int $yPixelsPerCell): void {
    }
    public function mouseReleased_3(dynamic $mouseEvent, int $xPixelsPerCell, int $yPixelsPerCell): void {
    }
    public function mouseDragged_3(dynamic $mouseEvent, int $xPixelsPerCell, int $yPixelsPerCell): void {
    }
    public function mouseMoved_3(dynamic $mouseEvent, int $x, int $y): void {
        try {
            $mousePoint = \org\allbinary\graphics\PointFactory::getInstance_0()->createXY_2($mouseEvent->getPoint_0()->x, $mouseEvent->getPoint_0()->y);
            $point = \org\allbinary\graphics\PointFactory::getInstance_0()->createXY_2(\JR::idiv($mousePoint->getX_0(), $x), \JR::idiv($mousePoint->getY_0(), $y));
            $this->currentMousePoint = $point;
        } catch (\Throwable $jxN84409) {
            $jcN84409 = \JR::caught($jxN84409);
            if (($jcN84409 is \java\lang\Exception)) {
                $e = $jcN84409;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'mouseMoved', $e);
            } else {
                throw $jxN84409;
            }
        }
    }
    public function keyPressed_1(dynamic $keyEvent): void {
        try {
            $keyCode = $keyEvent->getKeyCode_0();
            if (($keyCode == $keyEvent->VK_ESCAPE)) {
                \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatus_1('Deactivated');
                $this->deactivate_0();
            } else if (($keyCode == $keyEvent->VK_UP)) {
                $this->translate_2(0, -1);
            } else if (($keyCode == $keyEvent->VK_DOWN)) {
                $this->translate_2(0, 1);
            } else if (($keyCode == $keyEvent->VK_LEFT)) {
                $this->translate_2(-1, 0);
            } else if (($keyCode == $keyEvent->VK_RIGHT)) {
                $this->translate_2(1, 0);
            }
        } catch (\Throwable $jxN84825) {
            $jcN84825 = \JR::caught($jxN84825);
            if (($jcN84825 is \java\lang\Exception)) {
                $e = $jcN84825;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->gameInputStrings->KEY_PRESSED, $e);
            } else {
                throw $jxN84825;
            }
        }
    }
    public function keyReleased_1(dynamic $keyEvent): void {
    }
    public function keyTyped_1(dynamic $keyEvent): void {
    }
    public function addPoint_1(dynamic $a1): void {
        if (\JR::isA($a1, 'NodeList')) {
            $this->addPoint_1_NodeList($a1); return;
        }
        if (\JR::isA($a1, 'GPoint')) {
            $this->addPoint_1_GPoint($a1); return;
        }
        $this->addPoint_1_NodeList($a1); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_LinesGraphicItem(): void {
    \org\allbinary\graphics\j2me\workarea\tools\LinesGraphicItem::jclinit();
}

