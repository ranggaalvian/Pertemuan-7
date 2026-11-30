#!/bin/bash
# Uji cepat via curl (jalankan server dulu: npm run dev)
B=http://localhost:3000/api/items
echo "--- a. GET semua";   curl -s $B; echo
echo "--- b. GET by id";   curl -s $B/1; echo
echo "--- c. POST";        curl -s -X POST $B -H "Content-Type: application/json" -d '{"nama":"Keyboard","harga":300000}'; echo
echo "--- d. PUT";         curl -s -X PUT $B/1 -H "Content-Type: application/json" -d '{"harga":7500000}'; echo
echo "--- e. DELETE";      curl -s -X DELETE $B/2; echo
echo "--- Uji error: GET id tidak ada (404)"; curl -s -w " [HTTP %{http_code}]" $B/99; echo
echo "--- Uji error: POST tanpa nama (400)";  curl -s -w " [HTTP %{http_code}]" -X POST $B -H "Content-Type: application/json" -d '{"harga":1000}'; echo
