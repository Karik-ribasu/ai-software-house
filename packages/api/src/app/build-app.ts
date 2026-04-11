import Fastify, { type FastifyInstance } from 'fastify';
import { registerHttp } from '../http/register-http.js';

export async function buildApp(): Promise<FastifyInstance> {
  const app = Fastify({ logger: false });
  await registerHttp(app);
  return app;
}
