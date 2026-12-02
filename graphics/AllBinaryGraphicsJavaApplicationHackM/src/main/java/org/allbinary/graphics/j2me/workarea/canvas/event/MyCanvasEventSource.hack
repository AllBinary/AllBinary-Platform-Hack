// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me\workarea\canvas\event;

class MyCanvasEventSource extends \java\lang\Object_ {
    public dynamic $command = null;
    public dynamic $treeNode = null;
    public num $angle = 0.0;
    public static bool $jci_MyCanvasEventSource = false;

    public static function jclinit(): void {
        if (self::$jci_MyCanvasEventSource) {
            return;
        }
        self::$jci_MyCanvasEventSource = true;
    }

    public function initFields_MyCanvasEventSource(): this {
        $this->angle = 0.0;
        return $this;
    }
    public function jinit_MyCanvasEventSource_2(dynamic $command, dynamic $treeNode): this {
        $this->jinit_Object_0();
        $this->initFields_MyCanvasEventSource();
        $this->command = $command;
        $this->treeNode = $treeNode;
        return $this;
    }
    public function jinit_MyCanvasEventSource_3(dynamic $command, num $angle, dynamic $treeNode): this {
        $this->jinit_Object_0();
        $this->initFields_MyCanvasEventSource();
        $this->command = $command;
        $this->treeNode = $treeNode;
        $this->setAngle_1($angle);
        return $this;
    }
    public function getCommand_0(): dynamic {
        return $this->command;
    }
    public function getTreeNode_0(): dynamic {
        return $this->treeNode;
    }
    public function getAngle_0(): num {
        return $this->angle;
    }
    public function setAngle_1(num $angle): void {
        $this->angle = $angle;
    }
}

<<__DynamicallyCallable>>
function jclinit_MyCanvasEventSource(): void {
    \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEventSource::jclinit();
}

