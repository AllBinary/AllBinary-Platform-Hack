// Generated Code Do Not Modify
namespace org\allbinary\android;

class ViewSwapper extends \java\lang\Object_ {
    public int $rootViewId = 0;
    public dynamic $activity = null;
    public int $currentMainViewId = 0;
    public dynamic $mainViewArray = null;
    public dynamic $topViewArray = null;
    public static bool $jci_ViewSwapper = false;
    public static dynamic $NULL_VIEW_ARRAY = null;

    public static function jclinit(): void {
        if (self::$jci_ViewSwapper) {
            return;
        }
        self::$jci_ViewSwapper = true;
        self::$NULL_VIEW_ARRAY = \JR::newArray(0, null);
    }

    public function initFields_ViewSwapper(): this {
        $this->currentMainViewId = -1;
        $this->mainViewArray = self::$NULL_VIEW_ARRAY;
        $this->topViewArray = self::$NULL_VIEW_ARRAY;
        return $this;
    }
    public function jinit_ViewSwapper_2(dynamic $activity, int $rootViewId): this {
        $this->jinit_Object_0();
        $this->initFields_ViewSwapper();
        $this->activity = $activity;
        $this->rootViewId = $rootViewId;
        return $this;
    }
    public function setMainViews_1(dynamic $viewArray): void {
        $this->mainViewArray = $viewArray;
    }
    public function setTopViewArray_1(dynamic $topViewArray): void {
        $this->topViewArray = $topViewArray;
    }
    public function setMainView_1(int $id): void {
        $viewGroup = $this->activity->findViewById_1($this->rootViewId);
        if (($id != $this->currentMainViewId)) {
            $index = 0;
            for (; ($index < \JR::alen($this->topViewArray)); $index = \JR::i32($index + 1)) {
                $viewGroup->removeView_1($this->topViewArray->a[$index]);
            }
            $index = 0;
            for (; ($index < \JR::alen($this->mainViewArray)); $index = \JR::i32($index + 1)) {
                if (($id != $this->mainViewArray->a[$index]->getId_0())) {
                    $viewGroup->removeView_1($this->mainViewArray->a[$index]);
                }
            }
            $index = 0;
            for (; ($index < \JR::alen($this->mainViewArray)); $index = \JR::i32($index + 1)) {
                if (($id == $this->mainViewArray->a[$index]->getId_0())) {
                    $viewGroup->addView_1($this->mainViewArray->a[$index]);
                    $this->currentMainViewId = $id;
                }
            }
            $index = 0;
            for (; ($index < \JR::alen($this->topViewArray)); $index = \JR::i32($index + 1)) {
                $viewGroup->addView_1($this->topViewArray->a[$index]);
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ViewSwapper(): void {
    \org\allbinary\android\ViewSwapper::jclinit();
}

