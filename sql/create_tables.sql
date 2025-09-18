CREATE TABLE IF NOT EXISTS transcripts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  session_id TEXT NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  transcript JSONB NOT NULL,    
  metadata JSONB DEFAULT '{}'    
);

CREATE EXTENSION IF NOT EXISTS "pgcrypto";
