import express from 'express';
import helmet from 'helmet';

const app = express();
app.use(helmet());
app.get('/health', (req, res) => res.json({ status: 'ok' }));
app.get('/', (req, res) => res.send('Hello from secure-app-sample'));

const port = process.env.PORT || 3000;
app.listen(port, () => console.log(`Server listening on ${port}`));
