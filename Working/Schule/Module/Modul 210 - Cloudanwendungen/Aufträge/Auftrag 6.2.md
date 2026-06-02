#Container #YAML
1. Erstellen Sie einen neuen Ordner und kopieren Sie die HTML Seite aus Auftrag 1.1 und das Dockerfile aus Auftrag 3.2.
2. Ersetzen Sie das Baseimage "[nginx](https://hub.docker.com/_/nginx)" mit "[nginxinc/nginx-unprivileged](https://hub.docker.com/r/nginxinc/nginx-unprivileged)".
3. Builden und testen Sie den Container, sodass dieser die Webseite auf Port 8080 publiziert.
4. Pushen Sie den Container in die Github Container Registry:  
    ```
    docker build -t ghcr.io/<Github Username>/html-page:v1 .  
    docker push ghcr.io/<Github Username>/html-page:v1
    ```
5. Erstellen Sie ein [Deployment](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/) für den Container, wie Sie es in Auftrag 4.2 gelernt haben. Und applizieren Sie dieses:    
    ```
    oc apply -f deployment.yaml
    ```
6. Fügen Sie dem Deployment folgenden Service und Route hinzu und applizieren Sie das File erneut:
```

---  
apiVersion: v1  
kind: Service  
metadata:  
  labels:  
    app: m210-page  
  name: m210-page  
spec:  
  ports:  
  - name: 8080-tcp  
    port: 8080  
    protocol: TCP  
    targetPort: 8080  
  selector:  
    app: m210-page  
  sessionAffinity: None  
  type: ClusterIP  
---  
apiVersion: route.openshift.io/v1  
kind: Route  
metadata:  
  labels:  
    app: m210-page  
  name: m210-page  
spec:  
  port:  
    targetPort: 8080-tcp  
  to:  
    kind: Service  
    name: m210-page  
  tls:  
    termination: edge     
    insecureEdgeTerminationPolicy: Redirect  
   ```

1. Rufen Sie die erstellte Route ab und testen Sie die Webseite:  
    ```
    oc get routes
    ```