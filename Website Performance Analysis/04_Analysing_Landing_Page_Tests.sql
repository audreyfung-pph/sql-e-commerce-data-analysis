USE mavenfuzzyfactory; 

/*
-- 0. when is /lander-1 first created?
SELECT CAST(MIN(created_at) AS CHAR) AS first_created_at, 
    MIN(website_pageview_id) AS first_pageview_id
FROM website_pageviews
WHERE created_at < '2012-07-28'
GROUP BY pageview_url
HAVING pageview_url = '/lander-1'
;

-- first_created at = '2012-06-19 00:35:54'
-- first_pageview_id = 23504

*/

-- 1. lander pageview_id for each session
DROP TEMPORARY TABLE IF EXISTS lander_pageview_id; 

CREATE TEMPORARY TABLE lander_pageview_id
SELECT website_pageviews.website_session_id,
    MIN(website_pageviews.website_pageview_id) AS min_pageview_id
FROM website_pageviews 
    LEFT JOIN website_sessions
    ON website_pageviews.website_session_id = website_sessions.website_session_id
WHERE website_pageviews.created_at < '2012-07-28' 
    AND website_pageviews.website_pageview_id >= 23504
    AND website_sessions.utm_source = 'gsearch'
    AND website_sessions.utm_campaign = 'nonbrand'
GROUP BY website_pageviews.website_session_id
;

-- 2. sessions with /home or /lander-1 as lander page
DROP TEMPORARY TABLE IF EXISTS sessions_with_landing_page;

CREATE TEMPORARY TABLE sessions_with_landing_page
SELECT lander_pageview_id.website_session_id, 
    website_pageviews.pageview_url
FROM lander_pageview_id
    LEFT JOIN website_pageviews
    ON lander_pageview_id.min_pageview_id = website_pageviews.website_pageview_id
WHERE website_pageviews.pageview_url = '/home' OR website_pageviews.pageview_url = '/lander-1'
;

-- 3. website sessions that are bounce
DROP TEMPORARY TABLE IF EXISTS bounce_sessions_only; 
CREATE TEMPORARY TABLE bounce_sessions_only
SELECT
    sessions_with_landing_page.website_session_id, 
    COUNT(DISTINCT website_pageviews.website_pageview_id) AS num_of_pageviews
FROM sessions_with_landing_page
    LEFT JOIN website_pageviews
    ON sessions_with_landing_page.website_session_id = website_pageviews.website_session_id
GROUP BY sessions_with_landing_page.website_session_id
HAVING num_of_pageviews = 1

;
-- 4. Calcualte Bounce Rate
SELECT 
    sessions_with_landing_page.pageview_url, 
    COUNT(DISTINCT sessions_with_landing_page.website_session_id) AS sessions, 
    COUNT(DISTINCT bounce_sessions_only.website_session_id) AS bounces_sessions, 
    COUNT(DISTINCT bounce_sessions_only.website_session_id) / COUNT(DISTINCT sessions_with_landing_page.website_session_id) AS bounce_rate
FROM sessions_with_landing_page
    LEFT JOIN bounce_sessions_only
    ON sessions_with_landing_page.website_session_id = bounce_sessions_only.website_session_id
GROUP BY sessions_with_landing_page.pageview_url

;
