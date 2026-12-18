package postgre

import (
	"testing"
	//_ "github.com/lib/pq"
)

func TestNew_Success(t *testing.T) {
	config := Config{
		Host:     "localhost",
		Port:     "5432",
		Username: "dev",
		Password: "dev",
		DBName:   "app",
		SSLMode:  "disable",
	}

	driver, err := New(config)
	if err != nil {
		t.Fatalf("New() failed: %v", err)
	}

	if driver == nil {
		t.Fatal("Expected non-nil driver")
	}

	if driver.db == nil {
		t.Fatal("Expected non-nil database connection")
	}

	driver.Close()
}

func TestNew_InvalidConnection(t *testing.T) {
	config := Config{
		Host:     "invalid-host",
		Port:     "5432",
		Username: "dev",
		Password: "dev",
		DBName:   "app",
		SSLMode:  "disable",
	}

	driver, err := New(config)
	if err == nil {
		t.Fatal("Expected error for invalid connection")
		if driver != nil {
			driver.Close()
		}
	}
}

func TestClose(t *testing.T) {
	config := Config{
		Host:     "localhost",
		Port:     "5432",
		Username: "dev",
		Password: "dev",
		DBName:   "app",
		SSLMode:  "disable",
	}

	driver, err := New(config)
	if err != nil {
		t.Fatalf("New() failed: %v", err)
	}

	err = driver.Close()
	if err != nil {
		t.Fatalf("Close() failed: %v", err)
	}
}

func TestGetDB(t *testing.T) {
	config := Config{
		Host:     "localhost",
		Port:     "5432",
		Username: "dev",
		Password: "dev",
		DBName:   "app",
		SSLMode:  "disable",
	}

	driver, err := New(config)
	if err != nil {
		t.Fatalf("New() failed: %v", err)
	}
	defer driver.Close()

	db := driver.GetDB()
	if db == nil {
		t.Fatal("Expected non-nil database connection")
	}

	driver.Close()
}
