import express from 'express';
import cors from 'cors';

const app = express();
app.use(cors());
app.use(express.json());

const watchlisted = new Set(['bitcoin', 'ethereum', 'solana']);

const coins = [
  { id: 'bitcoin', symbol: 'btc', name: 'Bitcoin', image: 'https://assets.coingecko.com/coins/images/1/large/bitcoin.png', description: 'Bitcoin is the first decentralized digital currency.', current_price: 92450, market_cap: 1825000000000, market_cap_rank: 1, total_volume: 45200000000, price_change_pct_24h: 3.45, circulating_supply: 19780000, total_supply: 21000000, max_supply: 21000000, high_24h: 93400, low_24h: 89200, ath: 108000, atl: 67.81, sparkline_7d: [89200, 90100, 89800, 91200, 91900, 92100, 92450], updated_at: 1733700000000 },
  { id: 'ethereum', symbol: 'eth', name: 'Ethereum', image: 'https://assets.coingecko.com/coins/images/279/large/ethereum.png', description: 'Ethereum is a programmable blockchain network.', current_price: 3492.2, market_cap: 421000000000, market_cap_rank: 2, total_volume: 18300000000, price_change_pct_24h: 2.18, circulating_supply: 120500000, total_supply: 120500000, max_supply: null, high_24h: 3528, low_24h: 3401, ath: 4878.26, atl: 0.43, sparkline_7d: [3380, 3410, 3442, 3480, 3468, 3498, 3492], updated_at: 1733700000000 },
  { id: 'solana', symbol: 'sol', name: 'Solana', image: 'https://assets.coingecko.com/coins/images/4128/large/solana.png', description: 'Solana is a high-performance blockchain.', current_price: 215.8, market_cap: 102400000000, market_cap_rank: 4, total_volume: 6800000000, price_change_pct_24h: -2.14, circulating_supply: 474500000, total_supply: 588000000, max_supply: null, high_24h: 222.27, low_24h: 209.32, ath: 260, atl: 0.5, sparkline_7d: [222, 220, 218, 219, 216, 217, 215], updated_at: 1733700000000 },
  { id: 'tether', symbol: 'usdt', name: 'Tether', image: 'https://assets.coingecko.com/coins/images/325/large/Tether.png', description: 'Tether is a USD-pegged stablecoin.', current_price: 1.001, market_cap: 112500000000, market_cap_rank: 3, total_volume: 48200000000, price_change_pct_24h: 0.02, circulating_supply: 112400000000, total_supply: 112400000000, max_supply: null, high_24h: 1.002, low_24h: 0.998, ath: 1.32, atl: 0.57, sparkline_7d: [1, 1.001, 0.999, 1, 1.002, 1.001, 1.001], updated_at: 1733700000000 },
];

const marketStats = {
  global: { id: 1, total_market_cap_usd: 3150000000000, total_volume_24h_usd: 165000000000, btc_dominance: 57.93, eth_dominance: 12.7, active_cryptocurrencies: 14850, market_cap_change_24h: 2.34, updated_at: 1733700000000 },
  top_gainers: [{ id: 'bitcoin', symbol: 'btc', name: 'Bitcoin', price_change_pct_24h: 3.45, current_price: 92450 }],
  top_losers: [{ id: 'solana', symbol: 'sol', name: 'Solana', price_change_pct_24h: -2.14, current_price: 215.8 }],
};

function coinWithWatchlist(coin) {
  return { ...coin, is_watchlisted: watchlisted.has(coin.id) };
}

app.get('/api/coins', (req, res) => {
  const search = String(req.query.search ?? '').trim().toLowerCase();
  const filter = String(req.query.filter ?? 'all');
  const sort = String(req.query.sort ?? 'market_cap_rank');
  const order = String(req.query.order ?? 'asc');

  let result = coins.map(coinWithWatchlist).filter((coin) => !search || coin.name.toLowerCase().includes(search) || coin.symbol.toLowerCase().includes(search));
  if (filter === 'gainers') result = result.filter((coin) => coin.price_change_pct_24h > 0);
  if (filter === 'losers') result = result.filter((coin) => coin.price_change_pct_24h < 0);

  const fields = { market_cap_rank: 'market_cap_rank', current_price: 'current_price', total_volume: 'total_volume', price_change_pct_24h: 'price_change_pct_24h', name: 'name' };
  const field = fields[sort] ?? 'market_cap_rank';
  result.sort((a, b) => {
    const left = a[field];
    const right = b[field];
    const compare = typeof left === 'string' ? left.localeCompare(right) : left - right;
    return order === 'desc' ? -compare : compare;
  });

  res.json(result);
});

app.get('/api/coins/:id', (req, res) => {
  const coin = coins.find((item) => item.id === req.params.id);
  if (!coin) return res.status(404).json({ error: 'Coin not found' });
  res.json(coinWithWatchlist(coin));
});

app.get('/api/coins/:id/chart', (req, res) => {
  const coin = coins.find((item) => item.id === req.params.id);
  if (!coin) return res.status(404).json({ error: 'Coin not found' });
  const allowed = [1, 7, 30, 365];
  const days = allowed.includes(Number(req.query.days)) ? String(req.query.days) : '7';
  const count = Number(days) === 1 ? 24 : Number(days) === 7 ? 7 : Number(days) === 30 ? 30 : 365;
  const points = Array.from({ length: count }, (_, index) => ({ timestamp: coin.updated_at - (count - index - 1) * 86400000, price: coin.sparkline_7d[index % coin.sparkline_7d.length] * (1 + Math.sin(index / 4) * 0.012) }));
  res.json({ id: coin.id, days, points });
});

app.get('/api/market/stats', (_, res) => res.json(marketStats));

app.get('/api/watchlist', (_, res) => {
  res.json(coins.filter((coin) => watchlisted.has(coin.id)).map((coin) => ({ id: coin.id, symbol: coin.symbol, name: coin.name, current_price: coin.current_price, price_change_pct_24h: coin.price_change_pct_24h, is_watchlisted: true, sparkline_7d: coin.sparkline_7d })));
});

app.post('/api/watchlist/toggle', (req, res) => {
  const coinId = req.body?.coin_id;
  if (!coins.some((coin) => coin.id === coinId)) return res.status(404).json({ error: 'Coin not found' });
  if (watchlisted.has(coinId)) watchlisted.delete(coinId); else watchlisted.add(coinId);
  res.json({ coin_id: coinId, is_watchlisted: watchlisted.has(coinId) });
});

app.get('/health', (_, res) => res.json({ status: 'ok' }));

const port = process.env.PORT || 3000;
app.listen(port, () => console.log(`Crypto API listening on http://localhost:${port}`));
