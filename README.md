# Universal Code Sandbox

A **universal sandbox** to safely run programs in **Java, C++, Python**, and other languages inside Docker, similar to an **online judge**.  

It applies **memory, CPU, and time limits**, captures program output, and returns a **verdict**:  
- `AC` → Accepted (program finished successfully)  
- `TLE` → Time Limit Exceeded  
- `RE` → Runtime Error (crash or exception)  

---

## Features

- Run programs safely in an isolated environment
- Limit memory usage (`--memory`) and CPU (`--cpus`)
- Limit execution time (`timeout`)
- Block network access (`--network=none`)
- Capture program output and errors
- Works for **Java, C++, Python**, and more

---

## Project Structure

```

universal-sandbox/
├── Dockerfile      # Docker setup (change base image for your language)
├── run.sh          # Sandbox runner script
├── programs:       # Place your programs here
│   ├── Main.java
│   ├── main.cpp
│   └── main.py

````

---

## Usage

1. **Build Docker image**

```bash
docker build -t universal-sandbox .
````

2. **Run Docker container**

```bash
docker run \
  --rm \
  --memory=128m \
  --cpus="0.5" \
  --network=none \
  universal-sandbox
```

* Output will appear in the terminal
* Errors are captured and reported

---

## Adding Programs

### Important

In `run.sh`, you **must change the compile and run commands** depending on the programming language you use.

---

### Java

Place your program in `Main.java`

Example in `run.sh`:

```bash
TIME_LIMIT=2  # seconds
javac Main.java
timeout ${TIME_LIMIT}s java Main > output.txt 2> error.txt
```

Dockerfile base image for Java:

```dockerfile
FROM eclipse-temurin:17-jdk
WORKDIR /app
COPY . .
RUN chmod +x run.sh
CMD ["./run.sh"]
```

---

### C++

Place your program in `main.cpp`

Example in `run.sh`:

```bash
TIME_LIMIT=2  # seconds
g++ main.cpp -o main
timeout ${TIME_LIMIT}s ./main > output.txt 2> error.txt
```

Dockerfile base image for C++:

```dockerfile
FROM gcc:12.2
WORKDIR /app
COPY . .
RUN chmod +x run.sh
CMD ["./run.sh"]
```

---

### Python

Place your program in `main.py`

Example in `run.sh`:

```bash
TIME_LIMIT=2  # seconds
timeout ${TIME_LIMIT}s python3 main.py > output.txt 2> error.txt
```

Dockerfile base image for Python:

```dockerfile
FROM python:3.11-slim
WORKDIR /app
COPY . .
RUN chmod +x run.sh
CMD ["./run.sh"]
```

---

## Verdicts in `run.sh`

```bash
if [ $? -eq 0 ]; then
    echo "AC"
    cat output.txt
elif [ $? -eq 124 ]; then
    echo "TLE"
else
    echo "RE"
    cat error.txt
fi
```

* `AC` → Program finished successfully
* `TLE` → Time limit exceeded
* `RE` → Runtime error
