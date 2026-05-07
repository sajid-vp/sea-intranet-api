require("dotenv").config();
const express = require("express");
const cors = require("cors");
const helmet = require("helmet");
const errorHandler = require("./src/middleware/errorHandler");

const announcementsRouter = require("./src/routes/announcements");
const quickLinksRouter = require("./src/routes/quickLinks");
const leadershipRouter = require("./src/routes/leadership");
const newsRouter = require("./src/routes/news");
const serviceCatalogRouter = require("./src/routes/serviceCatalog");
const socialFeedRouter    = require("./src/routes/socialFeed");
const spotlightRouter     = require("./src/routes/spotlight");

const app = express();

app.use(helmet());
app.use(cors({ origin: process.env.CORS_ORIGIN || "http://localhost:5173" }));
app.use(express.json());

app.use("/api/announcements", announcementsRouter);
app.use("/api/quick-links", quickLinksRouter);
app.use("/api/leadership-message", leadershipRouter);
app.use("/api/news", newsRouter);
app.use("/api/service-catalog", serviceCatalogRouter);
app.use("/api/social-feed",    socialFeedRouter);
app.use("/api/spotlight",      spotlightRouter);

app.get("/", (req, res) => res.json({ status: "SEA Intranet API running" }));

app.use(errorHandler);

const PORT = process.env.PORT || 3001;
app.listen(PORT, () => console.log(`Server running on http://localhost:${PORT}`));
