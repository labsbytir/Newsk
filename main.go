package main

import (
	"context"
	"encoding/csv"
	"encoding/json"
	"log"
	"os"
	"time"

	"github.com/labsbytir/GoNewsk/internal/proxy"
	"github.com/labsbytir/GoNewsk/internal/scraper"
)

func main() {
	cdpURL := envOr("LIGHTPANDA_CDP", "ws://127.0.0.1:9222")
	if bd := proxy.BrightDataCDPURL(); bd != "" {
		cdpURL = bd
		log.Printf("using Bright Data CDP")
	}
	px := proxy.FromEnv()
	if pu := px.URL(); pu != "" {
		log.Printf("proxy configured: %s", pu)
	}

	sourcesCSV := envOr("SOURCES_CSV", "sources.csv")
	f, err := os.Open(sourcesCSV)
	if err != nil {
		log.Fatal(err)
	}
	defer f.Close()
	r := csv.NewReader(f)
	rows, err := r.ReadAll()
	if err != nil {
		log.Fatal(err)
	}

	out, err := os.Create(envOr("OUTPUT", "results.jsonl"))
	if err != nil {
		log.Fatal(err)
	}
	defer out.Close()
	enc := json.NewEncoder(out)

	ctx, cancel := context.WithTimeout(context.Background(), 30*time.Minute)
	defer cancel()

	for i, row := range rows {
		if i == 0 {
			continue // header
		}
		if len(row) < 2 {
			continue
		}
		link := row[1]
		if link == "" {
			continue
		}
		res, err := scraper.Run(ctx, cdpURL, link)
		if err != nil {
			log.Printf("err %s: %v", link, err)
			continue
		}
		_ = enc.Encode(res)
		log.Printf("[%d/%d] %s", i, len(rows), res.Title)
	}
}

func envOr(k, def string) string {
	if v := os.Getenv(k); v != "" {
		return v
	}
	return def
}