// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\game\test;

class TestInputAutomationCaptureWorker extends \org\allbinary\input\automation\module\AbstractInputAutomationWorker {
    public dynamic $logUtil = null;
    public dynamic $genericProfileActions = null;
    public dynamic $MESSAGE = null;
    public dynamic $PROCESS_DATA_WORKER_RESULTS = null;
    public dynamic $IMAGE_AVAILABLE_SO_PROCESSING = null;
    public dynamic $IMAGE_NOT_AVAILABLE = null;
    public static bool $jci_TestInputAutomationCaptureWorker = false;

    public static function jclinit(): void {
        if (self::$jci_TestInputAutomationCaptureWorker) {
            return;
        }
        self::$jci_TestInputAutomationCaptureWorker = true;
    }

    public function initFields_TestInputAutomationCaptureWorker(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->MESSAGE = 'GenericInputAutomationCaptureWorker';
        $this->PROCESS_DATA_WORKER_RESULTS = 'processDataWorkerResults';
        $this->IMAGE_AVAILABLE_SO_PROCESSING = 'Image Available so processing';
        $this->IMAGE_NOT_AVAILABLE = 'Image Not Available';
        return $this;
    }
    public function jinit_TestInputAutomationCaptureWorker_4(dynamic $inputAutomationActionInterface, dynamic $genericProfileActions, dynamic $imageComparatorConstraintsInterface, dynamic $motionRectangleConstraintsInterface): this {
        $this->jinit_AbstractInputAutomationWorker_1($inputAutomationActionInterface);
        $this->initFields_TestInputAutomationCaptureWorker();
        $this->logUtil->putF_3($this->MESSAGE, $this, $this->commonStrings->CONSTRUCTOR);
        $this->setGenericProfileActions_1($genericProfileActions);
        return $this;
    }
    public function processDataWorkerResults_0(): void {
        $cacheInterface = \org\allbinary\input\media\image\capture\CapturedBufferedImagesCacheSingleton::getInstance_0();
        if (($cacheInterface->keySet_0()->size_0() > 0)) {
            $this->logUtil->putF_3($this->IMAGE_AVAILABLE_SO_PROCESSING, $this, $this->PROCESS_DATA_WORKER_RESULTS);
            $anyType = $cacheInterface->keySet_0()->toArray_0()->a[0];
            $hashMap = $this->getGenericProfileActions_0()->getHashMap_0();
            $set = $hashMap->keySet_0();
            $actionNameArray = $set->toArray_0();
            $size = \JR::alen($actionNameArray);
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $actionNameString = $actionNameArray->a[$index];
                $genericProfileAction = $hashMap->get_1($actionNameString);
                $genericProfileActionScript = $genericProfileAction->getGenericProfileActionScript_0();
                $vector = $genericProfileActionScript->getProfileActionConditionInterfaceVector_0();
            }
            $cacheInterface->get_1($anyType);
        } else {
            $this->logUtil->putF_3($this->IMAGE_NOT_AVAILABLE, $this, $this->PROCESS_DATA_WORKER_RESULTS);
        }
    }
    public function process_0(): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->PROCESS);
        $this->startDataWorkers_0();
        $this->processDataWorkerResults_0();
    }
    public function getGenericProfileActions_0(): dynamic {
        return $this->genericProfileActions;
    }
    public function setGenericProfileActions_1(dynamic $genericProfileActions): void {
        $this->genericProfileActions = $genericProfileActions;
    }
}

<<__DynamicallyCallable>>
function jclinit_TestInputAutomationCaptureWorker(): void {
    \org\allbinary\input\automation\module\game\test\TestInputAutomationCaptureWorker::jclinit();
}

