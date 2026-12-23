<?php
$currentPage = $_GET["page"] ?? "dashboard";
$menu = [
    "dashboard" => "Tổng quan",
    "category"  => "Quản lý danh mục",
    "brand"     => "Quản lý thương hiệu",
    "product"   => "Quản lý sản phẩm",
    "user"      => "Quản lý người dùng",
];
?>
<nav class="list-group list-group-flush admin-menu p-2">
    <?php foreach ($menu as $page => $label): ?>
        <a href="index.php?page=<?= $page ?>"
           class="list-group-item list-group-item-action <?= $currentPage === $page ? "active" : "" ?>">
            <?= $label ?>
        </a>
    <?php endforeach; ?>
</nav>
