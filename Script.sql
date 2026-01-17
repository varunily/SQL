-- read 
select
	sf.ticker_symbol ,
	sf.sector_id 
	from 
		endeavour.stock_fundamentals sf 
		
-- get aple recod from sf 
		select 
			sf.ticker_symbol ,
			endeavour.format_money(sf.market_cap) 
		 from 
			endeavour.stock_fundamentals sf 
			where 
			sf.ticker_symbol = UPPER('aapl') -- databases are case sensitive
					
					
	--selectall records from stock fundamentals belongs to subsector 326
	select 
			sf.ticker_symbol ,
			sf.market_cap 
		 from 
			endeavour.stock_fundamentals sf 
				where 
					sf.subsector_id = 326
---- get records for apple and amd from the sf table  
					
  select
		sf.ticker_symbol ,
		sf.market_cap 
		from
			endeavour.stock_fundamentals sf 
			where 
				sf.ticker_symbol ='AAPL'
				or sf.ticker_symbol ='AMD'
				
---- get all stocks whose market stock is between 10b and 100b firstway
	select 
		*
		from
			endeavour.stock_fundamentals sf 
			where 
			sf.market_cap >10000000000 and sf.market_cap < 100000000000
			
	---- get all stocks whose market stock is between 10b and 100b secondway
			select 
			Sf.ticker_symbol ,
			sf.sector_id ,
			sf.subsector_id 
			from endeavour.stock_fundamentals sf 
			where sf.market_cap between 10000000000 and 10000000000
			
	--- get all stocks whose current ratio is null
			select * from endeavour.stock_fundamentals sf 
			where sf.current_ratio is  null
			
	--- gett all stcoks whose current ratio is between 1.3 and 2.5 and belonging to healthcare sector, order by ticker symbol
			
			select
				*
			from endeavour.stock_fundamentals sf 
			where
			sf.sector_id =34 and 
			sf.current_ratio  between 1.3 and 2.5
			order by 
				sf.ticker_symbol desc

	--- order n=by using  multiple columns 
		select 
		*
		from endeavour.subsector_lookup sl 
		order by sl.sector_id ,sl.subsector_name desc , sl.subsector_id
		
	--- bad exmple
		select
			*
		from endeavour.stock_fundamentals sf 
		order by sf.market_cap desc, sf.current_ratio 	
		
  --- top 10 stocks by market cap
		select
			*
		from 
			endeavour.stock_fundamentals sf 
		where
			sf.sector_id =34
		order by 
	    	sf.market_cap desc
	    limit 10 --- this will cut the resukt set to 10 rows
	    
---- aggregate functions example---\
	    --- get avg market cap of all healthcare stock
	    select 
	    	count(*),
	    	AVG(sf.market_cap ) as Market_cap_healthcare,
	    	MAX(sf.current_ratio)
	    	from endeavour. stock_fundamentals sf
	    	where
				sf.sector_id =34
				
	       select 
	    	count(*),
	    		round(AVG(sf.market_cap ),2 ) as Market_cap_healthcare,
	    	MAX(sf.current_ratio)
	    	from endeavour. stock_fundamentals sf
	    	where
				sf.sector_id =34
				
----- 1 Get all records from the stock fundamental table whose current ratio is greater than 3 and market cap is less than 500 Million USD
 select 
 	sf.current_ratio ,
 	sf.market_cap 
 from 
 		endeavour.stock_fundamentals sf 
 where
 		sf.current_ratio <= 3 and sf.market_cap < 500000000
 		
 ---- 2 Get count of records, sum of market cap and avg of current ratio of stocks whose current ratio is greater than 3 and market cap is less than 500 Million USD
	    
	   select
	   		count(*) ,
	   		SUM(sf.market_cap),
	   		avg(sf.current_ratio)
	   	from 
	   		 endeavour. stock_fundamentals sf
	    where
 			sf.current_ratio >= 3 and sf.market_cap < 500000000
 	
 		
 		
	  --- get stocks by market cap from rank 3-12 (off set)
 		
 		select
 			sf.ticker_symbol,
 			sf.market_cap 
 		from 
 		   endeavour. stock_fundamentals sf
 		   order by sf.market_cap desc
 		   offset 2
 		   limit 10
 		   
 		 ---like clause example --- FUZZY STRING SEARCH 
 		   
 		   select 
 		   		*
 		   	from 
 		   		endeavour.stocks_lookup sl 
 		   		where 
 		   			sl.ticker_name like '%Ther%'
 		   		
 		---- find the total number of stocks created in our database  Querry-1  
	    select		
	    	count(*) as total_stocks_count
	    from endeavour.stock_fundamentals sf 
	    
	    ---- find the total number of stocks created in our database  Querry-2 
	    
	    select
	    	count(Distinct(sph.ticker_symbol )) as STOCKS_TRADED_COUNT -- removes duplicates using distnict and then count the unique values of the list
	    from 
	    	endeavour.stocks_price_history sph 
	    	
--- Find the oldest trading date from our data base 
	    	select 
	    		MIN(sph.trading_date )
	        from
	        	endeavour.stocks_price_history sph 
	       
	 --- how many trading dates are there in our data base?
	       select 
	       		distinct(sph.trading_date) as trading_date
	        from endeavour.stocks_price_history sph 	
	        
	        
	---Strategy 1 to deal with dates using date  fundctions
	 --- get the stock history for apple on the june 21,2024
	        select
	        *
	        from endeavour.stocks_price_history sph 
	        where 
	        	sph.trading_date = to_date('2024-06-21','yyyy-MM-dd')
	        	and sph.ticker_symbol = 'AAPL'
	        	
	        	
	  -- get the stock history for apple from june 21,2024 to july 3,2024    	
	        	select
	        		*
	        		from endeavour.stocks_price_history sph 
	        	where 
	        		sph.trading_date between to_date('2024-06-21','yyyy-MM-dd') and to_date('2024-07-03','yyyy-MM-dd')and 
	        		sph.ticker_symbol = 'AAPL'
	   
	   --- get the stock prices history for apple on june 21, july,17,aug19 and sept 16 of 2024
	        select 		
	        	*
	        	from 
	        		endeavour.stocks_price_history sph 
	        	where 
	        		sph.trading_date in(to_date('2024-06-21','yyyy-MM-dd'), to_date('2024-07-17','yyyy-MM-dd'),to_date('2024-08-19','yyyy-MM-dd')) and 
	        		sph.ticker_symbol = 'AAPL'
	        	
	        	
	---- strategy 2 to deal with dates -using current_date( sysdate() function in oracle)        	
	 --- get the stock price history for apple for the last 150 days	
	     select
	     	sph.*,
	     	current_date as todays_date 
	     	from endeavour.stocks_price_history sph 
	     	where
	     	sph.ticker_symbol ='AAPL' and 
	     	sph.trading_date >current_date-150
	        	
	        	
--- strategy 3 to deal with date uing extraxct function	      
---- get stock price histor for apply for may 2018	        	
	 select*
	 from endeavour.stocks_price_history sph 
	 where 
	 	extract(year from sph.trading_date )= 2018
	 	and extract(month from sph.trading_date)= 5
	 	and sph.ticker_symbol ='AAPL'
	        	
	 	--- find the avg open price and sum of the voulme for apple stock in feb 2025
	 	
	 	select 
	 		avg(sph.open_price ),
	 		sum(sph.volume )
	 	from 
	 		endeavour.stocks_price_history sph 
	 	where
		 	  sph.ticker_symbol ='AAPL'and 
		 	  extract(year from sph.trading_date )=2025 and 
		 	  extract(month from sph.trading_date )= 2
	 	  ---	 	
	        	
---- get the count of stcoks that existed in 1962	        	
	 select
	count(distinct(sph.ticker_symbol ))
	 	from 
	 		endeavour.stocks_price_history sph 
	 	where 
	    	extract(year from sph.trading_date )=1962    	
	 	
	---- -- For the year 2022, get the stock which had the biggest price drop and when the price drop happened
-- STOCKS_PRICE_HISTORY
-- Price drop - A stock closes lower than it opens (OPEN_PRICE > CLOSE_PRICE), Price drop = (OPEN_PRICE - CLOSE_PRICE)"        	
	        	
 select 
    sph.ticker_symbol,
    sph.trading_date,
    sph.open_price,
    sph.close_price,
    (sph.open_price-sph.close_price ) as ABSOLUTE_PRICE_DROP,
    ROUND((((sph.open_price -sph.close_price )/sph.open_price) *100)::numeric,2)  as PERCENT_PRICE_DROP
from 
    endeavour.stocks_price_history sph 
where 
    extract(year from sph.trading_date ) = 2022
    and sph.open_price > sph.close_price 
order by
     PERCENT_PRICE_DROP desc 
limit 
	        		
 	---- GROUP BY---
 			
 	select 
	 	sf.ticker_symbol ,
	 	SUM(sf.current_ratio )as sum_ratio, 
	 	SUM(sf.market_cap )as sum_market ,
	 	AVG(sf.market_cap ) as AVG_market
 	from 
 		endeavour.stock_fundamentals sf 
 	group by 
 		sf.ticker_symbol 	
 	order by 
 		sf.ticker_symbol desc
 	
--- calculate avg maket cap for each sector of the economy
select 	 
	sf.sector_id ,
	round(AVG(sf.market_cap ),2)
from endeavour.stock_fundamentals sf 
group by sf.sector_id  	
order by 
sf.sector_id desc


---- find the number of subsectors in each sector on subsector table
select 
	sl.sector_id ,
	count(sl.subsector_id) as count_subsectors
from endeavour.subsector_lookup sl 
group by sl.sector_id 
order by sl.sector_id desc
	        	
	---- stock fendamenstls tables  find the number of subsectors in each sector     	

select
	sf.sector_id ,
	count(distinct(sf.subsector_id))
from 
	endeavour.stock_fundamentals sf 
group by
	sector_id 
	        	
---for the year 2022, find the avg close price for each stock 	        	
	select
		sph.ticker_symbol ,
		avg(sph.close_price ) as AVG_Close_price
	 from 
	    	endeavour.stocks_price_history sph     	
	 where
	    	extract(year from sph.trading_date)=2022
	 group by 
	    	sph.ticker_symbol     	
	  order by 
	    	avg_close_price desc
	        	
---- calculate the total number trading dates for each stock 	        	
	    	
	   select 
	   sph.ticker_symbol ,
	   count(sph.trading_date ) as days_trades
	   from 
	   endeavour.stocks_price_history sph 
	   group by sph.ticker_symbol 
	   order by days_trades ,
	   sph.ticker_symbol 
	   
---- find the number of stocks traded fo each year
select	extract(year from sph.trading_date) as trading_year,
count(distinct(sph.ticker_symbol))as total_stocks_traded
from endeavour.stocks_price_history sph 
group by 
extract(year from sph.trading_date) 
	        	
--- for each year find the highest closing price for each ticker 2015-2024

select 
	sph.ticker_symbol ,
	Extract(year from  sph.trading_date) as TRADING_YEAR,
	max(sph.close_price) as MAX_Close_price
from 
	endeavour.stocks_price_history sph 
	where 
	extract (year from sph.trading_date ) between 2023 and 2024
group by
	extract(year from  sph.trading_date), sph.ticker_symbol
order by 
TRADING_YEAR,MAX_Close_price

--- calculate the count of stocks in each subsector of the economy 
select
sf.subsector_id ,
count(*)
from endeavour.stock_fundamentals sf 
group by sf.subsector_id
order by sf.subsector_id 

---Assignment 1 for 12/24 
----Get min, max, avg close price for each ticker for the year 2022"
select
 sph.ticker_symbol, 
 min(sph.close_price) as MIN,
 MAX(sph.close_price )as Max,
 avg(sph.close_price ) as AVG
 from 
 endeavour.stocks_price_history sph 
 where
  extract(year from sph.trading_date )=2022
  group by sph.ticker_symbol 
  
 -- Assignment 2 for 12/24
----- For each year, get the stock with highest close price -- Assignment learn distinct off
  select 
        distinct on(Trading_year)
        sph.ticker_symbol,
        sph.close_price as close_price,
        extract(year from sph.trading_date) as Trading_year
    from 
        endeavour.stocks_price_history sph 
    where
        sph.close_price is not null
    order by
        Trading_year,
        close_price   
  --- Full join example      
        -- Full Join example
select
    tms.ticker_symbol as T1_SYMBOL,
    tms.ticker_name as T1_NAME,
    sl.ticker_symbol as T2_SYMBOL,
    sl.ticker_name as T2_NAME
from
    endeavour.total_market_stocks tms 
    full join endeavour.stocks_lookup sl on tms.ticker_symbol = sl.ticker_symbol 
        
        ---Left Join Example
select
    tms.ticker_symbol as T1_SYMBOL,
    tms.ticker_name as T1_NAME,
    sl.ticker_symbol as T2_SYMBOL,
    sl.ticker_name as T2_NAME
from
    endeavour.total_market_stocks tms
    left join endeavour.stocks_lookup sl on tms.ticker_name = sl.ticker_name 
        
        --Right Join Example
select
    tms.ticker_symbol as T1_SYMBOL,
    tms.ticker_name as T1_NAME,
    sl.ticker_symbol as T2_SYMBOL,
    sl.ticker_name as T2_NAME
from
    endeavour.total_market_stocks tms
    right join endeavour.stocks_lookup sl on tms.ticker_name = sl.ticker_name 
        
 ---inner join/ natural Example syntax 1
select
    tms.ticker_symbol as T1_SYMBOL,
    tms.ticker_name as T1_NAME,
    sl.ticker_symbol as T2_SYMBOL,
    sl.ticker_name as T2_NAME,
    concat(sl.ticker_name, tms.ticker_name) as CONCAT_NAME
from
    endeavour.total_market_stocks tms
     join endeavour.stocks_lookup sl on tms.ticker_name = sl.ticker_name 
     
            
--- Inner/Natural Join - Syntax 2
select
    tms.ticker_symbol as T1_SYMBOL,
    tms.ticker_name as T1_NAME,
    sl.ticker_symbol as T2_SYMBOL,
    sl.ticker_name as T2_NAME,
    concat(sl.ticker_name,' | ' ,tms.ticker_name ) as CONCAT_NAME
from
    endeavour.total_market_stocks tms,
    endeavour.stocks_lookup sl
where
    tms.ticker_symbol  = sl.ticker_symbol 
    
    ---- Print the Market Cap, the Stock Name, Sector Name and SubSector Name for Apple stock 
select
    sf.ticker_symbol,
    sl.ticker_name,
    sl2.sector_name,
    sl3.subsector_name,
    sf.market_cap
from
    endeavour.stock_fundamentals sf
    join endeavour.stocks_lookup sl on sf.ticker_symbol = sl.ticker_symbol
    join endeavour.sector_lookup sl2 on sf.sector_id = sl2.sector_id
    join endeavour.subsector_lookup sl3 on sf.subsector_id = sl3.subsector_id 
where
    sf.ticker_symbol IN ('AAPL')
    	
   ---- Print the Market Cap, the Stock Name, Sector Name and SubSector Name for Apple stock syntax 2
   select * 
   
 

   
   ---- Get the Top 10 highest market cap stocks, with their Ticker names, 
   ---- Sector and Sub-Sector names - Assignment

   select 
	    sl.ticker_name,
	    sl2.sector_name,
	    sl3.subsector_name,
	    sf.market_cap
   from 
   		endeavour.stock_fundamentals sf
	    join 
	    	endeavour.stocks_lookup sl 
	    		on sf.ticker_symbol = sl.ticker_symbol
	    join 
	    	endeavour.sector_lookup sl2 
	    		on sf.sector_id = sl2.sector_id
	    join
	    	endeavour.subsector_lookup sl3 
	    		on sf.subsector_id = sl3.subsector_id
   order by  
   		sf.market_cap desc
   limit 10

 
  --- --- Find the combination of stocks which closed at the same price on the same day in 2022
-- Expected output:                                              (  EXAMPLE OF SELD JOIN )
-- |TICKER_SYMBOL1|TICKER_SYMBOL2|TRADING_DATE|CLOSE_PRICE|
-- |--------------|--------------|------------|-----------|
-- |ACOR          |ATOS          |2022-12-16  |0.58       |
-- |ACOR          |BIOC          |2022-12-16  |0.58       |
-- |ACOR          |FBIO          |2022-12-16  |0.58       |
   
   select
    sph.ticker_symbol as symbol_1,
    sph2.ticker_symbol as symbol_2,
    sph.trading_date ,
    sph.close_price 
    from
       endeavour.stocks_price_history sph 
       join endeavour.stocks_price_history sph2 on sph.close_price =sph2.close_price 
    where
    	extract(year from SPh.trading_date  )= 2022 and 
    	sph.trading_date =sph2.trading_date 
    order by 
    	sph.trading_date 
    	
 ---- Query to verify the above query
select
    *
from
    endeavour.stocks_price_history sph
where
    sph.ticker_symbol in ('HAYW','PRIM')
    and sph.trading_date = to_date('2022-01-03','yyyy-MM-dd')
   
    ---Find stcoks that have the same current ratio 
    
    select 
    	sf.current_ratio ,
    	sl.ticker_name as NAME_1 ,
    	sl2.ticker_name as NAME_2
    from 
    	endeavour.stock_fundamentals sf 
    	join endeavour.stock_fundamentals sf2 on sf.current_ratio = sf2.current_ratio 
    	join endeavour.stocks_lookup sl on sf.ticker_symbol = sl.ticker_symbol 
    	join endeavour.stocks_lookup sl2 on sf2.ticker_symbol =sl2.ticker_symbol 
    where
    	 sf.current_ratio is not null and sf2.current_ratio is not null and
    	 sf.ticker_symbol != sf2.ticker_symbol 
   order by 
   		sf.ticker_symbol asc
   
   ----- get all stocks from stocks look up table not present in total market stocks table 
   select 
   *
    from endeavour.stocks_lookup sl 
     where
      Sl.ticker_symbol not in(select
     tms.ticker_symbol
     from endeavour.total_market_stocks tms
     )
   
 --- Get the Stock Price History in Nov 2013 for all stocks whose current ratio is greater than 10
select 
    sf.ticker_symbol,
    sf.current_ratio,
    sph.*
from 
    endeavour.stocks_price_history sph 
join endeavour.stock_fundamentals sf on sf.ticker_symbol = sph.ticker_symbol 
where 
    extract(year from sph.trading_date) = 2013
    and extract(month from sph.trading_date ) = 11
    and sf.current_ratio > 10
    and sf.current_ratio is not null
order by sf.current_ratio desc  
   
--- Get the Stock Price History in Nov 2013 for all stocks whose current ratio is greater than 10 - Using subquery in where clause
select
    *
from
    endeavour.stocks_price_history sph
where
    extract(year from sph.trading_date ) = 2013
    and extract(month from sph.trading_date ) = 11
    and sph.ticker_symbol in (
        select
            sf.ticker_symbol
        from
            endeavour.stock_fundamentals sf
        where
            sf.current_ratio > 10
            and sf.current_ratio is not null)
  
            
      --- Get the Stock Price History in Nov 2013 for all stocks whose current ratio is greater than 10 -
      --- Using subquery in where clause
            
select
    x.current_ratio as ratio,
    sph.*
from
    endeavour.stocks_price_history sph
    join (select
            sf.ticker_symbol,
            sf.current_ratio
        from
            endeavour.stock_fundamentals sf
        where
            sf.current_ratio > 10
            and sf.current_ratio is not null) as x on sph.ticker_symbol = x.ticker_symbol
where
    extract(year from sph.trading_date ) = 2013
    and extract(month from sph.trading_date ) = 11
    order by ratio 
    
  ---CTE (Computed table expressiom) --- Get the Stock Price History in Nov 2013 for all stocks whose current ratio is greater than 10 -
      --- Using subquery in where clause
   with x as (select
            sf.ticker_symbol,
            sf.current_ratio
        from
            endeavour.stock_fundamentals sf
        where
            sf.current_ratio > 10
            and sf.current_ratio is not null)          
select
	sph.ticker_symbol,
	sph.trading_date,
	x.current_ratio as ratio,
	sph.open_price,
	sph.close_price
from
    endeavour.stocks_price_history sph
    join  x on sph.ticker_symbol = x.ticker_symbol
where
    extract(year from sph.trading_date ) = 2013
    and extract(month from sph.trading_date ) = 11
    order by ratio 
                 
----- using computed columns using with clause  
   with X as (select
            sf.ticker_symbol,
            sf.current_ratio ,
            sf.sector_id,
            sf.subsector_id 
        from
            endeavour.stock_fundamentals sf
        where
            sf.current_ratio > 10
            and sf.current_ratio is not null)
select
    sph.ticker_symbol,
    sph.trading_date,
    (select sl.ticker_name  from endeavour.stocks_lookup sl where sl.ticker_symbol = sph.ticker_symbol ),
    (select sl.sector_name  from endeavour.sector_lookup sl where sl.sector_id = X.sector_id ),
    (select sl.subsector_name  from endeavour.subsector_lookup sl where sl.subsector_id = X.subsector_id ),
    X.current_ratio,
    sph.open_price,
    sph.close_price 
from
    endeavour.stocks_price_history sph
    join X on sph.ticker_symbol = X.ticker_symbol
where
    extract(year from sph.trading_date ) = 2013
    and extract(month from sph.trading_date ) = 11
order by X.current_ratio 
   
   --- Get the stock price history for Oct 2016 for the stock with the highest current ratio
--- Get the stock price history for July 2022 for the stock with the highest current ratio
with TopCR_Table as (
    select
        sf.ticker_symbol,
        sl.ticker_name,
        sf.current_ratio,
        sl2.sector_name ,
        sl3.subsector_name 
    from
        endeavour.stock_fundamentals sf
        join endeavour.stocks_lookup sl on sl.ticker_symbol = sf.ticker_symbol
        join endeavour.sector_lookup sl2 on sl2.sector_id = sf.sector_id 
        join endeavour.subsector_lookup sl3 on sl3.subsector_id = sf.subsector_id 
    where sf.current_ratio  is not null
    order by current_ratio desc 
    limit 1
)
select
    tct.*,
    sph.*
from
    endeavour.stocks_price_history sph
    join TopCR_Table as tct on sph.ticker_symbol = tct.ticker_symbol
where
    extract(year from sph.trading_date ) = 2022
    and extract(month from sph.trading_date ) = 07
    
  ---- fin dthe ticker that had the hghest current ratio in oct 2016 and get its price history
    
    select
    	 sf.ticker_symbol,
    	 sf.current_ratio,
    	 sph.*
   from 
   	 endeavour.stocks_price_history sph
   	 join endeavour.stock_fundamentals sf on sph.ticker_symbol = sf.ticker_symbol
   	 where 
   	   extract(year from sph.trading_date ) = 2016
    		and extract(month from sph.trading_date ) = 10 and 
    		sf.current_ratio is not null
    order by sf.current_ratio desc
    limit 1
   	 	
   ----- get the stock price history for mach 2015 for the stcok with second highest markpt cap now 
   with SecondMktcp_table as (select 
     	sf.ticker_symbol ,
     	sf.market_cap 
     	from endeavour.stock_fundamentals sf  
     where  sf.market_cap <( select max(sf2.market_cap ) from endeavour.stock_fundamentals sf2)
     order by sf.market_cap desc
     off ) 
    select 
     	* 
     	from endeavour.stocks_price_history sph 
     	join  SecondMktcp_table as smct on smct.ticker_symbol =sph.ticker_symbol 
     	where 
   	   extract(year from sph.trading_date ) = 2015
    		and extract(month from sph.trading_date ) = 03 
    		
   ---- fin dthe ticker that had the hghest current ratio in oct 2016 and get its price history
--- using off set   to find 3rd 4th, 5th  of the highest market_cap 		
    
	    with SecondMktcp_table as (select 
	     	sf.ticker_symbol ,
	     	sf.market_cap 
     	from endeavour.stock_fundamentals sf  
	     order by sf.market_cap desc
	     offset 2
	     limit 3) 
    select 
     	* 
     	from endeavour.stocks_price_history sph 
     	join  SecondMktcp_table as smct on smct.ticker_symbol =sph.ticker_symbol 
     	where 
   	   extract(year from sph.trading_date ) = 2015
    		and extract(month from sph.trading_date ) = 03 
   
   ---- for each year , get the stock with highest close price  using CTE
    select 
        distinct on(Trading_year)
        sph.ticker_symbol,
        sph.close_price as close_price,
        extract(year from sph.trading_date) as Trading_year
    from 
        endeavour.stocks_price_history sph 
    where
        sph.close_price is not null
    order by
        Trading_year,
        close_price   
        
        ---- for each year , get the stock with highest close price using CTE
        
 with yearly_maxcp_table as
 (   select 
       	extract(year from sph.trading_date ) as Trading_year,
       	max(sph.close_price)as max_cp
       	from 
       		endeavour.stocks_price_history sph  
       	group by 
       		extract(year from sph.trading_date )
       	order by 
       		Trading_year desc)
       	select 
	       	ymt.Trading_year,
	       	sph.ticker_symbol,
	       	ymt.max_cp 
       	from 
       		endeavour.stocks_price_history sph 
       	join yearly_maxcp_table as ymt on sph.close_price = ymt.max_cp
       	where 
       	      extract(year from sph.trading_date) = ymt.Trading_year
       	 order by 
       	 	ymt.Trading_year desc
       	 	
--- windows functions 
     
--- Get the average Open Price and 3rd highest closing price for each stock in the last 180 days
 with Comp_Tb1 as(
 select 
    	sph.ticker_symbol ,
    	sph.trading_date ,
    	sph.close_price ,
    	sph.open_price ,
    	avg(sph.open_price ) over(partition by sph.ticker_symbol ) as perticker_AVG,
    	rank() over(partition by sph.ticker_symbol order by sph.close_price desc) as cp_rank 
    from endeavour.stocks_price_history sph 
    where 
    sph.trading_date  > current_date- 145
    order by sph.trading_date 
    )      	 	
   select 
   		*
   	from 
   		comp_tb1 ct1
   	where
   		ct1.cp_rank =3
   		
    --- for each year , get the stock with highest close price-using CTE
  with per_year_Tab as( 		
   	select
   		sph.ticker_symbol,
   		Extract(year from sph.trading_date) as trading_year,
   		sph.trading_date,
   		sph.close_price,
   		rank() over (partition by extract(year from sph.trading_date) order by sph.close_price desc) as per_year_cprank
   	from 
   		 endeavour.stocks_price_history sph
   		 where sph.close_price is not null
   		 )
   	select
   		pyt.trading_year,
   		pyt.ticker_symbol,
   		pyt.trading_date ,
   		pyt.close_price
   		from per_year_Tab pyt
   where pyt.per_year_cprank = 1
   

  ---- find the top 10 stocks using the window functions 
 
   select 
   	sf.ticker_symbol ,
   	sl.ticker_name,
   	sf.market_cap ,
   	rank()over( order by
   	 	sf.market_cap desc) as Rank_of_stock
   	from 
   	 Endeavour.stock_fundamentals sf
   	 join  Endeavour.stocks_lookup sl  on sf.ticker_symbol = sl.ticker_symbol
   	 limit 10
-- get the 2nd , 4th and 8th largest stcoks by market cap for each sector of the economy
   	 
with tab as ( 
   	 select 
   	  sf.sector_id,
   	  rank() over(partition by sf.sector_id  order by sf.market_cap desc) as largest_cap,
   	  sf.ticker_symbol ,
   	  sf.market_cap,
   	  sl.ticker_name,
   	  sl2.sector_name 
   	  from Endeavour.stock_fundamentals sf
   	   join  Endeavour.stocks_lookup sl  on sf.ticker_symbol = sl.ticker_symbol
   	   join  Endeavour.sector_lookup sl2 on sf.sector_id  = sl2.sector_id 
 )
   	  select
   	  	*
   	  	from tab t
   	  	where t.largest_cap =2 or t.largest_cap =4 or t.largest_cap =8
   	  	
   	  --- find the top  3 stocks for for every state in the us by market cap
   with tab as	  (select 
          cl.state,
         -- sl2.state_name ,
          sl.ticker_name ,
   	  	  sf.market_cap, 
   	  	  sf.ticker_symbol,
   	  	  rank() over(partition by cl.state order by sf.market_cap desc ) as State_RANK
   	  	from endeavour.company_locations cl 
   	  	join endeavour.stock_fundamentals sf on cl.ticker_symbol = sf.ticker_symbol
   	  	join endeavour.stocks_lookup sl on cl.ticker_symbol = sl.ticker_symbol 
   	  	--join endeavour.state_lookup sl2 on cl.state =sl2.state_symbol 
   	  	 where 
   	       cl.country  = 'United States'
   	       )
   	     select  *
   	     from tab t
   	    where   
   	   t.state_RANK<4
   	   
  ------ Get the Stock Price History for March 2015 for the stocks with the 3rd,4th and 5th highest market cap now - Using Window function
with SecondMktCp_table as (    
    select
        sf.ticker_symbol,
        sf.market_cap,
        rank() over (order by sf.market_cap desc) as TOPSTOCKS_RANK
    from
        endeavour.stock_fundamentals sf
   --- order by sf.market_cap desc
)
select 
    *
from
    endeavour.stocks_price_history sph
    join SecondMktCp_table as smct on smct.ticker_symbol = sph.ticker_symbol
where
     extract(year from sph.trading_date ) = 2015
     and extract(month from sph.trading_date ) = 3
     and smct.topstocks_rank in (3,4,5)
    		
   -- Get Stock Price History for Aug 2024 for each Top stock by market cap, for each sector of the economy 
     ---- using window function 
with stock as (
    select
        sf.sector_id,
        sf.ticker_symbol,
        sf.market_cap,
        max(sf.market_cap) over (partition by sf.sector_id) as MAX_MKTCP
    from
        endeavour.stock_fundamentals sf
    order by
        sf.sector_id
)
 select
     sl.sector_name ,
     a.ticker_symbol,
     sl2.ticker_name ,
     a.market_cap,
     sph.*
 from
     stock a
     join endeavour.stocks_price_history sph on a.ticker_symbol = sph.ticker_symbol 
     join endeavour.sector_lookup sl on sl.sector_id = a.sector_id 
     join endeavour.stocks_lookup sl2 on sl2.ticker_symbol = a.ticker_symbol 
 where
     a.max_mktcp = a.market_cap  -- Condition to find the row with the top market cap
     and extract(year from sph.trading_date ) = 2024 
     and extract(month from sph.trading_date ) = 8
     
 -- For the year 2022, get the stock which had the biggest price drop and when the price drop happened
-- Price drop - A stock closes lower than it closed previous business day (PREV_CLOSE_PRICE > CLOSE_PRICE), 
--Price drop = (PREV_CLOSE_PRICE - CLOSE_PRICE)  
          
     
     -- For the year 2022, get the stock which had the biggest price drop and when the price drop happened
-- Price drop - A stock closes lower than it closed previous business day (PREV_CLOSE_PRICE > CLOSE_PRICE), 
--Price drop = (PREV_CLOSE_PRICE - CLOSE_PRICE)        
with previousdayCP_table as (
    select
        sph.ticker_symbol,
        sph.trading_date,
        sph.open_price,
        sph.close_price as CURRENT_CP,
        lag(sph.close_price, 1) over (partition by sph.ticker_symbol order by sph.trading_date) as PREVIOUS_CP
    from
        endeavour.stocks_price_history sph
    where
        extract(year from sph.trading_date ) = 2022
    order by
        sph.ticker_symbol,
        sph.trading_date desc
)
select
    pct.ticker_symbol,
    pct.trading_date,
    pct.current_cp,
    pct.previous_cp,
    (pct.previous_cp - pct.current_cp ) as PRICE_DROP,
    ((pct.previous_cp - pct.current_cp )/pct.previous_cp)*100 as PERCENT_PRICE_DROP
from
    previousdayCP_table pct
where
    PREVIOUS_CP > CURRENT_CP
order by
    PERCENT_PRICE_DROP desc
limit 1

Assignment for 12/27 --  For each sector, find the Top 3 subsectors with highest average market cap - Assignment

with a as (select
	sf.subsector_id ,
	avg(sf.market_cap )
	 from endeavour.stock_fundamentals sf 
	 group by sf.subsector_id   
     ),
  b as(
  select
   sl.sector_id, a.* ,
   rank() over (partition by  sl.sector_id order by a.avg desc) as rank_of_MC
  from 
     a 
     join endeavour.subsector_lookup sl on sl.subsector_id = a.subsector_id
  order by sl.sector_id
  )
 select    
 sl.sector_name ,sl2.subsector_name ,b.avg 
 from 
 b 
 join endeavour.sector_lookup sl on sl.sector_id= b.sector_id
 join endeavour.subsector_lookup sl2 on sl2.subsector_id  = b.subsector_id 
 where b.rank_of_MC<4
 --order by  sl.sector_name
 ----- ANOTHER COOL WAY FOR THE ABOVE PROBLEM 
 
 select 
 sf.sector_id ,
 sf.subsector_id 
 from 
 	endeavour.stock_fundamentals sf 
 
 	
 
 -------------------------------- Performing minus set operation on Query Result Sets---------------------------------------------
----- For each year, get the stock with highest close price - Using CTE - 91 records
(with PER_YEAR_CPRANK_TBL as (
    select
        extract(year from sph.trading_date) as TRADING_YEAR,
        sph.ticker_symbol,
        sph.trading_date,
        sph.close_price,
        rank() over (partition by extract(year from sph.trading_date) order by sph.close_price desc) as per_year_cprank
    from
        endeavour.stocks_price_history sph
    where
        sph.close_price is not null
)
select
    pyct.trading_year,
    pyct.ticker_symbol,
    pyct.trading_date,
    pyct.close_price 
from
    PER_YEAR_CPRANK_TBL pyct
where
    pyct.per_year_cprank = 1)
except -- (Use minus in Oracle)
----- For each year, get the stock with highest close price - 64 records
(select distinct on(extract( year from sph.trading_date))  -- Distinct On is an exclusive Postgres feature
    extract (year from sph.trading_date) as trading_year,
    sph.ticker_symbol,
    sph.trading_date,
    sph.close_price
from 
    endeavour.stocks_price_history sph
where
    sph.close_price is not null
order by 
    extract (year from sph.trading_date) desc, 
    sph.close_price desc)
order by
    trading_year desc,
    trading_date
    
   --  During the period of 2022 to 2024, identify the top performing stock for each state in each year and its performance
--    Best performing stock is % of growth between Closing Price EOY and Opening Price SOY 
  with tab1 as (
  select 
  		extract(year from sph.trading_date) as trading_year,
  		min(sph.trading_date) as Start_date,
  		max(sph.trading_date) as end_date
  from 
 		endeavour.stocks_price_history sph
 where
 	extract(year from sph.trading_date) in (2022,2023,2024)
 group by
  	extract(year from sph.trading_date)
  ),   
  tab2 as (select
  		t1.trading_year,
  		sph.ticker_symbol,
  		sph.trading_date,
  		sph.open_price,
  		sph.close_price,
  		lag(sph.close_price,-1) over (partition by t1.trading_year,sph.ticker_symbol order by sph.trading_date) as yearend_cp
  from 
  		tab1 t1
  		join endeavour.stocks_price_history sph on extract(year from sph.trading_date)= t1.trading_year
  where 
  		sph.trading_date in (t1.start_date,t1.end_date)
   order by 
   		trading_year,
   		ticker_symbol,
   		trading_date
   		),
 tab3 as (select
     t2.trading_year,
     cl.state,
     t2.ticker_symbol,
     t2.open_price,
     t2.yearend_cp,
	((t2.open_price-t2.yearend_cp)/t2.open_price)*100 as perfromance
    from 
   		tab2 t2
   		join endeavour.company_locations cl on cl.ticker_symbol=t2.ticker_symbol
   	where 
   		t2.yearend_cp is not null
   		and cl.country= 'United States'
   	order by
   		 trading_year,
   		 state,
   		 perfromance desc),
 tab4 as  ( select
    	t3.*,
    	rank() over(partition by t3.trading_year,t3.state order by t3.perfromance desc ) as rank 
    from 
    	tab3 t3)
    select
      	(select sl.state_name from endeavour.state_lookup sl where sl.state_symbol= t4.state),
      	t4.trading_year,
      	t4.ticker_symbol,
      	(select sl2.ticker_name from endeavour.stocks_lookup sl2 where sl2.ticker_symbol = t4.ticker_symbol),
      	t4.perfromance 
      	from 
      		tab4 t4
      where 
      		t4.rank=1
      order by 
       state_name,
       trading_year
      	
    	
    	
   		 
   	
    select
  		sf.sector_id,
  		round(avg(sf.market_cap),2)
  		from endeavour.stock_fundamentals sf
  		group  by
  			sf.sector_id
    
    
    
    select
    	sl.subsector_id,
    	sl.subsector_name,
    	sl.sector_id
    from endeavour.subsector_lookup sl
    where
    sl.subsector_id=283
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    