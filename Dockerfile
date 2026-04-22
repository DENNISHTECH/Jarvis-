FROM node:22-slim
RUN npm install -g openclaw cashclaw
ENV TELEGRAM_BOT_TOKEN=8727443697:AAErUnLcRnmIT9vsFd1jHRYlZ-345vJibfc
ENV GOOGLE_GENERATIVE_AI_API_KEY=AIzaSyAi0G2pqZfYmPVQaL9sHqu6H2wUYihieac
ENV OPENCLAW_AGENT_MODEL=google/gemini-2.0-flash
ENV OPENCLAW_GATEWAY_HOST=0.0.0.0
ENV OPENCLAW_GATEWAY_PORT=10000
EXPOSE 10000
CMD ["sh", "-c", "openclaw gateway run --allow-unconfigured"]
