USE mavenfuzzyfactory; 

-- -- 0. First view for /billing-2
-- SELECT MIN(created_at), MIN(website_pageview_id), MIN(website_session_id)
-- FROM website_pageviews
-- WHERE pageview_url = '/billing-2';

-- -- first view date is '2012-09-10'
-- -- first view session id is 25325
-- -- first view pageview id is 53550


-- 1. Funnel listed by session
DROP TEMPORARY TABLE IF EXISTS funnel_by_session;

CREATE TEMPORARY TABLE funnel_by_session
SELECT 
    website_session_id, 
    MIN(website_pageview_id) AS billing_pageview_id,
    MAX(billing_page) AS made_it_to_billing,
    MAX(billing_2_page) AS made_it_to_billing_2,
    MAX(thank_you_page) AS made_it_to_thank_you
FROM(
    SELECT 
        website_session_id, 
        website_pageview_id,
        pageview_url,
        CASE WHEN pageview_url = '/billing' THEN 1 ELSE 0 END AS billing_page,
        CASE WHEN pageview_url = '/billing-2' THEN 1 ELSE 0 END AS billing_2_page,
        CASE WHEN pageview_url = '/thank-you-for-your-order' THEN 1 ELSE 0 END AS thank_you_page
    FROM website_pageviews
    WHERE 
        website_pageviews.pageview_url IN ('/billing', '/billing-2','/thank-you-for-your-order')
        AND created_at < '2012-11-10'
        AND website_pageview_id >= 53550

) AS pageview_level 
GROUP BY website_session_id
;

-- 2. CONVERSION RATE COMPARISON
SELECT 
    website_pageviews.pageview_url,
    COUNT(DISTINCT funnel_by_session.website_session_id) AS sessions,
    COUNT(DISTINCT CASE WHEN funnel_by_session.made_it_to_thank_you = 1 THEN funnel_by_session.website_session_id ELSE NULL END) AS orders,
    COUNT(DISTINCT CASE WHEN funnel_by_session.made_it_to_thank_you = 1 THEN funnel_by_session.website_session_id ELSE NULL END) / COUNT(DISTINCT funnel_by_session.website_session_id) AS billing_to_order_rate

FROM funnel_by_session 
    LEFT JOIN website_pageviews
    ON funnel_by_session.billing_pageview_id = website_pageviews.website_pageview_id

GROUP BY website_pageviews.pageview_url
;




