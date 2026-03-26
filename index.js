const express = require('express')
const app = express()
const PORT = 3000

app.get('/', (req, res) => {
  res.send('🚀 Hello from my DevOps demo app!')
})

app.get('/health', (req, res) => {
  res.json({ status: 'ok', time: new Date() })
})

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`)
})
