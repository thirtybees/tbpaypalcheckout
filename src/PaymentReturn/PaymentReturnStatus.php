<?php
/**
 * Copyright (C) 2026-2026 thirty bees
 *
 * NOTICE OF LICENSE
 *
 * This source file is subject to the Academic Free License (AFL 3.0)
 * that is bundled with this package in the file LICENSE.md.
 * It is also available through the world-wide-web at this URL:
 * https://opensource.org/licenses/afl-3.0.php
 * If you did not receive a copy of the license and are unable to
 * obtain it through the world-wide-web, please send an email
 * to license@thirtybees.com so we can send you a copy immediately.
 *
 * @author    thirty bees <modules@thirtybees.com>
 * @copyright 2026-2026 thirty bees
 * @license   Academic Free License (AFL 3.0)
 */

namespace Thirtybees\Module\TbPayPal\PaymentReturn;

use Configuration;
use Order;
use PrestaShopException;

/**
 * Tells what the thank-you page says about the payment of an order
 */
class PaymentReturnStatus
{
    const RECEIVED = 'received';
    const PENDING = 'pending';
    const FAILED = 'failed';
    const CANCELED = 'canceled';
    const REFUNDED = 'refunded';

    /**
     * The customer can open the page again later, so the order can be in any state.
     *
     * @param Order $order
     * @return string one of the class constants
     * @throws PrestaShopException
     */
    public static function fromOrder(Order $order): string
    {
        // These go first: an order that was paid before can still be canceled or refunded
        switch ((int)$order->getCurrentState()) {
            case (int)Configuration::get('PS_OS_ERROR'):
                return static::FAILED;
            case (int)Configuration::get('PS_OS_CANCELED'):
                return static::CANCELED;
            case (int)Configuration::get('PS_OS_REFUND'):
                return static::REFUNDED;
        }

        return $order->hasBeenPaid() ? static::RECEIVED : static::PENDING;
    }
}
