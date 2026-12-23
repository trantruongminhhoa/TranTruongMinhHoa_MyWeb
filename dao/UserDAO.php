<?php

require_once __DIR__ . "/../config/DatabasePDO.php";
require_once __DIR__ . "/../models/User.php";

class UserDAO
{
    private PDO $conn;

    public function __construct()
    {
        $this->conn = DatabasePDO::getConnection();
    }

    public function getAll(): array
    {
        $stmt = $this->conn->query("SELECT * FROM users ORDER BY id DESC");
        $items = [];

        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
            $items[] = $this->map($row);
        }

        return $items;
    }

    public function getById(int $id): ?User
    {
        $stmt = $this->conn->prepare("SELECT * FROM users WHERE id = :id");
        $stmt->execute(["id" => $id]);
        $row = $stmt->fetch(PDO::FETCH_ASSOC);

        return $row ? $this->map($row) : null;
    }

    public function insert(User $user, string $password): bool
    {
        $user->passwordHash = password_hash($password, PASSWORD_DEFAULT);

        $sql = "INSERT INTO users (fullname, username, email, phone, address, avatar, role, status, password_hash)
                VALUES (:fullname, :username, :email, :phone, :address, :avatar, :role, :status, :password_hash)";
        $stmt = $this->conn->prepare($sql);

        return $stmt->execute([
            "fullname" => $user->fullname,
            "username" => $user->username,
            "email" => $user->email,
            "phone" => $user->phone,
            "address" => $user->address,
            "avatar" => $user->avatar,
            "role" => $user->role,
            "status" => $user->status,
            "password_hash" => $user->passwordHash
        ]);
    }

    // Mật khẩu mới để null hoặc rỗng thì giữ mật khẩu cũ
    public function update(User $user, ?string $newPassword = null): bool
    {
        $set = "fullname = :fullname, username = :username, email = :email, phone = :phone, address = :address, avatar = :avatar, role = :role, status = :status";
        $params = [
            "fullname" => $user->fullname,
            "username" => $user->username,
            "email" => $user->email,
            "phone" => $user->phone,
            "address" => $user->address,
            "avatar" => $user->avatar,
            "role" => $user->role,
            "status" => $user->status,
            "id" => $user->id
        ];

        if ($newPassword !== null && $newPassword !== "") {
            $user->passwordHash = password_hash($newPassword, PASSWORD_DEFAULT);
            $set .= ", password_hash = :password_hash";
            $params["password_hash"] = $user->passwordHash;
        }

        $stmt = $this->conn->prepare("UPDATE users SET $set WHERE id = :id");

        return $stmt->execute($params);
    }

    public function delete(int $id): bool
    {
        $stmt = $this->conn->prepare("DELETE FROM users WHERE id = :id");
        $stmt->execute(["id" => $id]);

        return $stmt->rowCount() > 0;
    }

    private function map(array $row): User
    {
        $user = new User($row["fullname"], $row["username"], $row["email"]);
        $user->id = (int)$row["id"];
        $user->passwordHash = $row["password_hash"];
        $user->phone = $row["phone"];
        $user->address = $row["address"];
        $user->avatar = $row["avatar"];
        $user->role = $row["role"];
        $user->status = (int)$row["status"];
        $user->createdAt = $row["created_at"];
        $user->updatedAt = $row["updated_at"];

        return $user;
    }
}
