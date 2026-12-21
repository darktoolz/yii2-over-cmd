<?php

namespace over\console\controllers;

class HelloController extends CommandController {
  public function actionIndex() {
    $this->printOk('Robocop is ready to kill. Press Enter to KILL your wife!');
  }
}
