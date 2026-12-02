SELECT p.product_id, case 
                      when sum(u.units) is null or sum(u.units) = 0
                      then 0
                      else round(sum(p.price * u.units) / sum(u.units)::numeric, 2)
                     end
as average_price from Prices as p left join UnitsSold as u on p.product_id = u.product_id and u.purchase_date between p.start_date and p.end_date group by p.product_id;
-- postgres
SELECT p.product_id, case 
                      when sum(u.units) is null or sum(u.units) = 0
                      then 0
                      else round(sum(p.price * u.units) / sum(u.units), 2)
                     end
as average_price from Prices as p left join UnitsSold as u on p.product_id = u.product_id and u.purchase_date between p.start_date and p.end_date group by p.product_id;
-- mysql (doesn't need the numeric casting)
SELECT p.product_id, case 
                      when sum(u.units) is null or sum(u.units) = 0
                      then 0
                      else round(sum(p.price * u.units) 1.0 / sum(u.units), 2)
                     end
as average_price from Prices as p left join UnitsSold as u on p.product_id = u.product_id and u.purchase_date between p.start_date and p.end_date group by p.product_id;
-- sql server (needs to multiply by a decimal as well since sql server drop the decimals on only integers multiplication... also doesn't need the numeric casting)