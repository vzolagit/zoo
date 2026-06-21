select to_char(trunc(c.x__insdate),'YYYYMMDD-HH24')  datum, substr(c.service_name,1,40)  service_name, substr(c.operation_name,1,40) operation_name ,
      count(1)  cou,
      trunc(avg(c.duration)) avg_duration , 
      trunc(max(c.duration)) max_duration 
from HUMO.COMMON_INTERFACE_LOG c
where  c.x__insdate between to_date('2026.06.15 08:00:00','YYYY.MM.DD HH24:MI') and to_date('2026.06.19 20:00:00','YYYY.MM.DD HH24:MI')
 --and ( service_name like '%CustomerService' ) --  or service_name like '%TradeCardService'   or service_name like '%DataExportService'  ) 
group by to_char(trunc(c.x__insdate),'YYYYMMDD-HH24')  , substr(c.service_name,1,40)  , substr(c.operation_name,1,40); 
