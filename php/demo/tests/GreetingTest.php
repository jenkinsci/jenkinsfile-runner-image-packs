<?php

use Demo\Greeting;
use PHPUnit\Framework\TestCase;

class GreetingTest extends TestCase
{
    public function testGreets(): void
    {
        $this->assertSame('Hello, Jenkins!', Greeting::greet('Jenkins'));
    }
}
