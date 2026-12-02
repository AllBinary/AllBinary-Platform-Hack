// Generated Code Do Not Modify
namespace org\allbinary\gui\swing\workers;

class JListSwingWorker extends \org\allbinary\gui\swing\workers\SwingWorker {
    public dynamic $jList = null;
    public dynamic $listModel = null;
    public static bool $jci_JListSwingWorker = false;

    public static function jclinit(): void {
        if (self::$jci_JListSwingWorker) {
            return;
        }
        self::$jci_JListSwingWorker = true;
    }

    public function initFields_JListSwingWorker(): this {
        return $this;
    }
    public function jinit_JListSwingWorker_2(dynamic $jList, dynamic $listModel): this {
        $this->jinit_SwingWorker_0();
        $this->initFields_JListSwingWorker();
        $this->setJList_1($jList);
        $this->setListModel_1($listModel);
        return $this;
    }
    public function doInBackground_0(): dynamic {
        return null;
    }
    public function done_0(): void {
        $this->getJList_0()->setModel_1($this->getListModel_0());
    }
    public function getJList_0(): dynamic {
        return $this->jList;
    }
    public function setJList_1(dynamic $jList): void {
        $this->jList = $jList;
    }
    public function getListModel_0(): dynamic {
        return $this->listModel;
    }
    public function setListModel_1(dynamic $listModel): void {
        $this->listModel = $listModel;
    }
}

<<__DynamicallyCallable>>
function jclinit_JListSwingWorker(): void {
    \org\allbinary\gui\swing\workers\JListSwingWorker::jclinit();
}

