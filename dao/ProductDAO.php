<?php

require_once __DIR__ . "/../config/DatabasePDO.php";
require_once __DIR__ . "/../models/Product.php";

class ProductDAO
{
    private PDO $conn;

    public function __construct()
    {
        $this->conn = DatabasePDO::getConnection();
    }

    public function getAll(): array
    {
        $stmt = $this->conn->query("SELECT * FROM products ORDER BY id DESC");
        $items = [];

        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
            $items[] = $this->map($row);
        }

        return $items;
    }

    private function map(array $row): Product
    {
        $product = new Product($row["name"], (int)$row["category_id"]);
        $product->id = (int)$row["id"];
        $product->brandId = $row["brand_id"] === null ? null : (int)$row["brand_id"];
        $product->sku = $row["sku"];
        $product->slug = $row["slug"];
        $product->price = (float)$row["price"];
        $product->salePrice = $row["sale_price"] === null ? null : (float)$row["sale_price"];
        $product->quantity = (int)$row["quantity"];
        $product->image = $row["image"];
        $product->description = $row["description"];
        $product->isFeatured = (int)$row["is_featured"];
        $product->status = (int)$row["status"];
        $product->createdAt = $row["created_at"];
        $product->updatedAt = $row["updated_at"];

        return $product;
    }
}
