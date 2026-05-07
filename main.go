package main

import (
	"fmt"
	"log"
	"net/http"
)

func health(w http.ResponseWriter, r *http.Request) {
	w.WriteHeader(http.StatusOK)
	w.Write([]byte("OK"))
}

func home(w http.ResponseWriter, r *http.Request) {
	w.Write([]byte("MuchTodo API Running"))
}

func main() {
	port := "8080"

	http.HandleFunc("/health", health)
	http.HandleFunc("/", home)

	fmt.Println("Server running on port", port)

	log.Fatal(http.ListenAndServe(":"+port, nil))
}