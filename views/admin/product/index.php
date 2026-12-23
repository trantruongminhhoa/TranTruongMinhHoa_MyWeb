<h2>Quản lý sản phẩm</h2>
<p>Số lượng sản phẩm: <?= count($products) ?></p>

<?php if (!empty($error)): ?>
    <div class="alert alert-danger">
        <?= htmlspecialchars($error) ?>
    </div>
<?php endif; ?>

<table class="table table-bordered table-hover">
    <thead class="table-light">
        <tr>
            <th>ID</th>
            <th>SKU</th>
            <th>Tên sản phẩm</th>
            <th>Giá</th>
            <th>Số lượng</th>
            <th>Trạng thái</th>
        </tr>
    </thead>
    <tbody>
        <?php foreach ($products as $product): ?>
            <tr>
                <td><?= $product->id ?></td>
                <td><?= htmlspecialchars($product->sku ?? "") ?></td>
                <td><?= htmlspecialchars($product->name) ?></td>
                <td><?= number_format($product->price, 0, ",", ".") ?> đ</td>
                <td><?= $product->quantity ?></td>
                <td><?= $product->status == 1 ? "Hoạt động" : "Ngừng hoạt động" ?></td>
            </tr>
        <?php endforeach; ?>
    </tbody>
</table>
