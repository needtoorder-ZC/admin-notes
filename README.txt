Notes for Zen Cart for 1.5.6 and above 
Version 1.2
Author: Scott Wilson
https://www.thatsoftwareguy.com 
Zen Forum PM swguy

Donations welcome at https://www.thatsoftwareguy.com/donate.html 

Even more information on this contribution is provided in
https://www.thatsoftwareguy.com/zencart_notes.html

No warranties expressed or implied; use at your own risk.

History: 
1.2  07/02/2023 - Fixes for Zen Cart 1.5.8, documentation. 
1.1  05/01/2023 - Updates for Zen Cart 1.5.8
1.0  02/01/2022 - First Release 
--------------------------------------------------
Overview: 
Notes allows you to add private notes to customer, order and product records.

--------------------------------------------------

Installation Instructions: 
0. Back up everything!  Try this in a test environment prior to installing
it on a live shop.

1. Unzip the file you have received.  

2. Run notes.sql in Admin > Tools > Install SQL Patches  

3. Copy the contents of the admin folder to the admin directory 
of your shop.  

4. Make changes as described below for your version of Zen Cart.

5. If you wish to disable notes for any products, orders or customers, modify 
./admin/includes/classes/observers/NotesObserver.php and update the constants at the top of the class. 

-------------------------------------------------------
** Changes for Zen Cart 1.5.8 and Above 
- No changes required 

-------------------------------------------------------
** Changes for Zen Cart 1.5.7 
157-1) Edit admin/orders.php and search for 
NOTIFY_ADMIN_ORDERS_DEFAULT_ACTION 

add $action as the final parameter to this call, so now the line is:

        $zco_notifier->notify('NOTIFY_ADMIN_ORDERS_DEFAULT_ACTION', $oID, $order, $action);

157-2) Moving customer notes up to the Personal block:
Make these changes in admin/customers.php 
- In Zen Cart 1.5.7c, move lines 717-743 up to below line 691.  

Note that this change is not required, it is only recommended; as long as
you have Admin > Configuration > Customer Details > Company set to true, 
the customer notes will still appear, just in the Company block instead 
of the Personal block.  If you do not have Company set to true, the 
change is required. 

-------------------------------------------------------
** Changes for Zen Cart 1.5.6
First, add the notifiers from 1.5.7: 
156-1) admin/includes/modules/update_product.php
on line 119 add 
  $zco_notifier->notify('NOTIFY_MODULES_UPDATE_PRODUCT_END', array('action' => $action, 'products_id' => $products_id));

156-2) admin/includes/modules/product/collect_info.php
after line 262, 

<?php
    // -----
    // Give an observer the chance to supply some additional product-related inputs.  Each
    // entry in the $extra_product_inputs returned contains:
    //
    // array(
    //    'label' => array(
    //        'text' => 'The label text',   (required)
    //        'field_name' => 'The name of the field associated with the label', (required)
    //        'addl_class' => {Any additional class to be applied to the label} (optional)
    //        'parms' => {Any additional parameters for the label, e.g. 'style="font-weight: 700;"} (optional)
    //    ),
    //    'input' => 'The HTML to be inserted' (required)
    // )
    //
    // Note: The product's type can be found in the 'product_type' element of the passed $pInfo object.
    //
    $extra_product_inputs = [];
    $zco_notifier->notify('NOTIFY_ADMIN_PRODUCT_COLLECT_INFO_EXTRA_INPUTS', $pInfo, $extra_product_inputs);
    if (!empty($extra_product_inputs)) {
        foreach ($extra_product_inputs as $extra_input) {
            $addl_class = (isset($extra_input['label']['addl_class'])) ? (' ' . $extra_input['label']['addl_class']) : '';
            $parms = (isset($extra_input['label']['parms'])) ? (' ' . $extra_input['label']['parms']) : '';
?>
            <div class="form-group">
                <?php echo zen_draw_label($extra_input['label']['text'], $extra_input['label']['field_name'], 'class="col-sm-3 control-label' . $addl_class . '"' . $parms); ?>
                <div class="col-sm-9 col-md-6"><?php echo $extra_input['input']; ?></div>
            </div>
<?php
        }
    }
?>

156-3) in admin/orders.php after line 720 

<?php
    $additional_content = false;
    $zco_notifier->notify('NOTIFY_ADMIN_ORDERS_AFTER_STATUS_LISTING', $oID, $additional_content);
    if ($additional_content !== false) {
?>
        <div class="row noprint"><?php echo $additional_content; ?></div>
<?php
    }
?>

156-4) Edit admin/orders.php and search for 
NOTIFY_ADMIN_ORDERS_DEFAULT_ACTION 

add $action as the final parameter to this call, so now the line is: 

        $zco_notifier->notify('NOTIFY_ADMIN_ORDERS_DEFAULT_ACTION', $oID, $order, $action);

156-5) in admin/customers.php 
- In Zen Cart 1.5.7, move lines 723-751 up to below line 697


