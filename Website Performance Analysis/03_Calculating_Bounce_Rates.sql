USE mavenfuzzyfactory; 


-- 1. lander pageview_id for each session
DROP TEMPORARY TABLE IF EXISTS lander_pageview_id; 

CREATE TEMPORARY TABLE lander_pageview_id
SELECT website_session_id,
    MIN(website_pageview_id) AS min_pageview_id
FROM website_pageviews
WHERE created_at < '2012-06-14'
GROUP BY website_session_id
;

-- 2. sessions with /home as lander page
DROP TEMPORARY TABLE IF EXISTS home_lander_sessions;

CREATE TEMPORARY TABLE home_lander_sessions
SELECT lander_pageview_id.website_session_id, 
    website_pageviews.pageview_url
FROM lander_pageview_id
    LEFT JOIN website_pageviews
    ON lander_pageview_id.min_pageview_id = website_pageviews.website_pageview_id
WHERE website_pageviews.pageview_url = '/home'
;

-- 3. number of pageviews for each session
DROP TEMPORARY TABLE IF EXISTS pageviews_per_session; 
CREATE TEMPORARY TABLE pageviews_per_session
SELECT
    home_lander_sessions.website_session_id, 
    COUNT(DISTINCT website_pageviews.website_pageview_id) AS num_of_pageviews
FROM home_lander_sessions
    LEFT JOIN website_pageviews
    ON home_lander_sessions.website_session_id = website_pageviews.website_session_id
GROUP BY home_lander_sessions.website_session_id

;

-- 4. Calculate bounce rate
SELECT 
    COUNT(DISTINCT website_session_id) AS sessions,
    COUNT(DISTINCT CASE WHEN num_of_pageviews = 1 THEN website_session_id END) AS bounced_sessions,
    COUNT(DISTINCT CASE WHEN num_of_pageviews = 1 THEN website_session_id END) / COUNT(DISTINCT website_session_id) AS bounced_rate
FROM pageviews_per_session
;


