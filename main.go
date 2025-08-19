package main

import (
	"fmt"
	"log"
	"net/http"
)

func helloHandler(w http.ResponseWriter, r *http.Request) {
	fmt.Fprintln(w, "Olá, mundo! 🚀")
}

func main() {
	http.HandleFunc("/hello", helloHandler)
	fmt.Println("API rodando na porta 8080...")
	log.Fatal(http.ListenAndServe(":8080", nil))
}
