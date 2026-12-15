// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\queue;

class BasicEmailQueue extends \org\allbinary\logic\util\queue\BasicQueue implements \org\allbinary\logic\communication\smtp\queue\EmailQueueInterface {
    public dynamic $logUtil = null;
    public static bool $jci_BasicEmailQueue = false;
    public static dynamic $instance = null;
    public static dynamic $basicEmailQueue = null;

    public static function jclinit(): void {
        if (self::$jci_BasicEmailQueue) {
            return;
        }
        self::$jci_BasicEmailQueue = true;
        self::$instance = (new \org\allbinary\logic\communication\smtp\queue\BasicEmailQueue())->jinit_BasicEmailQueue_0();
    }

    public function initFields_BasicEmailQueue(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_BasicEmailQueue_0(): this {
        $this->jinit_BasicQueue_0();
        $this->initFields_BasicEmailQueue();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((self::$basicEmailQueue === null)) {
            self::$basicEmailQueue = (new \org\allbinary\logic\communication\smtp\queue\BasicEmailQueue())->jinit_BasicEmailQueue_0();
        }
        return self::$basicEmailQueue;
    }
    public function offer_1_EmailInterface(dynamic $emailInterface): bool {
        $this->offer_1($emailInterface);
        $this->post_1($emailInterface);
        return true;
    }
    public function remove_1_EmailInterface(dynamic $emailInterface): void {
        $this->remove_1($emailInterface);
    }
    public function remove_0(): dynamic {
        return null;
    }
    public function post_1(dynamic $emailInterface): void {
        if ($this->send_1($emailInterface)) {
            $this->remove_1($emailInterface);
            $this->processAllUnsent_0();
        }
    }
    public function processAllUnsent_0(): void {
        $size = $this->queueVector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $emailInterface = $this->queueVector->get_1($index);
            if ($this->send_1($emailInterface)) {
                $this->remove_1($emailInterface);
                $this->processAllUnsent_0();
            }
        }
    }
    public function send_1(dynamic $emailInterface): bool {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGING)) {
                $this->logUtil->putF_3(('Sending: ' . \JR::s($emailInterface->log_0())), $this, 'send');
            }
            \javax\mail\Transport::send_1($emailInterface->getMimeMessage_0());
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGING)) {
                $this->logUtil->putF_3(('Email Send Debug: ' . \JR::s($emailInterface->getDebugInfo_0())), $this, 'send');
            }
            return true;
        } catch (\Throwable $jxN69501) {
            $jcN69501 = \JR::caught($jxN69501);
            if (($jcN69501 is \java\lang\Exception)) {
                $e = $jcN69501;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGING)) {
                $this->logUtil->put_4(('Failed Email Send Debug: ' . \JR::s($emailInterface->getDebugInfo_0())), $this, 'send', $e);
            }
            return false;
            } else {
                throw $jxN69501;
            }
        }
    }
    public function offer_1_Any(dynamic $a1): bool {
        return \JR::dyn((new \ReflectionMethod(parent::class, 'offer_1'))->invoke($this, $a1));
    }
    public function offer_1(dynamic $a1): bool {
        if ((\JR::isA($a1, 'EmailInterface') || $a1 === null)) {
            return $this->offer_1_EmailInterface($a1);
        }
        return $this->offer_1_Any($a1);
    }
    public function remove_1_Any(dynamic $a1): void {
        (new \ReflectionMethod(parent::class, 'remove_1'))->invoke($this, $a1);
    }
    public function remove_1(dynamic $a1): void {
        if ((\JR::isA($a1, 'EmailInterface') || $a1 === null)) {
            $this->remove_1_EmailInterface($a1); return;
        }
        $this->remove_1_Any($a1); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicEmailQueue(): void {
    \org\allbinary\logic\communication\smtp\queue\BasicEmailQueue::jclinit();
}

