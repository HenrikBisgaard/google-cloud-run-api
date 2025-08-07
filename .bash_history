dir
gcloud run deploy simple-api   --source .   --platform managed   --region us-central1   --allow-unauthenticated
gcloud run deploy simple-api   --source .   --platform managed   --region us-central1   --allow-unauthenticated
echo $DEVSHELL_PROJECT_ID
gcloud config list
gcloud init
gcloud run deploy simple-api   --source .   --platform managed   --region us-central1   --allow-unauthenticated
gcloud run deploy simple-api   --source .   --platform managed   --region us-central1   --ingress internal   --allow-unauthenticated
git init
