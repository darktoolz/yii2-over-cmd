# darktoolz/yii2-over-cmd
Smart but very minimal Docker-focused Yii2 console commands extension. GH actions supported.
```bash
composer require darktoolz/yii2-over-cmd
```

## contains
Namespace: `over\console\controllers`.
- `src/console/controllers/CommandController.php`: console command class
- `src/console/ErrorHandler.php`: exception renderer
- `src/config/console.php`: minimal config

## implementation details
- `runAction()` is wrapped in `try-catch` block, exceptions are rendered, process exits with `ExitCode::UNSPECIFIED_ERROR`
- return values always converted to valid ExitCode:
  - `falsy` result to `ExitCode::UNSPECIFIED_ERROR`
  - `truthy` to `ExitCode::OK`
  - throwing exception or returning falsy value in `HEALTHCHECK` scripts is always correctly handled

This is totally suitable behavior for Docker-based systems, as effectively stops dependant `docker ...` command chains.
- `ErrorHandler` inherits `\yii\console\ErrorHandler` but redefines renderer as public function
- colorized default outputs

Alpine-based [Dockerfile](Dockerfile) included. Tested on `7.4`...`8.x-latest` PHP.

## usage
Extend `over\console\controllers\CommandController` to create your cmd action.

See [darktoolz/yii2-over-tester](https://github.com/darktoolz/yii2-over-tester) as example implementation.

## have fun
To meet Robocop run:
```bash
composer run-script test
```

Internally this executes `HelloController` index action using `Yii` default console script:
```bash
yii hello --appconfig=src/config/console.php
```

No additional files, scripts, or binaries required.
