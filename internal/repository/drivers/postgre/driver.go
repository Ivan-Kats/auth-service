package postgre

import (
	"database/sql"
	"fmt"
	//_ "github.com/lib/pq"
)

type Driver struct {
	db *sql.DB
}

type Config struct {
	Host     string
	Port     string
	Username string
	Password string
	DBName   string
	SSLMode  string
}

func New(config Config) (*Driver, error) {
	dsn := fmt.Sprintf("host=%s port=%s user=%s password=%s dbname=%s sslmode=%s",
		config.Host, config.Port, config.Username, config.Password, config.DBName, config.SSLMode)

	db, err := sql.Open("postgres", dsn)
	if err != nil {
		return nil, err
	}

	if err := db.Ping(); err != nil {
		return nil, err
	}

	return &Driver{db: db}, nil
}

func (d *Driver) Close() error {
	return d.db.Close()
}

func (d *Driver) GetDB() *sql.DB {
	return d.db
}
