SELECT driver_id,
       driver_name,
       status,
       trust_score,
       distance_km
FROM Drivers
where status = 'AVAILABLE'
and trust_score >= case
						when: min_trust_score < 0 Then 80
                        when: min_trust_score > 100 then 100
						else: min_trust_score
					end
order by distance_km desc, trust_score desc;