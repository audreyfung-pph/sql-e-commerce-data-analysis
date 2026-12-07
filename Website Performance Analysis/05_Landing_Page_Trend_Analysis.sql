USE mavenfuzzyfactory;

-- 1. lander pageview_id for each session
DROP TEMPORARY TABLE IF EXISTS lander_pageview_id; 

CREATE TEMPORARY TABLE lander_pageview_id
SELECT website_pageviews.website_session_id,
    MIN(website_pageviews.website_pageview_id) AS min_pageview_id
FROM website_pageviews 
    LEFT JOIN website_sessions
    ON website_pageviews.website_session_id = website_sessions.website_session_id
WHERE website_pageviews.created_at < '2012-08-31' 
    AND website_pageviews.created_at > '2012-06-01'
    AND website_sessions.utm_source = 'gsearch'
    AND website_sessions.utm_campaign = 'nonbrand'
GROUP BY website_pageviews.website_session_id
;

-- 2. sessions with /home or /lander-1 as lander page
DROP TEMPORARY TABLE IF EXISTS sessions_with_landing_page;

CREATE TEMPORARY TABLE sessions_with_landing_page
SELECT lander_pageview_id.website_session_id, 
    lander_pageview_id.min_pageview_id, 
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
DROP TEMPORARY TABLE IF EXISTS sessions_bounce_status;

CREATE TEMPORARY TABLE sessions_bounce_status
SELECT sessions_with_landing_page.website_session_id,
    sessions_with_landing_page.min_pageview_id AS landing_pageview_id,
    sessions_with_landing_page.pageview_url,
    bounce_sessions_only.website_session_id AS bounce_sessions
FROM sessions_with_landing_page
    LEFT JOIN bounce_sessions_only
    ON sessions_with_landing_page.website_session_id = bounce_sessions_only.website_session_id

;

-- 5. Bounce rate weekly trending
SELECT MIN(website_pageviews.created_at) AS week_start_date, 
    COUNT(DISTINCT sessions_bounce_status.bounce_sessions) / COUNT(DISTINCT sessions_bounce_status.website_session_id) AS bounce_rate,
    COUNT(DISTINCT CASE WHEN sessions_bounce_status.pageview_url = '/home' THEN sessions_bounce_status.website_session_id ELSE NULL END) AS home_sessions,
    COUNT(DISTINCT CASE WHEN sessions_bounce_status.pageview_url = '/lander-1' THEN sessions_bounce_status.website_session_id ELSE NULL END) AS lander_sessions
    
FROM sessions_bounce_status
    LEFT JOIN website_pageviews
    ON website_pageviews.website_pageview_id = sessions_bounce_status.landing_pageview_id
    AND website_pageviews.created_at < '2012-08-31'
    AND website_pageviews.created_at > '2012-06-01'
GROUP BY YEAR(website_pageviews.created_at), WEEK(website_pageviews.created_at);


