FROM python:3.10-slim

WORKDIR /app
RUN apt update && apt install -y git ffmpeg && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu
RUN pip install --no-cache-dir gradio huggingface_hub

RUN git clone https://huggingface.co/spaces/zerogpu-aoti-wan2-2-fp8da-aoti-faster /app
WORKDIR /app

EXPOSE 7860
CMD ["python", "app.py"]
