/**
 * SQL Schema for Supabase
 * 
 * -- Create leaderboard table
 * CREATE TABLE leaderboard (
 *   id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
 *   username TEXT NOT NULL,
 *   game_id TEXT NOT NULL,
 *   score INTEGER NOT NULL,
 *   created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
 * );
 * 
 * -- Create quiz_questions table
 * CREATE TABLE quiz_questions (
 *   id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
 *   question TEXT NOT NULL,
 *   option1 TEXT NOT NULL,
 *   option2 TEXT NOT NULL,
 *   option3 TEXT NOT NULL,
 *   option4 TEXT NOT NULL,
 *   correct_answer INTEGER NOT NULL,
 *   language TEXT DEFAULT 'english'
 * );
 * 
 * -- Create votes table for Prince/Princess
 * CREATE TABLE votes (
 *   id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
 *   voter_ip TEXT NOT NULL,
 *   candidate_id TEXT NOT NULL,
 *   created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
 * );
 * 
 * -- Enable Realtime
 * ALTER PUBLICATION supabase_realtime ADD TABLE leaderboard;
 */
