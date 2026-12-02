// Generated Code Do Not Modify
namespace org\allbinary\image\gui;

class CreateIconImagesJPanel extends \javax\swing\JPanel implements \org\allbinary\media\image\ImageProcessorInputCompositeInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $imageProcessorInput = null;
    public dynamic $aboveJButton = null;
    public static bool $jci_CreateIconImagesJPanel = false;

    public static function jclinit(): void {
        if (self::$jci_CreateIconImagesJPanel) {
            return;
        }
        self::$jci_CreateIconImagesJPanel = true;
    }

    public function initFields_CreateIconImagesJPanel(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_CreateIconImagesJPanel_1(dynamic $imageProcessorInput): this {
        $this->jinit_JPanel_0();
        $this->initFields_CreateIconImagesJPanel();
        $this->initComponents_0();
        $this->imageProcessorInput = $imageProcessorInput;
        $numberStringArray = \JR::newArray(101, null);
        $numberStringArray->a[0] = \java\lang\Integer::toString_1(-1);
        $index = 1;
        for (; ($index < 100); $index = \JR::i32($index + 1)) {
            $numberStringArray->a[$index] = \java\lang\Integer::toString_1($index);
        }
        $araster = $this->imageProcessorInput->getBufferedImageArray_0()->a[0]->getAlphaRaster_0();
        if (($araster === null)) {
            \java\lang\System::$out->println_1('there is no Alpha channel!!!!!!!!!');
        } else {
            \java\lang\System::$out->println_1('Alpha channel found !');
        }
        return $this;
    }
    public function process_0(): void {
        (new \org\allbinary\image\gui\CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1())->jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1_1($this)->start_0();
    }
    public function getImageProcessorInput_0(): dynamic {
        return $this->imageProcessorInput;
    }
    public function setImageProcessorInput_1(dynamic $imageProcessorInput): void {
        $this->imageProcessorInput = $imageProcessorInput;
    }
    public function initComponents_0(): void {
        $this->aboveJButton = (new \javax\swing\JButton())->jinit_JButton_0();
        $this->aboveJButton->setText_1('Process');
        $this->aboveJButton->addActionListener_1((new \org\allbinary\image\gui\CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1())->jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1_1($this));
        $layout = (new \javax\swing\GroupLayout())->jinit_GroupLayout_1($this);
        $this->setLayout_1($layout);
        $layout->setHorizontalGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($layout->createSequentialGroup_0()->addComponent_1($this->aboveJButton)->addGap_3(0, 335, \java\lang\Short::$MAX_VALUE)));
        $layout->setVerticalGroup_1($layout->createParallelGroup_1(\javax\swing\GroupLayout::$Alignment->LEADING)->addGroup_1($layout->createSequentialGroup_0()->addContainerGap_0()->addComponent_1($this->aboveJButton)->addContainerGap_2(286, \java\lang\Short::$MAX_VALUE)));
    }
    public function aboveJButtonActionPerformed_1(dynamic $evt): void {
        $this->process_0();
    }
}

class CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1 extends \java\lang\Thread {
    public dynamic $jouter = null;
    public static bool $jci_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1 = false;

    public static function jclinit(): void {
        if (self::$jci_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1) {
            return;
        }
        self::$jci_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1 = true;
    }

    public function initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1(): this {
        return $this;
    }
        public function jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1_1(dynamic $jouter): this {
            $this->jinit_Thread_0();
            $this->initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function run_0(): void {
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            try {
                $imageUtil = \org\allbinary\media\image\ImageUtil::getInstance_0();
                $stringMaker = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                $imageProcessorInput = $this->jouter->getImageProcessorInput_0();
                $files = $imageProcessorInput->getFiles_0();
                $iconWidthList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
                $iconHeightList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
                $iconWidthList->add_1(864);
                $iconHeightList->add_1(864);
                $ANDROID = 'android-icon-';
                $IOS = 'ios-icon-';
                $size = $iconWidthList->size_0();
                $width = 0;
                $height = 0;
                $index2 = 0;
                for (; ($index2 < $size); $index2 = \JR::i32($index2 + 1)) {
                    $width = \JN::intValue_0(($iconWidthList->get_1($index2)));
                    $height = \JN::intValue_0(($iconHeightList->get_1($index2)));
                    $generatedBufferedImageArray = $imageUtil->createBufferedImage3_4($imageProcessorInput->getBufferedImageArray_0(), $width, $height, true);
                    $imagePersistanceUtil = \org\allbinary\media\image\ImagePersistanceUtil::getInstance_0();
                    $index = 0;
                    for (; ($index < \JR::alen($generatedBufferedImageArray)); $index = \JR::i32($index + 1)) {
                        $filePath = $files->a[$index]->getAbsolutePath_0();
                        $endIndex = \JS::lastIndexOf_1($filePath, 92);
                        $path = \JS::substring_2($filePath, 0, \JR::i32($endIndex + 1));
                        $stringMaker->delete_2(0, $stringMaker->length_0());
                        $stringMaker->append_1($path)->append_1($ANDROID)->appendint_1($width)->append_1(\org\allbinary\graphics\displayable\CanvasStrings::getInstance_0()->_PNG);
                        $newFilePath = $stringMaker->toString_0();
                        $imagePersistanceUtil->saveWithBatik_2(\org\allbinary\logic\io\file\AbFile::createAbFile_1($newFilePath), $generatedBufferedImageArray->a[$index]);
                        $stringMaker->delete_2(0, $stringMaker->length_0());
                        $stringMaker->append_1($path)->append_1($IOS)->appendint_1($width)->append_1(\org\allbinary\graphics\displayable\CanvasStrings::getInstance_0()->_PNG);
                        $newFilePath = $stringMaker->toString_0();
                        $imagePersistanceUtil->saveWithBatik_2(\org\allbinary\logic\io\file\AbFile::createAbFile_1($newFilePath), $generatedBufferedImageArray->a[$index]);
                    }
                }
                \JS::repaint_0($this->jouter->getParent_0());
            } catch (\Throwable $jxN74289) {
                $jcN74289 = \JR::caught($jxN74289);
                if (($jcN74289 is \java\lang\Exception)) {
                    $e = $jcN74289;
                $logUtil->put_4($this->jouter->commonStrings->EXCEPTION, $this, $this->jouter->commonStrings->RUN, $e);
                } else {
                    throw $jxN74289;
                }
            }
        }
}

class CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1 extends \java\lang\Object_ implements \java\awt\event\ActionListener {
    public dynamic $jouter = null;
    public static bool $jci_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1 = false;

    public static function jclinit(): void {
        if (self::$jci_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1) {
            return;
        }
        self::$jci_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1 = true;
    }

    public function initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1(): this {
        return $this;
    }
        public function jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1_1(dynamic $jouter): this {
            $this->jinit_Object_0();
            $this->initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function actionPerformed_1(dynamic $evt): void {
            $this->jouter->aboveJButtonActionPerformed_1($evt);
        }
}

<<__DynamicallyCallable>>
function jclinit_CreateIconImagesJPanel(): void {
    \org\allbinary\image\gui\CreateIconImagesJPanel::jclinit();
    \org\allbinary\image\gui\CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1::jclinit();
    \org\allbinary\image\gui\CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1::jclinit();
}

