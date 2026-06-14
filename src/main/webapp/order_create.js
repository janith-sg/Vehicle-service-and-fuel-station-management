// Function to set today's date as the default for order_date
window.onload = function() {
    var today = new Date().toISOString().split('T')[0];  // Get today's date in YYYY-MM-DD format
    document.getElementById("order_date").value = today;  // Set today's date as the default for order_date

    // Set the min value for delivery_date to prevent past dates
    document.getElementById("delevery_date").setAttribute("min", today);
}

// Function to validate the delivery date
function validateDeliveryDate() {
    var deliveryDate = document.getElementById("delevery_date").value;
    var today = new Date().toISOString().split('T')[0];  // Get today's date in YYYY-MM-DD format

    if (deliveryDate < today) {
        alert("Error: You cannot select a past delivery date. Please choose a future date.");
        return false;  // Prevent form submission
    }
    return true;  // Allow form submission
}
