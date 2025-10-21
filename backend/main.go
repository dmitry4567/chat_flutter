package main

import (
	"encoding/json"
	"log"
	"net/http"
	"sync"
	"time"

	"github.com/gorilla/websocket"
	"github.com/rs/cors"
)

var upgrader = websocket.Upgrader{
	CheckOrigin: func(r *http.Request) bool {
		return true
	},
}

type Message struct {
	ID        string    `json:"id"`
	Username  string    `json:"username"`
	Text      string    `json:"text"`
	Timestamp time.Time `json:"timestamp"`
}

type Client struct {
	conn     *websocket.Conn
	username string
}

type ChatServer struct {
	clients    map[*Client]bool
	broadcast  chan Message
	register   chan *Client
	unregister chan *Client
	messages   []Message
	mutex      sync.RWMutex
}

func NewChatServer() *ChatServer {
	return &ChatServer{
		clients:    make(map[*Client]bool),
		broadcast:  make(chan Message),
		register:   make(chan *Client),
		unregister: make(chan *Client),
		messages:   make([]Message, 0),
	}
}

func (s *ChatServer) run() {
	for {
		select {
		case client := <-s.register:
			s.clients[client] = true
			log.Printf("Client connected: %s", client.username)

		case client := <-s.unregister:
			if _, ok := s.clients[client]; ok {
				delete(s.clients, client)
				client.conn.Close()
				log.Printf("Client disconnected: %s", client.username)
			}

		case message := <-s.broadcast:
			s.mutex.Lock()
			s.messages = append(s.messages, message)
			s.mutex.Unlock()

			for client := range s.clients {
				err := client.conn.WriteJSON(message)
				if err != nil {
					log.Printf("Error writing message: %v", err)
					client.conn.Close()
					delete(s.clients, client)
				}
			}
		}
	}
}

func (s *ChatServer) handleWebSocket(w http.ResponseWriter, r *http.Request) {
	conn, err := upgrader.Upgrade(w, r, nil)
	if err != nil {
		log.Printf("WebSocket upgrade error: %v", err)
		return
	}

	username := r.URL.Query().Get("username")
	if username == "" {
		username = "Anonymous"
	}

	client := &Client{
		conn:     conn,
		username: username,
	}

	s.register <- client

	defer func() {
		s.unregister <- client
	}()

	for {
		var messageData map[string]interface{}
		err := conn.ReadJSON(&messageData)
		if err != nil {
			log.Printf("WebSocket read error: %v", err)
			break
		}

		// Создаем новое сообщение
		message := Message{
			ID:        generateID(),
			Username:  client.username,
			Text:      messageData["text"].(string),
			Timestamp: time.Now(),
		}

		log.Printf("Received message from %s: %s", message.Username, message.Text)

		s.broadcast <- message
	}
}

func (s *ChatServer) handleGetMessages(w http.ResponseWriter, r *http.Request) {
	s.mutex.RLock()
	defer s.mutex.RUnlock()

	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(s.messages)
}

func generateID() string {
	return time.Now().Format("20060102150405") + "-" + randomString(6)
}

func randomString(length int) string {
	chars := "abcdefghijklmnopqrstuvwxyz0123456789"
	result := make([]byte, length)
	for i := range result {
		result[i] = chars[time.Now().UnixNano()%int64(len(chars))]
	}
	return string(result)
}

func main() {
	chatServer := NewChatServer()
	go chatServer.run()

	mux := http.NewServeMux()
	mux.HandleFunc("/ws", chatServer.handleWebSocket)
	mux.HandleFunc("/messages", chatServer.handleGetMessages)

	// Настройка CORS
	c := cors.New(cors.Options{
		AllowedOrigins:   []string{"*"},
		AllowedMethods:   []string{"GET", "POST", "PUT", "DELETE", "OPTIONS"},
		AllowedHeaders:   []string{"*"},
		AllowCredentials: true,
	})

	handler := c.Handler(mux)

	log.Println("Chat server starting on :8080")
	log.Fatal(http.ListenAndServe(":8080", handler))
}
