// Generated Code Do Not Modify
namespace org\allbinary\image;

class ImageTool extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_ImageTool = false;

    public static function jclinit(): void {
        if (self::$jci_ImageTool) {
            return;
        }
        self::$jci_ImageTool = true;
    }

    public function initFields_ImageTool(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_ImageTool_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageTool();
        return $this;
    }
    public static function main_1(dynamic $args): void {
        \java\awt\EventQueue::invokeLater_1((new \org\allbinary\image\ImageTool_ImageTool_Anon_main_1())->jinit_ImageTool_ImageTool_Anon_main_1_0());
    }
}

class ImageTool_ImageTool_Anon_main_1 extends \org\allbinary\thread\ARunnable {
    public static bool $jci_ImageTool_ImageTool_Anon_main_1 = false;

    public static function jclinit(): void {
        if (self::$jci_ImageTool_ImageTool_Anon_main_1) {
            return;
        }
        self::$jci_ImageTool_ImageTool_Anon_main_1 = true;
    }

    public function initFields_ImageTool_ImageTool_Anon_main_1(): this {
        return $this;
    }
        public function jinit_ImageTool_ImageTool_Anon_main_1_0(): this {
            $this->jinit_ARunnable_0();
            $this->initFields_ImageTool_ImageTool_Anon_main_1();
            return $this;
        }
        public function run_0(): void {
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            try {
                $logUtil->putF_3($commonStrings->START, $this, $commonStrings->RUN);
                (new \org\allbinary\image\gui\ImageToolJFrame())->jinit_ImageToolJFrame_0()->setVisible_1(true);
            } catch (\Throwable $jxN68215) {
                $jcN68215 = \JR::caught($jxN68215);
                if (($jcN68215 is \java\lang\Exception)) {
                    $e = $jcN68215;
                $logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
                } else {
                    throw $jxN68215;
                }
            }
        }
}

<<__DynamicallyCallable>>
function jclinit_ImageTool(): void {
    \org\allbinary\image\ImageTool::jclinit();
    \org\allbinary\image\ImageTool_ImageTool_Anon_main_1::jclinit();
}

