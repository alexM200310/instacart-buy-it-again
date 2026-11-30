select
	p.product_id
	,p.product_name
	,p.aisle_id
	,a.aisle
	,p.department_id
	,d.department
	,count(*) as n_purchases
	,sum(opp.reordered) as n_reordered
from instacart.products p join instacart.order_products_prior opp
	on p.product_id = opp.product_id
	join instacart.aisles a
		on p.aisle_id = a.aisle_id
	join instacart.departments d
		on p.department_id = d.department_id
group by p.product_id, p.product_name, p.aisle_id, a.aisle, p.department_id, d.department;