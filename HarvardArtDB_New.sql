select*from artifact_metadata;
select*from artifact_media;
select*from artifact_colors;
select*from artifact_metadata where century ='11th century' and culture ='Byzantine';
select distinct culture from artifact_metadata where culture is not null;
select*from artifact_metadata where period ='Archaic period';
select title,accessionyear from artifact_metadata order by accessionyear desc; 
select department, count(*) as total_artifacts from artifact_metadata group by department;
select title,imagecount from artifact_metadata inner join artifact_media on id = objectid where imagecount > 1;
select avg([rank])as average_rank from artifact_media;
select*from artifact_media where colorcount > mediacount; 
select title,datebegin,dateend from artifact_metadata inner join artifact_media on id = objectid where datebegin <= 1600 and dateend >= 1500;
select count(*)as artifact_without_media from artifact_media where mediacount=0;
select distinct hue from artifact_colors where hue is not null;
select top 5 color,count(*)as frequency from artifact_colors group by color order by frequency desc;
select hue,avg([percent])as average_percent from artifact_colors group by hue;
select color,hue,spectrum ,[percent] from artifact_colors where objectid = 388785;
select count(*) as total_color_entires from artifact_colors;
select title,hue from artifact_metadata inner join artifact_colors on id = objectid where culture = 'Byzantine';
select title,hue from artifact_metadata inner join artifact_colors on id = objectid;
select title,culture,[rank] from artifact_metadata inner join artifact_media on id =objectid where period is not null;
select top 10 m.title,a.[rank],c.hue from artifact_metadata as m inner join artifact_media as a on m.id =a.objectid inner join artifact_colors as c on a.objectid =c.objectid where c.hue = 'grey' order by a.[rank] asc;
select classification,count(*) as total_artifacts,avg(mediacount)as average_media_count from artifact_metadata inner join artifact_media on id = objectid group by classification order by total_artifacts desc;
SELECT TABLE_NAME, COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME IN (
    'artifact_metadata',
    'artifact_media',
    'artifact_colors'
)
ORDER BY TABLE_NAME, ORDINAL_POSITION;