USE mavenfuzzyfactory; 

-- 1. Website funnel by session
DROP TEMPORARY TABLE IF EXISTS funnel_by_session;

CREATE TEMPORARY TABLE funnel_by_session
SELECT 
    website_session_id, 
    MAX(lander1_page) AS start_from_lander1,
    MAX(product_page) AS to_product,
    MAX(mr_fuzzy_page) AS to_mr_fuzzy,
    MAX(cart_page) AS to_cart,
    MAX(shipping_page) AS to_shipping,
    MAX(billing_page) AS to_billing,
    MAX(thankyou_page) AS to_thank_you
FROM(
    SELECT
        website_pageviews.website_session_id, 
        website_pageviews.website_pageview_id,
        website_pageviews.pageview_url,
        CASE WHEN website_pageviews.pageview_url = '/lander-1' THEN 1 ELSE 0 END AS lander1_page,
        CASE WHEN website_pageviews.pageview_url = '/products' THEN 1 ELSE 0 END AS product_page,
        CASE WHEN website_pageviews.pageview_url = '/the-original-mr-fuzzy' THEN 1 ELSE 0 END AS mr_fuzzy_page,
        CASE WHEN website_pageviews.pageview_url = '/cart' THEN 1 ELSE 0 END AS cart_page,
        CASE WHEN website_pageviews.pageview_url = '/shipping' THEN 1 ELSE 0 END AS shipping_page,
        CASE WHEN website_pageviews.pageview_url = '/billing' THEN 1 ELSE 0 END AS billing_page,
        CASE WHEN website_pageviews.pageview_url = '/thank-you-for-your-order' THEN 1 ELSE 0 END AS thankyou_page

    FROM website_pageviews
        LEFT JOIN website_sessions
        ON website_pageviews.website_session_id = website_sessions.website_session_id
    WHERE website_pageviews.pageview_url IN ('/lander-1', '/products', '/the-original-mr-fuzzy', '/cart', '/shipping', '/billing', '/thank-you-for-your-order')
        AND website_pageviews.created_at < '2012-09-05'
        AND website_pageviews.created_at > '2012-08-05' 
        AND website_sessions.utm_source = 'gsearch'
        AND website_sessions.utm_campaign = 'nonbrand'
        ) AS pageview_level

GROUP BY website_session_id
;

-- -- FOR QA
-- SELECT 
--     COUNT(DISTINCT website_session_id) AS sessions,
--     COUNT(DISTINCT CASE WHEN to_product = 1 THEN website_session_id ELSE NULL END) AS lander_clicks,
--     COUNT(DISTINCT CASE WHEN to_mr_fuzzy = 1 THEN website_session_id ELSE NULL END) AS product_clicks,
--     COUNT(DISTINCT CASE WHEN to_cart = 1 THEN website_session_id ELSE NULL END) AS mr_fuzzy_clicks,
--     COUNT(DISTINCT CASE WHEN to_shipping = 1 THEN website_session_id ELSE NULL END) AS cart_clicks,
--     COUNT(DISTINCT CASE WHEN to_billing = 1 THEN website_session_id ELSE NULL END) AS shippings,
--     COUNT(DISTINCT CASE WHEN to_thank_you = 1 THEN website_session_id ELSE NULL END) AS billings

-- FROM funnel_by_session
-- ;

-- 2. Clickthrough Rate calculation

SELECT 
    COUNT(DISTINCT CASE WHEN to_product = 1 THEN website_session_id ELSE NULL END) / COUNT(DISTINCT website_session_id) AS lander_click_rate,
    COUNT(DISTINCT CASE WHEN to_mr_fuzzy = 1 THEN website_session_id ELSE NULL END) / COUNT(DISTINCT CASE WHEN to_product = 1 THEN website_session_id ELSE NULL END) AS product_click_rate,
    COUNT(DISTINCT CASE WHEN to_cart = 1 THEN website_session_id ELSE NULL END) / COUNT(DISTINCT CASE WHEN to_mr_fuzzy = 1 THEN website_session_id ELSE NULL END)  AS mr_fuzzy_click_rate,
    COUNT(DISTINCT CASE WHEN to_shipping = 1 THEN website_session_id ELSE NULL END) / COUNT(DISTINCT CASE WHEN to_cart = 1 THEN website_session_id ELSE NULL END)  AS cart_click_rate,
    COUNT(DISTINCT CASE WHEN to_billing = 1 THEN website_session_id ELSE NULL END) / COUNT(DISTINCT CASE WHEN to_shipping = 1 THEN website_session_id ELSE NULL END) AS shipping_click_rate,
    COUNT(DISTINCT CASE WHEN to_thank_you = 1 THEN website_session_id ELSE NULL END) / COUNT(DISTINCT CASE WHEN to_billing = 1 THEN website_session_id ELSE NULL END) AS billing_click_rate

FROM funnel_by_session
-- ;



