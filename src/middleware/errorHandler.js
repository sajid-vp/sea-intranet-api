function errorHandler(err, req, res, next) {
  console.error(err.stack || err.message);
  res.status(500).json({ message: "Internal server error", error: err.message });
}

module.exports = errorHandler;
