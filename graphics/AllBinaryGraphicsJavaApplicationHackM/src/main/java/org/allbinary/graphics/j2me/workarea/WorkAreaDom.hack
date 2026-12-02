// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me\workarea;

class WorkAreaDom extends \java\lang\Object_ {
    public dynamic $name = null;
    public dynamic $canvasNodeList = null;
    public static bool $jci_WorkAreaDom = false;
    public static dynamic $WORKAREA = 'workArea';
    public static dynamic $NAME = 'name';
    public static dynamic $FRAMES = 'frames';

    public static function jclinit(): void {
        if (self::$jci_WorkAreaDom) {
            return;
        }
        self::$jci_WorkAreaDom = true;
    }

    public function initFields_WorkAreaDom(): this {
        return $this;
    }
    public function jinit_WorkAreaDom_1(dynamic $document): this {
        $this->jinit_Object_0();
        $this->initFields_WorkAreaDom();
        $workAreaNodeList = $document->getElementsByTagName_1(self::$WORKAREA);
        if (($workAreaNodeList !== null)) {
            $numberOfworkAreas = $workAreaNodeList->getLength_0();
            if (($numberOfworkAreas == 1)) {
                $numberOfNodes = $workAreaNodeList->getLength_0();
                $nameNode = \org\allbinary\dom\DomHelper::getInstance_0()->searchNodeList_2(self::$NAME, $workAreaNodeList->item_1(0)->getChildNodes_0());
                $nameTextNode = $nameNode->getFirstChild_0();
                $this->name = $nameTextNode->getNodeValue_0();
            } else {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('Wrong Number of WorkAreas: ' . ($numberOfworkAreas))));
            }
            $this->canvasNodeList = \org\allbinary\dom\DomHelper::getInstance_0()->getChildrenWithoutTextNodes_2(self::$FRAMES, $workAreaNodeList->item_1(0)->getChildNodes_0());
        } else {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('workArea Node Not Found'));
        }
        return $this;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function getCanvasNodes_0(): dynamic {
        return $this->canvasNodeList;
    }
}

<<__DynamicallyCallable>>
function jclinit_WorkAreaDom(): void {
    \org\allbinary\graphics\j2me\workarea\WorkAreaDom::jclinit();
}

