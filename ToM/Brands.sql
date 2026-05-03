with 
-- все бренды какие только есть одним столбцом
brand_name as ( 
        select  unnest(ARRAY[
            top_ofm,spont_1, spont_2, brand_1, brand_2, brand_3, brand_4, brand_5,
            brand_6, brand_7, brand_8, brand_9, brand_10,
            brand_11, brand_12, brand_13, brand_14, brand_15,
            brand_16, brand_17, brand_18, brand_19, brand_20,
            brand_21, brand_22, brand_23, brand_24, brand_25,
            brand_26, brand_27, brand_28, brand_29, brand_30,
            brand_31, brand_32, brand_33, brand_34
        ]) as brand_name
        from surv
),
-- список уникальных брендов 
unique_brand_name as ( 
	select distinct brand_name
	from brand_name
	where brand_name is not null and brand_name !=''
),
-- фильтрация ответов удаление дублей
surv_filter as (
	select 
	   top_ofm, spont_1, spont_2,
	   case when brand_1 in (top_ofm, spont_1, spont_2) then null else brand_1 end, 
	   case when brand_2 in (top_ofm, spont_1, spont_2) then null else brand_2 end, 
	   case when brand_3 in (top_ofm, spont_1, spont_2) then null else brand_3 end, 
	   case when brand_4 in (top_ofm, spont_1, spont_2) then null else brand_4 end, 
	   case when brand_5 in (top_ofm, spont_1, spont_2) then null else brand_5 end, 
	   case when brand_6 in (top_ofm, spont_1, spont_2) then null else brand_6 end, 
	   case when brand_7 in (top_ofm, spont_1, spont_2) then null else brand_7 end, 
	   case when brand_8 in (top_ofm, spont_1, spont_2) then null else brand_8 end, 
	   case when brand_9 in (top_ofm, spont_1, spont_2) then null else brand_9 end, 
	   case when brand_10 in (top_ofm, spont_1, spont_2) then null else brand_10 end, 
	   case when brand_11 in (top_ofm, spont_1, spont_2) then null else brand_11 end, 
	   case when brand_12 in (top_ofm, spont_1, spont_2) then null else brand_12 end, 
	   case when brand_13 in (top_ofm, spont_1, spont_2) then null else brand_13 end, 
	   case when brand_14 in (top_ofm, spont_1, spont_2) then null else brand_14 end, 
	   case when brand_15 in (top_ofm, spont_1, spont_2) then null else brand_15 end, 
	   case when brand_16 in (top_ofm, spont_1, spont_2) then null else brand_16 end, 
	   case when brand_17 in (top_ofm, spont_1, spont_2) then null else brand_17 end, 
	   case when brand_18 in (top_ofm, spont_1, spont_2) then null else brand_18 end, 
	   case when brand_19 in (top_ofm, spont_1, spont_2) then null else brand_19 end, 
	   case when brand_20 in (top_ofm, spont_1, spont_2) then null else brand_20 end, 
	   case when brand_21 in (top_ofm, spont_1, spont_2) then null else brand_21 end, 
	   case when brand_22 in (top_ofm, spont_1, spont_2) then null else brand_22 end, 
	   case when brand_23 in (top_ofm, spont_1, spont_2) then null else brand_23 end, 
	   case when brand_24 in (top_ofm, spont_1, spont_2) then null else brand_24 end, 
	   case when brand_25 in (top_ofm, spont_1, spont_2) then null else brand_25 end, 
	   case when brand_26 in (top_ofm, spont_1, spont_2) then null else brand_26 end, 
	   case when brand_27 in (top_ofm, spont_1, spont_2) then null else brand_27 end, 
	   case when brand_28 in (top_ofm, spont_1, spont_2) then null else brand_28 end, 
	   case when brand_29 in (top_ofm, spont_1, spont_2) then null else brand_29 end, 
	   case when brand_30 in (top_ofm, spont_1, spont_2) then null else brand_30 end, 
	   case when brand_31 in (top_ofm, spont_1, spont_2) then null else brand_31 end, 
	   case when brand_32 in (top_ofm, spont_1, spont_2) then null else brand_32 end, 
	   case when brand_33 in (top_ofm, spont_1, spont_2) then null else brand_33 end, 
	   case when brand_34 in (top_ofm, spont_1, spont_2) then null else brand_34 end
	from surv
),
-- список Top of mind с подсчетом
Top_ofm_list as (
	select top_ofm, count (top_ofm) as cnt_top_ofm
	from surv_filter -- отфильтрованная таблица
	where top_ofm is not null and top_ofm !=''
	group by top_ofm
	order by count (top_ofm) desc
),
-- собираем столбцы в список Спонтанных
t_spont as (
	select unnest(ARRAY[spont_1, spont_2]) as spont
	from surv_filter -- отфильтрованная таблица
),
-- список спотнанных с подсчетом
Spont_list as (
	select spont, count(spont) as cnt_spont
	from t_spont 
	where spont is not null and spont !=''
	group by spont
	order by count (spont) desc
),
-- собираем столбцы в список названных с подсказкой
t_brand as (
	select unnest(ARRAY[brand_1, brand_2, brand_3, brand_4, brand_5,
            brand_6, brand_7, brand_8, brand_9, brand_10,
            brand_11, brand_12, brand_13, brand_14, brand_15,
            brand_16, brand_17, brand_18, brand_19, brand_20,
            brand_21, brand_22, brand_23, brand_24, brand_25,
            brand_26, brand_27, brand_28, brand_29, brand_30,
            brand_31, brand_32, brand_33, brand_34]) as brand_name
	from surv_filter -- отфильтрованная таблица
),
-- список c подсказкой с подсчетом
brand_name_list as (
	select brand_name, count(brand_name) as cnt_brand_name
	from t_brand 
	where brand_name is not null and brand_name !=''
	group by brand_name
	order by count (brand_name) desc
)
-- финальная часть, собираем в единую таблицу
select 	ubn.brand_name as "Бренд",
		coalesce (cnt_top_ofm,0) as "Top of mind",  -- меняем NULL на 0
		coalesce (cnt_spont,0)  as "Спонтанное знание",
		coalesce (cnt_brand_name,0) as "C подсказкой"
from unique_brand_name  ubn 
left join Top_ofm_list  tol on ubn.brand_name  = tol.top_ofm
left join Spont_list sl on ubn.brand_name  = sl.spont
left join brand_name_list bnl on ubn.brand_name = bnl.brand_name
order by  coalesce (cnt_top_ofm,0) + coalesce (cnt_spont,0) desc,
		  coalesce (cnt_brand_name,0) desc
limit 20  -- первые 20 брендов 
-- но это не топ 20, там нужны оконные функции