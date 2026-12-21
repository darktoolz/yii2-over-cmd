<?php

namespace over\console\controllers;

class ErrorHandler extends \yii\console\ErrorHandler {
  public static function printException($e) { $class=get_called_class(); return (new $class())->renderException($e); }
}
