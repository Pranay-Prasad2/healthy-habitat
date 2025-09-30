<?php
include("../navbar.php");
include("../db.php");

if (!isset($_SESSION['role']) || $_SESSION['role'] != 'business') {
    header("Location: /healthy_habitat/index.php");
}

if (isset($_SESSION['message'])) {
    echo '
    <div class="toast-container position-fixed bottom-0 end-0 p-3">
        <div id="messageToast" class="toast fade show" role="alert" aria-live="assertive" aria-atomic="true">
            <div class="toast-header">
                <strong class="me-auto">Action Status</strong>
                <button type="button" class="btn-close" data-bs-dismiss="toast" aria-label="Close"></button>
            </div>
            <div class="toast-body">
                ' . $_SESSION['message'] . '
            </div>
        </div>
    </div>';

    // Clear the message after displaying it
    unset($_SESSION['message']);
}

// Fetch business info
$b_id = $_SESSION["b_id"] ?? '';

$fetch_business = "SELECT b.business_name,b.business_email,b.business_description,a.area_name FROM business b JOIN area a ON b.area_id = a.area_id WHERE business_id = ?";
$stmt = mysqli_prepare($conn, $fetch_business);
mysqli_stmt_bind_param($stmt, "i", $b_id);
mysqli_stmt_execute($stmt);
$business_result = mysqli_stmt_get_result($stmt);
$business_info = mysqli_fetch_assoc($business_result);

// Fetch products
$fetch_products = "SELECT * FROM product p WHERE p.business_id = ?";
$stmt = mysqli_prepare($conn, $fetch_products);
mysqli_stmt_bind_param($stmt, "i", $b_id);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);
?>
<br>

<div class="container mt-3">
    <!-- Business Information -->
    <div class="card shadow p-3 mb-4">
        <h3 class="mb-3">Business Information</h3>
        <p><strong>Name:</strong> <?php echo htmlspecialchars($business_info['business_name']); ?></p>
        <p><strong>Email:</strong> <?php echo htmlspecialchars($business_info['business_email']); ?></p>
        <p><strong>Description:</strong> <?php echo htmlspecialchars($business_info['business_description']); ?></p>
        <p><strong>Location:</strong> <?php echo htmlspecialchars($business_info['area_name']); ?></p>
    </div>

    <!-- Add Product Button -->
    <div class="mb-4">
        <a href="/healthy_habitat/crud/add-products.php" class="btn btn-primary">Add Product/Service</a>
    </div>

    <!-- Products -->
    <h3 class="mb-4">Your Products/Services</h3>

    <div class="row row-cols-1 row-cols-md-3 row-cols-lg-4 g-4">
        <?php while ($product_row = mysqli_fetch_assoc($result)) { ?>
            <div class="col">
                <div class="card h-100 shadow-sm">
                    <img class="card-img-top" src="../assets/products/<?php echo !empty(trim($product_row['product_image'])) ? $product_row['product_image'] : 'products.jpg'; ?>" alt="<?php echo htmlspecialchars($product_row['product_name']); ?>" style="height: 180px; object-fit: cover;">
                    <div class="card-body">
                        <h5 class="card-title"><?php echo htmlspecialchars($product_row["product_name"]); ?></h5>
                        <p class="card-text"><?php echo htmlspecialchars($product_row["product_desc"]); ?></p>
                        <p class="card-text"><strong>Price:</strong> $<?php echo htmlspecialchars($product_row["product_price"]); ?></p>
                    </div>
                    <div class="card-footer text-center">
                        <a href="/healthy_habitat/crud/update-product.php?product_id=<?php echo $product_row['product_id']; ?>" class="btn btn-outline-primary btn-sm">Update</a>
                        <button class="btn btn-outline-danger btn-sm" data-bs-toggle="modal" data-bs-target="#deleteModal" data-product-id="<?php echo $product_row['product_id']; ?>">Delete</button>
                    </div>
                </div>
            </div>
        <?php } ?>
    </div>
</div>

<!-- Delete Confirmation Modal -->
<div class="modal fade" id="deleteModal" tabindex="-1" aria-labelledby="deleteModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="deleteModalLabel">Confirm Deletion</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                Are you sure you want to delete this product? This action cannot be undone.
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <a id="deleteProductButton" href="" class="btn btn-danger">Delete</a>
            </div>
        </div>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        var deleteButtons = document.querySelectorAll('.btn-outline-danger');
        deleteButtons.forEach(function(button) {
            button.addEventListener('click', function(event) {
                var productId = event.target.getAttribute('data-product-id');
                if (productId) {
                    var deleteUrl = '/healthy_habitat/crud/delete-product.php?product_id=' + productId;
                    document.getElementById('deleteProductButton').setAttribute('href', deleteUrl);
                } else {
                    console.log('No product ID found.');
                }
            });
        });
    });
</script>

<?php
include("../footer.php");
?>
