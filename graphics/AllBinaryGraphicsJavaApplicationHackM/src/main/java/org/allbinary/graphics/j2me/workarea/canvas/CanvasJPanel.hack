// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me\workarea\canvas;

class CanvasJPanel extends \javax\swing\JPanel implements \java\awt\event\MouseListener, \java\awt\event\MouseMotionListener, \java\awt\event\KeyListener, \org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEventListener {
    public dynamic $logUtil = null;
    public dynamic $guiLog = null;
    public dynamic $gameInputStrings = null;
    public dynamic $selectedTool = null;
    public dynamic $graphicItemHashMap = null;
    public dynamic $canvasDimension = null;
    public num $angle = 0.0;
    public dynamic $canvasTreeNode = null;
    public dynamic $frameLabel = null;
    public dynamic $workAreaJTreeJPanel = null;
    public dynamic $grid = null;
    public static bool $jci_CanvasJPanel = false;
    public static int $frame = 0;
    public static dynamic $gridColor = null;
    public static dynamic $backgroundColor = null;

    public static function jclinit(): void {
        if (self::$jci_CanvasJPanel) {
            return;
        }
        self::$jci_CanvasJPanel = true;
        self::$gridColor = (new \org\allbinary\graphics\j2me\workarea\canvas\Color())->jinit_Color_1(\JV::intValue_0(\org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE));
        self::$backgroundColor = (new \org\allbinary\graphics\j2me\workarea\canvas\Color())->jinit_Color_1(\JV::intValue_0(\org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->CLEAR_COLOR));
    }

    public function initFields_CanvasJPanel(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->guiLog = \org\allbinary\logic\communication\log\GuiLog::getInstance_0();
        $this->gameInputStrings = \org\allbinary\game\input\GameInputStrings::getInstance_0();
        $this->selectedTool = null;
        $this->angle = 0.0;
        return $this;
    }
    public function jinit_CanvasJPanel_4(dynamic $workAreaJTreeJPanel, dynamic $dimension, int $x, int $y): this {
        $this->jinit_JPanel_0();
        $this->initFields_CanvasJPanel();
        $this->grid = (new \org\allbinary\graphics\j2me\workarea\canvas\Grid())->jinit_Grid_0();
        try {
            $this->workAreaJTreeJPanel = $workAreaJTreeJPanel;
            $this->initComponents_0();
            $this->initMyComponents_0();
            $this->setSize_1($dimension);
            $this->setCanvasSize_2($x, $y);
        } catch (\Throwable $jxN79477) {
            $jcN79477 = \JR::caught($jxN79477);
            if (($jcN79477 is \java\lang\Exception)) {
                $e = $jcN79477;
            if (\org\allbinary\log\LOGGING::contains_1(\org\allbinary\log\LOGGING::$GRAPHICSCREATION)) {
                $this->guiLog->put_4('Constructor Error', $this, 'contructor', $e);
            }
            } else {
                throw $jxN79477;
            }
        }
        return $this;
    }
    public function jinit_CanvasJPanel_3(dynamic $workAreaJTreeJPanel, dynamic $dimension, dynamic $canvasDom): this {
        $this->jinit_JPanel_0();
        $this->initFields_CanvasJPanel();
        $this->grid = (new \org\allbinary\graphics\j2me\workarea\canvas\Grid())->jinit_Grid_1($canvasDom->getGrid_0());
        try {
            $this->workAreaJTreeJPanel = $workAreaJTreeJPanel;
            $this->initComponents_0();
            $this->initMyComponents_0();
            $this->setSize_1($dimension);
            $this->setCanvasSize_2($canvasDom->getDimension_0()->getWidth_0(), $canvasDom->getDimension_0()->getHeight_0());
            $this->graphicItemHashMap = $canvasDom->getGraphicItemHashMap_0();
            $graphicItemArray = $this->graphicItemHashMap->keySet_0()->toArray_0();
            $size = \JR::alen($graphicItemArray);
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $graphicItemTreeNode = $graphicItemArray->a[$index];
                $this->canvasTreeNode->add_1($graphicItemTreeNode);
            }
            $this->repaint_0();
            $this->setAngle_1($canvasDom->getAngle_0());
            $this->workAreaJTreeJPanel->updateTree_0();
            $this->workAreaJTreeJPanel->expand_0();
            $this->workAreaJTreeJPanel->repaint_0();
        } catch (\Throwable $jxN79865) {
            $jcN79865 = \JR::caught($jxN79865);
            if (($jcN79865 is \java\lang\Exception)) {
                $e = $jcN79865;
            if (\org\allbinary\log\LOGGING::contains_1(\org\allbinary\log\LOGGING::$GRAPHICSCREATION)) {
                $this->guiLog->put_4('Constructor Error', $this, 'contructor', $e);
            }
            } else {
                throw $jxN79865;
            }
        }
        return $this;
    }
    public function initMyComponents_0(): void {
        $this->frameLabel = (new \org\allbinary\graphics\j2me\workarea\canvas\CanvasTreeLabel())->jinit_CanvasTreeLabel_1(('FrameLabel' . \JR::s(\JN::toString_0(\JR::box('Integer', self::$frame)))));
        $this->canvasTreeNode = (new \javax\swing\tree\DefaultMutableTreeNode())->jinit_DefaultMutableTreeNode_1($this->frameLabel);
        self::$frame = \JR::i32(self::$frame + 1);
        $this->workAreaJTreeJPanel->add_1($this->getTreeNode_0());
        $this->graphicItemHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $this->grid->grid = \org\allbinary\graphics\PointFactory::getInstance_0()->createXY_2(0, 0);
        $this->setCanvasDimension_1((new \org\allbinary\graphics\j2me\workarea\canvas\IntegerDimension())->jinit_IntegerDimension_2(0, 0));
        $this->selectedTool = null;
        $this->addKeyListener_1($this);
        $this->addMouseListener_1($this);
        $this->addMouseMotionListener_1($this);
        \org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEventService::addListener_1($this);
    }
    public function getTreeNode_0(): dynamic {
        return $this->canvasTreeNode;
    }
    public function initComponents_0(): void {
        $this->setLayout_1((new \java\awt\GridLayout())->jinit_GridLayout_2(1, 1));
    }
    public function setCanvasSize_2(int $x, int $y): void {
        $this->grid->isGridPossible = true;
        if (($x <= 0)) {
            $this->grid->isGridPossible = false;
            throw \JR::t((new \org\allbinary\graphics\j2me\GraphicsException())->jinit_GraphicsException_3(('X Size Error: ' . ($x)), $this, 'setWorkAreaSize'));
        }
        if (($y <= 0)) {
            $this->grid->isGridPossible = false;
            throw \JR::t((new \org\allbinary\graphics\j2me\GraphicsException())->jinit_GraphicsException_3(('Y Size Error: ' . ($y)), $this, 'setWorkAreaSize'));
        }
        if (($x > $this->getWidth_0())) {
            $this->grid->isGridPossible = false;
        }
        if (($y > $this->getHeight_0())) {
            $this->grid->isGridPossible = false;
        }
        $this->setCanvasDimension_1((new \org\allbinary\graphics\j2me\workarea\canvas\IntegerDimension())->jinit_IntegerDimension_2($x, $y));
        $this->grid->isChanged = true;
    }
    public function setGrid_1(dynamic $point): void {
        $this->setGrid_2($point->getX_0(), $point->getY_0());
    }
    public function setGrid_2(int $xSize, int $ySize): void {
        try {
            if ((($xSize >= \JR::idiv($this->getCanvasDimension_0()->getWidth_0(), 2)) || ($xSize < 1))) {
                throw \JR::t((new \org\allbinary\graphics\j2me\GraphicsException())->jinit_GraphicsException_3(((('X Size Error: ' . ($xSize)) . ' WorkArea X: ') . ($this->getCanvasDimension_0()->getWidth_0())), $this, 'setGrid'));
            }
            if ((($ySize >= \JR::idiv($this->getCanvasDimension_0()->getHeight_0(), 2)) || ($ySize < 1))) {
                throw \JR::t((new \org\allbinary\graphics\j2me\GraphicsException())->jinit_GraphicsException_3(((('Y Size Error' . ($ySize)) . ' WorkArea Y: ') . ($this->getCanvasDimension_0()->getHeight_0())), $this, 'setGrid'));
            }
            $this->grid->grid = \org\allbinary\graphics\PointFactory::getInstance_0()->createXY_2($xSize, $ySize);
            $this->grid->isChanged = true;
        } catch (\Throwable $jxN81885) {
            $jcN81885 = \JR::caught($jxN81885);
            if (($jcN81885 is \java\lang\Exception)) {
                $e = $jcN81885;
            } else {
                throw $jxN81885;
            }
        }
    }
    public function setDefaultGrid_0(): void {
        $xPixelsPerWorkAreaPixel = \JR::div($this->getWidth_0(), $this->getCanvasDimension_0()->getWidth_0());
        $yPixelsPerWorkAreaPixel = \JR::div($this->getHeight_0(), $this->getCanvasDimension_0()->getHeight_0());
        $this->setGrid_2(1, 1);
        $this->grid->isChanged = true;
    }
    public function getAngle_0(): num {
        return $this->angle;
    }
    public function setAngle_1(num $angle): void {
        $this->angle = $angle;
    }
    public function addAngle_1(num $angle): void {
        $this->setAngle_1(($this->angle + $angle));
    }
    public function explodeAll_0(): void {
        $newPoints = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $graphicItemArray = $this->getGraphicItemHashMap_0()->keySet_0()->toArray_0();
        $size = \JR::alen($graphicItemArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $graphicItemNode = $graphicItemArray->a[$index];
            $graphicItem = $this->getGraphicItemHashMap_0()->get_1($graphicItemNode);
            if ((\JR::same($graphicItem->getName_0(), \org\allbinary\graphics\j2me\workarea\tools\LinesGraphicItem::getStaticName_0()))) {
                while (($graphicItem->getPointsInterface_0()->getSize_0() > 2)) {
                    $newGraphicItem = \org\allbinary\graphics\j2me\workarea\tools\GraphicItemFactory::getInstance_0()->getInstance_1($graphicItem->getName_0())->getInstance_1($this);
                    $pointOne = \org\allbinary\graphics\GPoint::getInstance_1($graphicItem->removePoint_0());
                    $pointTwo = \org\allbinary\graphics\GPoint::getInstance_1($graphicItem->removePoint_0());
                    if ((($pointOne !== null) && ($pointTwo !== null))) {
                        $newGraphicItem->addPoint_1($pointOne);
                        $newGraphicItem->addPoint_1($pointTwo);
                    }
                    $newPoints->add_1($newGraphicItem);
                }
            }
        }
        $size2 = $newPoints->size_0();
        $index = 0;
        for (; ($index < $size2); $index = \JR::i32($index + 1)) {
            $newGraphicItem = $newPoints->get_1($index);
            $this->canvasTreeNode->add_1($newGraphicItem->getTreeNode_0());
            $this->getGraphicItemHashMap_0()->put_2($newGraphicItem->getTreeNode_0(), $newGraphicItem);
        }
        $this->workAreaJTreeJPanel->updateTree_0();
        $this->workAreaJTreeJPanel->expand_0();
        $this->workAreaJTreeJPanel->repaint_0();
    }
    public function explode_2(int $howMuch, int $explosionType): void {
        $graphicItemArray = $this->getGraphicItemHashMap_0()->keySet_0()->toArray_0();
        $size = \JR::alen($graphicItemArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $item = $this->getGraphicItemHashMap_0()->get_1($graphicItemArray->a[$index]);
            $basicArrayList = \org\allbinary\animation\VectorExplosionGenerator::getInstance_0()->createList_3($item->getPointsInterface_0()->getPoints_0(), $howMuch, \org\allbinary\animation\VectorExplosionGenerator::getInstance_0()->RANDOM);
            $newPoints = (new \org\allbinary\graphics\j2me\workarea\tools\Points())->jinit_Points_0();
            $newPoints->addPoints_1($basicArrayList);
            $item->setPointsInterface_1($newPoints);
            $angleDelta = \org\allbinary\graphics\pipeline\RandomRotationFactory::getInstance_0()->getNextRandomAngle_1($howMuch);
            $item->setAngle_1($angleDelta);
        }
        $this->repaint_0();
    }
    public function mirror_0(): void {
        $width = $this->getCanvasDimension_0()->getWidth_0();
        $graphicItemArray = $this->getGraphicItemHashMap_0()->keySet_0()->toArray_0();
        $size = \JR::alen($graphicItemArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $item = $this->getGraphicItemHashMap_0()->get_1($graphicItemArray->a[$index]);
            $basicArrayList = \org\allbinary\animation\VectorMirrorGenerator::getInstance_0()->getInstance_2($item->getPointsInterface_0()->getPoints_0(), $width);
            $newPoints = (new \org\allbinary\graphics\j2me\workarea\tools\Points())->jinit_Points_0();
            $newPoints->addPoints_1($basicArrayList);
            $item->setPointsInterface_1($newPoints);
        }
        $this->repaint_0();
    }
    public function center_0(): void {
        (new \org\allbinary\animation\vector\VectorCenterGenerator())->jinit_VectorCenterGenerator_0()->transform_1($this->getGraphicItemHashMap_0());
        $this->repaint_0();
    }
    public function setNewTool_0(): void {
        try {
            \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatus_1('Tool Selected');
            $this->selectedTool = \org\allbinary\graphics\j2me\workarea\tools\ToolFactory::getInstance_0()->getSelectedToolFactory_0()->getInstance_1($this);
            $newNode = $this->selectedTool->getTreeNode_0();
            $this->getGraphicItemHashMap_0()->put_2($newNode, $this->selectedTool);
            $this->canvasTreeNode->add_1($newNode);
            if (($this->getSelectedTool_0() === null)) {
                throw \JR::t((new \org\allbinary\graphics\j2me\GraphicsException())->jinit_GraphicsException_3('No Tool Selected', $this, 'setSelectedTool'));
            }
        } catch (\Throwable $jxN85261) {
            $jcN85261 = \JR::caught($jxN85261);
            if (($jcN85261 is \java\lang\Exception)) {
                $e = $jcN85261;
            } else {
                throw $jxN85261;
            }
        }
    }
    public function duplicateGraphicItem_1(dynamic $graphicItem): void {
        $graphicItemClone = $graphicItem->duplicate_0();
        $this->getGraphicItemHashMap_0()->put_2($graphicItemClone->getTreeNode_0(), $graphicItemClone);
        $this->canvasTreeNode->add_1($graphicItemClone->getTreeNode_0());
    }
    public function duplicateGraphicItemHashMap_1(dynamic $hashMap): void {
        $mutableTreeNodeArray = $hashMap->keySet_0()->toArray_0();
        $size = \JR::alen($mutableTreeNodeArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $treeNode = $mutableTreeNodeArray->a[$index];
            $graphicItem = $hashMap->get_1($treeNode);
            $this->duplicateGraphicItem_1($graphicItem);
        }
    }
    public function getGraphicItemHashMap_0(): dynamic {
        return $this->graphicItemHashMap;
    }
    public function getXPixelsPerWorkAreaPixel_0(): int {
        $x = \JR::div(\JR::arith('MULTIPLY', $this->getGrid_0()->grid->getX_0(), (\JR::arith('MINUS', $this->getWidth_0(), 10))), $this->getCanvasDimension_0()->getWidth_0());
        if (($this->getGrid_0()->getZoom_0() == 1)) {
            return 1;
        } else {
            return $x;
        }
    }
    public function getYPixelsPerWorkAreaPixel_0(): int {
        $y = \JR::div(\JR::arith('MULTIPLY', $this->getGrid_0()->grid->getY_0(), (\JR::arith('MINUS', $this->getHeight_0(), 10))), $this->getCanvasDimension_0()->getHeight_0());
        if (($this->getGrid_0()->getZoom_0() == 1)) {
            return 1;
        } else {
            return $y;
        }
    }
    public function getSelectedTool_0(): dynamic {
        return $this->selectedTool;
    }
    public function drawItems_1(dynamic $graphics): void {
        $angleDouble = \JR::box('Double', $this->angle);
        $graphicItemArray = $this->getGraphicItemHashMap_0()->keySet_0()->toArray_0();
        $size = \JR::alen($graphicItemArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $item = $this->getGraphicItemHashMap_0()->get_1($graphicItemArray->a[$index]);
            $item->paint_5($graphics, $angleDouble, $this->getCanvasDimension_0(), $this->getXPixelsPerWorkAreaPixel_0(), $this->getYPixelsPerWorkAreaPixel_0());
        }
    }
    public function drawGrid_1(dynamic $graphics): void {
        $xAdjust = \JR::div((\JR::rem($this->getWidth_0(), $this->getXPixelsPerWorkAreaPixel_0())), 2);
        $yAdjust = \JR::div((\JR::rem($this->getHeight_0(), $this->getYPixelsPerWorkAreaPixel_0())), 2);
        $xLeft = $xAdjust;
        $yUpper = $yAdjust;
        $xRight = \JR::arith('MINUS', $this->getWidth_0(), $xAdjust);
        $yLower = \JR::arith('MINUS', $this->getHeight_0(), $yAdjust);
        $graphics->setColor_1(self::$gridColor);
        $value = $yAdjust;
        for (; ($value <= \JR::arith('MINUS', $this->getHeight_0(), $yAdjust)); $value = \JR::i32($value + $this->getYPixelsPerWorkAreaPixel_0())) {
            $graphics->drawLine_4($xLeft, $value, $xRight, $value);
        }
        $value = $xAdjust;
        for (; ($value <= \JR::arith('MINUS', $this->getWidth_0(), $xAdjust)); $value = \JR::i32($value + $this->getYPixelsPerWorkAreaPixel_0())) {
            $graphics->drawLine_4($value, $yUpper, $value, $yLower);
        }
    }
    public function paint_1(dynamic $graphics): void {
        try {
            if ($this->getGrid_0()->isChanged) {
                $graphics->setColor_1(self::$backgroundColor);
                $graphics->fillRect_4(0, 0, $this->getWidth_0(), $this->getHeight_0());
                if (((($this->getGrid_0()->getZoom_0() > 2) && $this->getGrid_0()->isGridOn) && $this->getGrid_0()->isGridPossible)) {
                    $this->setDefaultGrid_0();
                    $this->drawGrid_1($graphics);
                }
                $this->drawItems_1($graphics);
                $graphics->drawString_3(\JN::toString_0(\JR::box('Double', $this->getAngle_0())), \JR::arith('MINUS', $this->getWidth_0(), 75), \JR::arith('MINUS', $this->getHeight_0(), 15));
                $this->grid->isChanged = false;
            }
        } catch (\Throwable $jxN87819) {
            $jcN87819 = \JR::caught($jxN87819);
            if (($jcN87819 is \java\lang\Exception)) {
                $e = $jcN87819;
            } else {
                throw $jxN87819;
            }
        }
    }
    public function repaint_0(): void {
        if (($this->grid !== null)) {
            $this->grid->isChanged = true;
        }
        parent::repaint_0();
    }
    public function toDom_0(): dynamic {
        return (new \org\allbinary\graphics\j2me\workarea\canvas\CanvasDom())->jinit_CanvasDom_1($this)->toDom_0();
    }
    public function changed_0(): void {
        $this->grid->isChanged = true;
    }
    public function mouseClicked_1(dynamic $mouseEvent): void {
        \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatusNoLog_1((\JR::s(\org\allbinary\graphics\j2me\workarea\tools\MouseStrings::getInstance_0()->MOUSE_CLICKED_LABEL) . \JR::str($this->logMouseEvent_1($mouseEvent))));
        if ((($this->getSelectedTool_0() !== null) && $this->getSelectedTool_0()->isActive_0())) {
            $graphicItem = $this->getSelectedTool_0();
            $graphicItem->mouseClicked_3($mouseEvent, $this->getXPixelsPerWorkAreaPixel_0(), $this->getYPixelsPerWorkAreaPixel_0());
        } else {
            $this->setNewTool_0();
            $graphicItem = $this->getSelectedTool_0();
            if (($graphicItem !== null)) {
                $graphicItem->mouseClicked_3($mouseEvent, $this->getXPixelsPerWorkAreaPixel_0(), $this->getYPixelsPerWorkAreaPixel_0());
            }
        }
        $this->grid->isChanged = true;
        $this->repaint_0();
        $this->workAreaJTreeJPanel->updateTree_0();
        $this->workAreaJTreeJPanel->expand_0();
        $this->workAreaJTreeJPanel->repaint_0();
    }
    public function mouseEntered_1(dynamic $mouseEvent): void {
        \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatusNoLog_1($this->logMouseEvent_1($mouseEvent));
    }
    public function mouseExited_1(dynamic $mouseEvent): void {
        \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatusNoLog_1($this->logMouseEvent_1($mouseEvent));
    }
    public function mousePressed_1(dynamic $mouseEvent): void {
        \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatusNoLog_1((\JR::s(\org\allbinary\graphics\j2me\workarea\tools\MouseStrings::getInstance_0()->MOUSE_PRESSED_LABEL) . \JR::str($this->logMouseEvent_1($mouseEvent))));
        if (($this->getSelectedTool_0() !== null)) {
            $graphicItem = $this->getSelectedTool_0();
            $graphicItem->mousePressed_3($mouseEvent, $this->getXPixelsPerWorkAreaPixel_0(), $this->getYPixelsPerWorkAreaPixel_0());
        }
        $this->requestFocus_0();
        $this->grid->isChanged = true;
        $this->repaint_0();
    }
    public function mouseReleased_1(dynamic $mouseEvent): void {
        \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatusNoLog_1((\JR::s(\org\allbinary\graphics\j2me\workarea\tools\MouseStrings::getInstance_0()->MOUSE_RELEASED_LABEL) . \JR::str($this->logMouseEvent_1($mouseEvent))));
        $graphicItem = $this->getSelectedTool_0();
        if (($graphicItem !== null)) {
            $graphicItem->mouseReleased_3($mouseEvent, $this->getXPixelsPerWorkAreaPixel_0(), $this->getYPixelsPerWorkAreaPixel_0());
        }
        $this->requestFocus_0();
        $this->grid->isChanged = true;
        $this->repaint_0();
    }
    public function mouseDragged_1(dynamic $mouseEvent): void {
        \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatusNoLog_1((\JR::s(\org\allbinary\graphics\j2me\workarea\tools\MouseStrings::getInstance_0()->MOUSE_DRAGGED_LABEL) . \JR::str($this->logMouseEvent_1($mouseEvent))));
        $graphicItem = $this->getSelectedTool_0();
        if (($graphicItem !== null)) {
            $graphicItem->mouseDragged_3($mouseEvent, $this->getXPixelsPerWorkAreaPixel_0(), $this->getYPixelsPerWorkAreaPixel_0());
        }
        $this->requestFocus_0();
        $this->grid->isChanged = true;
        $this->repaint_0();
    }
    public function mouseMoved_1(dynamic $mouseEvent): void {
        \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatusNoLog_1((\JR::s(\org\allbinary\graphics\j2me\workarea\tools\MouseStrings::getInstance_0()->MOUSE_MOVED_LABEL) . \JR::str($this->logMouseEvent_1($mouseEvent))));
        if ((($this->getSelectedTool_0() !== null) && $this->getSelectedTool_0()->isActive_0())) {
            $graphicItem = $this->getSelectedTool_0();
            $graphicItem->mouseMoved_3($mouseEvent, $this->getXPixelsPerWorkAreaPixel_0(), $this->getYPixelsPerWorkAreaPixel_0());
        }
        $this->requestFocus_0();
        $this->grid->isChanged = true;
        $this->repaint_0();
    }
    public function logMouseEvent_1(dynamic $mouseEvent): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1(\org\allbinary\math\PositionStrings::getInstance_0()->X_LABEL);
        $stringBuffer->appendint_1(\JR::idiv($mouseEvent->getX_0(), $this->getXPixelsPerWorkAreaPixel_0()));
        $stringBuffer->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE);
        $stringBuffer->append_1(\org\allbinary\math\PositionStrings::getInstance_0()->Y_LABEL);
        $stringBuffer->appendint_1(\JR::idiv($mouseEvent->getY_0(), $this->getYPixelsPerWorkAreaPixel_0()));
        return $stringBuffer->toString_0();
    }
    public function keyPressed_1(dynamic $keyEvent): void {
        \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatus_1('Key Pressed');
        try {
            $graphicItemArray = $this->graphicItemHashMap->keySet_0()->toArray_0();
            $size = \JR::alen($graphicItemArray);
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $graphicItemInterface = $this->graphicItemHashMap->get_1($graphicItemArray->a[$index]);
                $keyCode = $keyEvent->getKeyCode_0();
                if ($graphicItemInterface->isActive_0()) {
                    if (($keyCode == $keyEvent->VK_UP)) {
                        $graphicItemInterface->translate_2(0, -1);
                    } else if (($keyCode == $keyEvent->VK_DOWN)) {
                        $graphicItemInterface->translate_2(0, 1);
                    } else if (($keyCode == $keyEvent->VK_LEFT)) {
                        $graphicItemInterface->translate_2(-1, 0);
                    } else if (($keyCode == $keyEvent->VK_RIGHT)) {
                        $graphicItemInterface->translate_2(1, 0);
                    }
                }
            }
        } catch (\Throwable $jxN90962) {
            $jcN90962 = \JR::caught($jxN90962);
            if (($jcN90962 is \java\lang\Exception)) {
                $e = $jcN90962;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $this->gameInputStrings->KEY_PRESSED, $e);
            } else {
                throw $jxN90962;
            }
        }
        if ((($this->getSelectedTool_0() !== null) && $this->getSelectedTool_0()->isActive_0())) {
            \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatus_1('Key Pressed for Tool');
            $graphicItem = $this->getSelectedTool_0();
            $graphicItem->keyPressed_1($keyEvent);
        } else {
            $this->setNewTool_0();
        }
        $this->grid->isChanged = true;
        $this->repaint_0();
    }
    public function keyReleased_1(dynamic $keyEvent): void {
    }
    public function keyTyped_1(dynamic $keyEvent): void {
    }
    public function delete_1(dynamic $evt): void {
        $this->getGraphicItemHashMap_0()->remove_1($evt->getTreeNode_0());
        $this->workAreaJTreeJPanel->updateTree_0();
        $this->workAreaJTreeJPanel->expand_0();
        $this->workAreaJTreeJPanel->repaint_0();
    }
    public function deselect_1(dynamic $evt): void {
        $graphicItemInterface = $this->getGraphicItemHashMap_0()->get_1($evt->getTreeNode_0());
        if (($graphicItemInterface !== null)) {
            $graphicItemInterface->setColor_1(\org\allbinary\graphics\j2me\workarea\canvas\Color::$WHITE);
            $graphicItemInterface->deactivate_0();
            $this->workAreaJTreeJPanel->repaint_0();
        }
    }
    public function highlight_1(dynamic $evt): void {
        $graphicItemInterface = $this->getGraphicItemHashMap_0()->get_1($evt->getTreeNode_0());
        if (($graphicItemInterface !== null)) {
            $graphicItemInterface->setColor_1(\org\allbinary\graphics\j2me\workarea\canvas\Color::$YELLOW);
            $graphicItemInterface->activate_0();
            $this->workAreaJTreeJPanel->repaint_0();
        }
    }
    public function duplicate_0(): dynamic {
        $newCanvasJPanel = (new \org\allbinary\graphics\j2me\workarea\canvas\CanvasJPanel())->jinit_CanvasJPanel_4($this->workAreaJTreeJPanel, $this->getSize_0(), $this->getCanvasDimension_0()->getWidth_0(), $this->getCanvasDimension_0()->getHeight_0());
        $newCanvasJPanel->setGrid_1($this->getGrid_0()->getGrid_0());
        $newCanvasJPanel->setAngle_1($this->getAngle_0());
        $newCanvasJPanel->duplicateGraphicItemHashMap_1($this->getGraphicItemHashMap_0());
        $this->workAreaJTreeJPanel->updateTree_0();
        $this->workAreaJTreeJPanel->expand_0();
        $this->workAreaJTreeJPanel->repaint_0();
        return $newCanvasJPanel;
    }
    public function duplicate_1(dynamic $event): void {
        $treeNode = $event->getTreeNode_0();
        $graphicItem = $this->getGraphicItemHashMap_0()->get_1($treeNode);
        if (($graphicItem !== null)) {
            $this->duplicateGraphicItem_1($graphicItem);
            $this->workAreaJTreeJPanel->updateTree_0();
            $this->workAreaJTreeJPanel->expand_0();
            $this->workAreaJTreeJPanel->repaint_0();
        }
    }
    public function rotate_1(dynamic $event): void {
        $treeNode = $event->getTreeNode_0();
        $graphicItem = $this->getGraphicItemHashMap_0()->get_1($treeNode);
        if (($graphicItem !== null)) {
            $graphicItem->addAngle_1($event->getAngle_0());
        }
    }
    public function getCanvasDimension_0(): dynamic {
        return $this->canvasDimension;
    }
    public function setCanvasDimension_1(dynamic $canvasDimension): void {
        $this->canvasDimension = $canvasDimension;
    }
    public function getGrid_0(): dynamic {
        return $this->grid;
    }
}

<<__DynamicallyCallable>>
function jclinit_CanvasJPanel(): void {
    \org\allbinary\graphics\j2me\workarea\canvas\CanvasJPanel::jclinit();
}

