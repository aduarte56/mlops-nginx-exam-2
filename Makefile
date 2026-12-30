build-api:
	docker build -t mlops-sentiment-api-v1 -f ./src/api/v1/Dockerfile .

run-api:
	docker run --rm -d --name sentiment-api -p 8000:8000 mlops-sentiment-api-v1

stop-api:
	docker stop sentiment-api

links:
	@echo "Prometheus: http://localhost:9090"
	@echo "Grafana: http://localhost:3000"

start-project:
	#docker-compose -p mlops up -d --build
	COMPOSE_PROJECT_NAME=mlops docker compose up -d --build

stop-project:
	#docker-compose -p mlops down
	COMPOSE_PROJECT_NAME=mlops docker compose down


run-project:
	# run project
	@echo "Grafana UI: http://localhost:3000"

test-api:
	curl -X POST "https://localhost/predict" \
     -H "Content-Type: application/json" \
     -d '{"sentence": "Oh yeah, that was soooo cool!"}' \
	 --user admin:admin \
     --cacert ./deployments/nginx/certs/nginx.crt;
