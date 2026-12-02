// Generated Code Do Not Modify
namespace org\allbinary\data\tree\dom\document;

class DomDocumentFileHelper extends \java\lang\Object_ {
    public static bool $jci_DomDocumentFileHelper = false;

    public static function jclinit(): void {
        if (self::$jci_DomDocumentFileHelper) {
            return;
        }
        self::$jci_DomDocumentFileHelper = true;
    }

    public function initFields_DomDocumentFileHelper(): this {
        return $this;
    }
    public function jinit_DomDocumentFileHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DomDocumentFileHelper();
        return $this;
    }
    public static function createDocument_1(dynamic $xmlFile): dynamic {
        try {
            return \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_1(\org\allbinary\logic\io\AbFileInputStream::createFromAbFile_1($xmlFile));
        } catch (\Throwable $jxN69969) {
            $jcN69969 = \JR::caught($jxN69969);
            if (($jcN69969 is \java\lang\Exception)) {
                $e = $jcN69969;
            throw \JR::t($e);
            } else {
                throw $jxN69969;
            }
        }
    }
    public static function save_2(dynamic $file, dynamic $document): void {
        $dataOutputStream = \JR::nul();
        try {
            $copyTransformerFactory = \javax\xml\transform\TransformerFactory::newInstance_0();
            $copyTransformer = $copyTransformerFactory->newTransformer_0();
            $domSource = (new \javax\xml\transform\dom\DOMSource())->jinit_DOMSource_1($document);
            if ($file->isFile_0()) {
                $file->delete_0();
            }
            $file->createNewFile_0();
            $dataOutputStream = \org\allbinary\logic\io\DataOutputStreamFactory::getInstance_0()->getInstanceForAbFile_1($file);
            $streamResult = (new \javax\xml\transform\stream\StreamResult())->jinit_StreamResult_1($dataOutputStream);
            $copyTransformer->transform_2($domSource, $streamResult);
            $dataOutputStream->flush_0();
        } catch (\Throwable $jxN70177) {
            $jcN70177 = \JR::caught($jxN70177);
            if (($jcN70177 is \java\lang\Exception)) {
                $e = $jcN70177;
            throw \JR::t($e);
            } else {
                throw $jxN70177;
            }
        } finally {
            \org\allbinary\logic\io\StreamUtil::getInstance_0()->close_1($dataOutputStream);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_DomDocumentFileHelper(): void {
    \org\allbinary\data\tree\dom\document\DomDocumentFileHelper::jclinit();
}

