UPDATE atlas_driver_offer_bpp.fare_policy AS fp
SET fare_recompute_cap_enabled = true
WHERE fp.id IN (
  SELECT DISTINCT fpr.fare_policy_id
  FROM atlas_driver_offer_bpp.fare_product AS fpr
  WHERE fpr.merchant_id = (SELECT id FROM atlas_driver_offer_bpp.merchant WHERE short_id = 'MSIL_PARTNER')
);
