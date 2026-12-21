<?php

return [
  'id'                          => 'console',
  'basePath'                    => dirname(__DIR__),
  'controllerNamespace'         => 'over\console\controllers',
  'components'                  => [
    'errorHandler' => [
      'class'                       => 'over\console\ErrorHandler',
    ],
  ]
];
