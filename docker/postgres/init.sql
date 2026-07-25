-- Initialize the database for Real State Agent project
-- This script runs automatically when the PostgreSQL container starts

-- Ensure the database and user exist
CREATE DATABASE real_state_agent_db;
CREATE USER real_state_agent_user WITH ENCRYPTED PASSWORD 'real_state_agent_password';

-- Grant privileges
GRANT ALL PRIVILEGES ON DATABASE real_state_agent_db TO real_state_agent_user;

-- Connect to the real state agent database
\c real_state_agent_db;

-- Create schema
CREATE SCHEMA IF NOT EXISTS real_state_agent;

-- Grant schema privileges
GRANT ALL ON SCHEMA real_state_agent TO real_state_agent_user;
GRANT ALL ON ALL TABLES IN SCHEMA real_state_agent TO real_state_agent_user;
GRANT ALL ON ALL SEQUENCES IN SCHEMA real_state_agent TO real_state_agent_user;

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Create a comment for documentation
COMMENT ON DATABASE real_state_agent_db IS 'Real State Agent Database - Spring Boot + Angular Monorepo';

-- Log initialization
DO $$
BEGIN
    RAISE NOTICE 'Real State Agent database initialized successfully at %', NOW();
END
$$;