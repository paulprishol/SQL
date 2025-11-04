with recursive tour as (
	select 
		cast('a' as varchar) as route,
		cast('a' as varchar) as last_city,
		0 as total_cost,
		1 as count_city
	union all
	select
		concat(tour.route, ',', nodes.point2),
		nodes.point2,
		tour.total_cost+nodes.cost,
		tour.count_city+1
	from tour 
	left join nodes on nodes.point1 = tour.last_city where position(nodes.point2 in tour.route) = 0
)

select total_cost+(select cost from nodes where point1=last_city and point2='a') as total_cost, concat('{', route, ',a}') as tour
from tour where count_city=4
order by total_cost, tour;