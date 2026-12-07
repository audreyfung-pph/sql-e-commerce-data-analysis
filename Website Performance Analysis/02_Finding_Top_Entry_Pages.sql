USE mavenfuzzyfactory; 
DROP TEMPORARY TABLE IF EXISTS first_pageviews; 

CREATE TEMPORARY TABLE first_pageviews
SELECT website_session_id, MIN(website_pageview_id) AS first_pageview_id
FROM website_pageviews
WHERE created_at < '2012-06-12'
GROUP BY website_session_id;

SELECT wp.pageview_url, 
    COUNT(DISTINCT fp.website_session_id)
FROM first_pageviews AS fp
    LEFT JOIN website_pageviews AS wp
    ON fp.first_pageview_id = wp.website_pageview_id
GROUP BY wp.pageview_url
ORDER BY 2 DESC;
