{**
 * Payment Return Template
 * Displayed on order confirmation page
 *}

{if $tbpaypal_payment_status === 'failed'}

    <div class="box tbpaypal-error">
        <h2 class="h3">{l s='Payment Error' mod='tbpaypalcheckout'}</h2>

        <p>
            {l s='There was an issue processing your PayPal payment.' mod='tbpaypalcheckout'}
        </p>

        <p>
            {l s='Please contact our support team for assistance.' mod='tbpaypalcheckout'}
        </p>
    </div>

{else}

    <div class="box tbpaypal-confirmation">
        {if $tbpaypal_payment_status === 'received'}
            <h2 class="h3">{l s='Payment Confirmation' mod='tbpaypalcheckout'}</h2>
            <p><strong>{l s='Your PayPal payment has been received.' mod='tbpaypalcheckout'}</strong></p>
        {elseif $tbpaypal_payment_status === 'pending'}
            <h2 class="h3">{l s='Payment is being processed' mod='tbpaypalcheckout'}</h2>
            <p><strong>{l s='We have received your order. Your PayPal payment is being processed, you do not need to pay again.' mod='tbpaypalcheckout'}</strong></p>
        {elseif $tbpaypal_payment_status === 'canceled'}
            <h2 class="h3">{l s='Order canceled' mod='tbpaypalcheckout'}</h2>
            <p><strong>{l s='This order has been canceled.' mod='tbpaypalcheckout'}</strong></p>
        {elseif $tbpaypal_payment_status === 'refunded'}
            <h2 class="h3">{l s='Payment refunded' mod='tbpaypalcheckout'}</h2>
            <p><strong>{l s='The payment of this order has been refunded.' mod='tbpaypalcheckout'}</strong></p>
        {/if}

        <p>
            {l s='Order reference:' mod='tbpaypalcheckout'} <strong>{$order->reference}</strong><br>
            {l s='Total amount:' mod='tbpaypalcheckout'} <strong>{displayPrice price=$order->total_paid currency=$order->id_currency}</strong>
        </p>

        {if $tbpaypal_payment_status === 'received' || $tbpaypal_payment_status === 'pending'}
            <p>
                {l s='An email has been sent with your order details.' mod='tbpaypalcheckout'}
            </p>
        {/if}

        <p class="tbpaypal-trademark">
            <small>{l s='PayPal is a registered trademark of PayPal, Inc.' mod='tbpaypalcheckout'}</small>
        </p>
    </div>

{/if}
