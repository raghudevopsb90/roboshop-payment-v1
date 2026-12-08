.PHONY: build run docker-build clean

component = payment

build:
	pip install -r requirements.txt

run:
	AMQP_HOST=localhost CART_URL=http://localhost:8003 USER_URL=http://localhost:8001 uvicorn main:app --host 0.0.0.0 --port 8005 --reload

docker-build:
	docker build -t 633788536644.dkr.ecr.us-east-1.amazonaws.com/$(component) .
	docker push 633788536644.dkr.ecr.us-east-1.amazonaws.com/$(component)

clean:
	find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true

helm-install:
	helm repo add roboshop s3://rdb90-helm/ --force-update
	helm repo update
	helm upgrade -i $(component) roboshop/roboshop -f helm/$(env).yaml
