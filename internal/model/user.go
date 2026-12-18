package model

import "github.com/google/uuid"

type User struct {
	Person
	ID       uuid.UUID
	Email    string
	Phone    string // Номер телефона
	Password string // Хэш пароля
	Status   string // Статус пользователя (например, "active", "inactive")
	Role     string // Роль пользователя (например, "admin", "user")
}
