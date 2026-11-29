public class AgriEdgeOrderShipmentHelper {

    public static void processOrders(Set<Id> orderIds) {

        if (orderIds == null || orderIds.isEmpty()) {
            return;
        }

        List<AgriEdge_Shipment__c> shipmentsToInsert =
            new List<AgriEdge_Shipment__c>();

        List<AgriEdge_Shipment__c> shipmentsToUpdate =
            new List<AgriEdge_Shipment__c>();

        List<AgriEdge_Order__c> ordersToUpdate =
            new List<AgriEdge_Order__c>();

        List<AgriEdge_OrderItem__c> orderItemsToDelete =
            new List<AgriEdge_OrderItem__c>();

        List<AgriEdge_Shipment__c> shipmentsToDelete =
            new List<AgriEdge_Shipment__c>();

        List<AgriEdge_Order__c> updatedOrders = [
            SELECT Id, Payment_Status__c, Order_Status__c
            FROM AgriEdge_Order__c
            WHERE Id IN :orderIds
        ];

        Map<Id, AgriEdge_Shipment__c> existingShipments =
            new Map<Id, AgriEdge_Shipment__c>();

        for (AgriEdge_Shipment__c shipment : [
            SELECT Id, Order__c, Status__c
            FROM AgriEdge_Shipment__c
            WHERE Order__c IN :orderIds
        ]) {
            existingShipments.put(shipment.Order__c, shipment);
        }

        Map<Id, List<AgriEdge_OrderItem__c>> existingOrderItems =
            new Map<Id, List<AgriEdge_OrderItem__c>>();

        for (AgriEdge_OrderItem__c orderItem : [
            SELECT Id, Order__c
            FROM AgriEdge_OrderItem__c
            WHERE Order__c IN :orderIds
        ]) {
            if (!existingOrderItems.containsKey(orderItem.Order__c)) {
                existingOrderItems.put(
                    orderItem.Order__c,
                    new List<AgriEdge_OrderItem__c>()
                );
            }

            existingOrderItems.get(orderItem.Order__c).add(orderItem);
        }

        for (AgriEdge_Order__c order : updatedOrders) {

            if (order.Payment_Status__c == 'Paid' &&
                order.Order_Status__c != 'Delivered') {

                order.Order_Status__c = 'Delivered';
                ordersToUpdate.add(order);
            }
            else if (order.Payment_Status__c == 'Pending') {

                if (order.Order_Status__c != 'Processing') {
                    order.Order_Status__c = 'Processing';
                    ordersToUpdate.add(order);
                }
            }
            else if (order.Payment_Status__c == 'Failed') {

                order.Order_Status__c = 'Canceled';
                ordersToUpdate.add(order);

                if (existingOrderItems.containsKey(order.Id)) {
                    orderItemsToDelete.addAll(
                        existingOrderItems.get(order.Id)
                    );
                }

                if (existingShipments.containsKey(order.Id)) {
                    shipmentsToDelete.add(
                        existingShipments.get(order.Id)
                    );
                }
            }

            if (order.Order_Status__c == 'Processing' &&
                !existingShipments.containsKey(order.Id)) {

                AgriEdge_Shipment__c newShipment =
                    new AgriEdge_Shipment__c(
                        Order__c = order.Id,
                        Tracking_Number__c = 'TEST_' + order.Id,
                        Status__c = 'Pending'
                    );

                shipmentsToInsert.add(newShipment);
            }
            else if (order.Order_Status__c == 'Shipped' ||
                     order.Order_Status__c == 'Delivered') {

                if (existingShipments.containsKey(order.Id)) {

                    AgriEdge_Shipment__c shipmentToUpdate =
                        existingShipments.get(order.Id);

                    shipmentToUpdate.Status__c =
                        (order.Order_Status__c == 'Shipped')
                        ? 'In Transit'
                        : 'Delivered';

                    shipmentsToUpdate.add(shipmentToUpdate);
                }
            }
        }

        if (!ordersToUpdate.isEmpty()) {
            update ordersToUpdate;
        }

        if (!shipmentsToInsert.isEmpty()) {
            insert shipmentsToInsert;
        }

        if (!shipmentsToUpdate.isEmpty()) {
            update shipmentsToUpdate;
        }

        if (!orderItemsToDelete.isEmpty()) {
            delete orderItemsToDelete;
        }

        if (!shipmentsToDelete.isEmpty()) {
            delete shipmentsToDelete;
        }
    }
}