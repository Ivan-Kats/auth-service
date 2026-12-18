package model

import (
	"time"

	"github.com/google/uuid"
)

type Person struct {
	UserID     uuid.UUID  // ID связанного пользователя
	LastName   string     // Фамилия
	FirstName  string     // Имя
	MiddleName string     // Отчество
	BirthDate  *time.Time // Дата рождения; nil, если неизвестна
}
