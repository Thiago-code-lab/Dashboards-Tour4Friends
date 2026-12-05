-- Pesquisa parcial. Seed ADITIVO e idempotente; não remapeia reservas históricas.
-- FKs permanecem ativas. Não remove SIM sem mapeamento validado das hospedagens.
-- Quartos estimados e categorias precisam de confirmação comercial.
START TRANSACTION;
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1001','LA HUELLA DEL CAMINO','CID-012',12,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1001' OR (nome='LA HUELLA DEL CAMINO' AND codigo_cidade='CID-012'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LA HUELLA DEL CAMINO' AND codigo_cidade='CID-012'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1002','A - SANTIAGO','CID-012',12,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1002' OR (nome='A - SANTIAGO' AND codigo_cidade='CID-012'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='A - SANTIAGO' AND codigo_cidade='CID-012'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1003','EL PALOMAR DE ATAPUERCA','CID-013',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1003' OR (nome='EL PALOMAR DE ATAPUERCA' AND codigo_cidade='CID-013'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1004','EL HOTEL JACOBEO','CID-014',15,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1004' OR (nome='EL HOTEL JACOBEO' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='EL HOTEL JACOBEO' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1005','CENTRO LOS BRASEROS','CID-014',52,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1005' OR (nome='CENTRO LOS BRASEROS' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CENTRO LOS BRASEROS' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1006','LAR DOS','CID-014',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1006' OR (nome='LAR DOS' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LAR DOS' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1007','LAR','CID-014',19,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1007' OR (nome='LAR' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LAR' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1008','CALIMA','CID-014',5,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1008' OR (nome='CALIMA' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CALIMA' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1009','CUÉNTAME LA PUEBLA','CID-014',17,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1009' OR (nome='CUÉNTAME LA PUEBLA' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CUÉNTAME LA PUEBLA' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1010','ALMIRANTE BONIFAZ','CID-014',69,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1010' OR (nome='ALMIRANTE BONIFAZ' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='ALMIRANTE BONIFAZ' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1011','CORDON','CID-014',33,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1011' OR (nome='CORDON' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CORDON' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1012','BEZANA','CID-014',5,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1012' OR (nome='BEZANA' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='BEZANA' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1013','NORTE Y LONDRES','CID-014',48,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1013' OR (nome='NORTE Y LONDRES' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='NORTE Y LONDRES' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1014','RICE PALACIO DE LOS BLASONES','CID-014',62,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1014' OR (nome='RICE PALACIO DE LOS BLASONES' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='RICE PALACIO DE LOS BLASONES' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1015','BOUTIQUE MUSEO','CID-014',20,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1015' OR (nome='BOUTIQUE MUSEO' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='BOUTIQUE MUSEO' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1016','ART BURGOS 1','CID-014',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1016' OR (nome='ART BURGOS 1' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='ART BURGOS 1' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1017','ART BURGOS 2','CID-014',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1017' OR (nome='ART BURGOS 2' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='ART BURGOS 2' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1018','BURGOS ROOMS CATEDRAL','CID-014',8,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1018' OR (nome='BURGOS ROOMS CATEDRAL' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='BURGOS ROOMS CATEDRAL' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1019','RICE REYES CATOLICOS','CID-014',49,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1019' OR (nome='RICE REYES CATOLICOS' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='RICE REYES CATOLICOS' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1020','ENTREARCOS','CID-014',10,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1020' OR (nome='ENTREARCOS' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='ENTREARCOS' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1021','URBAN BURGOS','CID-014',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1021' OR (nome='URBAN BURGOS' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='URBAN BURGOS' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1022','MESON DEL CID II','CID-014',27,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1022' OR (nome='MESON DEL CID II' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='MESON DEL CID II' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1023','MESON DEL CID','CID-014',28,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1023' OR (nome='MESON DEL CID' AND codigo_cidade='CID-014'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='MESON DEL CID' AND codigo_cidade='CID-014'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1024','LAS POSTAS DE ARGAÑO','CID-015',11,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1024' OR (nome='LAS POSTAS DE ARGAÑO' AND codigo_cidade='CID-015'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LAS POSTAS DE ARGAÑO' AND codigo_cidade='CID-015'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1025','HOSTAL LINARES','CID-015',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1025' OR (nome='HOSTAL LINARES' AND codigo_cidade='CID-015'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='HOSTAL LINARES' AND codigo_cidade='CID-015'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1026','HOTEL BRAZUKA','CID-015',11,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1026' OR (nome='HOTEL BRAZUKA' AND codigo_cidade='CID-015'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL BRAZUKA' AND codigo_cidade='CID-015'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1027','CAMINO DE RABÉ','CID-015',20,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1027' OR (nome='CAMINO DE RABÉ' AND codigo_cidade='CID-015'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CAMINO DE RABÉ' AND codigo_cidade='CID-015'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1028','MESON DE CASTROJERIZ','CID-016',7,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1028' OR (nome='MESON DE CASTROJERIZ' AND codigo_cidade='CID-016'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='MESON DE CASTROJERIZ' AND codigo_cidade='CID-016'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1029','HOTEL LA CACHAVA','CID-016',11,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1029' OR (nome='HOTEL LA CACHAVA' AND codigo_cidade='CID-016'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL LA CACHAVA' AND codigo_cidade='CID-016'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1030','SAN MARTIN','CID-017',12,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1030' OR (nome='SAN MARTIN' AND codigo_cidade='CID-017'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='SAN MARTIN' AND codigo_cidade='CID-017'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1031','PENSIÓN LA VÍA LÁCTEA','CID-017',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1031' OR (nome='PENSIÓN LA VÍA LÁCTEA' AND codigo_cidade='CID-017'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN LA VÍA LÁCTEA' AND codigo_cidade='CID-017'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1032','CAMINO DE SANTIAGO','CID-017',10,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1032' OR (nome='CAMINO DE SANTIAGO' AND codigo_cidade='CID-017'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CAMINO DE SANTIAGO' AND codigo_cidade='CID-017'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1033','ECO HOTEL TERRAFRANCA','CID-017',11,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1033' OR (nome='ECO HOTEL TERRAFRANCA' AND codigo_cidade='CID-017'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='ECO HOTEL TERRAFRANCA' AND codigo_cidade='CID-017'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1034','EL RESBALON','CID-018',7,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1034' OR (nome='EL RESBALON' AND codigo_cidade='CID-018'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='EL RESBALON' AND codigo_cidade='CID-018'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1035','LA CORTE','CID-018',19,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1035' OR (nome='LA CORTE' AND codigo_cidade='CID-018'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LA CORTE' AND codigo_cidade='CID-018'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1036','EL CAMINO','CID-018',2,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1036' OR (nome='EL CAMINO' AND codigo_cidade='CID-018'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='EL CAMINO' AND codigo_cidade='CID-018'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1037','REAL MONASTERIO DE SANTA CLARA','CID-018',8,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1037' OR (nome='REAL MONASTERIO DE SANTA CLARA' AND codigo_cidade='CID-018'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='REAL MONASTERIO DE SANTA CLARA' AND codigo_cidade='CID-018'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1038','REAL MONASTERIO SAN ZOILO','CID-018',52,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1038' OR (nome='REAL MONASTERIO SAN ZOILO' AND codigo_cidade='CID-018'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='REAL MONASTERIO SAN ZOILO' AND codigo_cidade='CID-018'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1039','LAS  CANTIGAS','CID-018',5,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1039' OR (nome='LAS  CANTIGAS' AND codigo_cidade='CID-018'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LAS  CANTIGAS' AND codigo_cidade='CID-018'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1040','INFANTA DOÑA LEONOR','CID-018',10,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1040' OR (nome='INFANTA DOÑA LEONOR' AND codigo_cidade='CID-018'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='INFANTA DOÑA LEONOR' AND codigo_cidade='CID-018'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1041','RIVERO','CID-020',8,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1041' OR (nome='RIVERO' AND codigo_cidade='CID-020'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='RIVERO' AND codigo_cidade='CID-020'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1042','CASTILLO BENAVENTE','CID-020',10,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1042' OR (nome='CASTILLO BENAVENTE' AND codigo_cidade='CID-020'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASTILLO BENAVENTE' AND codigo_cidade='CID-020'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1043','EL PEREGRINO','CID-020',7,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1043' OR (nome='EL PEREGRINO' AND codigo_cidade='CID-020'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='EL PEREGRINO' AND codigo_cidade='CID-020'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1044','EL DELFIN VERDE','CID-021',14,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1044' OR (nome='EL DELFIN VERDE' AND codigo_cidade='CID-021'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='EL DELFIN VERDE' AND codigo_cidade='CID-021'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1045','CASA MIGUEL Y SALLY','CID-021',13,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1045' OR (nome='CASA MIGUEL Y SALLY' AND codigo_cidade='CID-021'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA MIGUEL Y SALLY' AND codigo_cidade='CID-021'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1046','LA MONTAÑA','CID-021',16,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1046' OR (nome='LA MONTAÑA' AND codigo_cidade='CID-021'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LA MONTAÑA' AND codigo_cidade='CID-021'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1047','CATEDRAL','CID-022',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1047' OR (nome='CATEDRAL' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CATEDRAL' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1048','ALDA VIA LEON','CID-022',16,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1048' OR (nome='ALDA VIA LEON' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='ALDA VIA LEON' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1049','SAN MARTIN','CID-022',11,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1049' OR (nome='SAN MARTIN' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='SAN MARTIN' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1051','LA POSADA REGIA','CID-022',17,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1051' OR (nome='LA POSADA REGIA' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LA POSADA REGIA' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1052','NH COLLECTION PLAZA MAYOR','CID-022',58,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1052' OR (nome='NH COLLECTION PLAZA MAYOR' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='NH COLLECTION PLAZA MAYOR' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1053','BOCCALINO II','CID-022',28,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1053' OR (nome='BOCCALINO II' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='BOCCALINO II' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1054','ALDA CENTRO LEON II','CID-022',7,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1054' OR (nome='ALDA CENTRO LEON II' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='ALDA CENTRO LEON II' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1055','INFANTAS DE LEON','CID-022',50,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1055' OR (nome='INFANTAS DE LEON' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='INFANTAS DE LEON' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1056','EL HORNO','CID-022',7,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1056' OR (nome='EL HORNO' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='EL HORNO' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1057','ESPAÑA','CID-022',10,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1057' OR (nome='ESPAÑA' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='ESPAÑA' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1058','AC HOTEL SAN ANTONIO','CID-022',77,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1058' OR (nome='AC HOTEL SAN ANTONIO' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='AC HOTEL SAN ANTONIO' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1059','QUINDOS','CID-022',78,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1059' OR (nome='QUINDOS' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='QUINDOS' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1060','HOTEL RIOSOL','CID-022',104,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1060' OR (nome='HOTEL RIOSOL' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL RIOSOL' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1061','PARADOR DE TURISMO DE LEON','CID-022',62,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1061' OR (nome='PARADOR DE TURISMO DE LEON' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PARADOR DE TURISMO DE LEON' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1062','QUEVEDO','CID-022',17,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1062' OR (nome='QUEVEDO' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='QUEVEDO' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1063','APARTHOTEL EXE CAMPUS SAN MAMES','CID-022',57,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1063' OR (nome='APARTHOTEL EXE CAMPUS SAN MAMES' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='APARTHOTEL EXE CAMPUS SAN MAMES' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1064','SANTOS OVEJERO','CID-022',7,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1064' OR (nome='SANTOS OVEJERO' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='SANTOS OVEJERO' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1065','LA GARGOLA','CID-022',11,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1065' OR (nome='LA GARGOLA' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LA GARGOLA' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1066','ABAD SAN ANTONIO','CID-022',87,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1066' OR (nome='ABAD SAN ANTONIO' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='ABAD SAN ANTONIO' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1357','BERNESGA I','CID-022',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1357' OR (nome='BERNESGA I' AND codigo_cidade='CID-022'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='BERNESGA I' AND codigo_cidade='CID-022'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1067','ALTO PARAMO','CID-023',13,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1067' OR (nome='ALTO PARAMO' AND codigo_cidade='CID-023'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1068','AVENIDA II','CID-023',10,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1068' OR (nome='AVENIDA II' AND codigo_cidade='CID-023'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1069','AVENIDA III','CID-023',38,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1069' OR (nome='AVENIDA III' AND codigo_cidade='CID-023'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1070','DON SUERO DE QUIÑONES','CID-023',10,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1070' OR (nome='DON SUERO DE QUIÑONES' AND codigo_cidade='CID-023'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1071','HOSTAL CANTON PLAZA','CID-023',5,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1071' OR (nome='HOSTAL CANTON PLAZA' AND codigo_cidade='CID-023'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1072','PASO HONROSO','CID-023',28,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1072' OR (nome='PASO HONROSO' AND codigo_cidade='CID-023'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1073','EL KANGURO AUSTRALIANO','CID-023',14,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1073' OR (nome='EL KANGURO AUSTRALIANO' AND codigo_cidade='CID-023'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1074','EL DESCANSO DE WENDY','CID-024',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1074' OR (nome='EL DESCANSO DE WENDY' AND codigo_cidade='CID-024'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='EL DESCANSO DE WENDY' AND codigo_cidade='CID-024'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='EL DESCANSO DE WENDY' AND codigo_cidade='CID-024'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1075','CORUÑA','CID-024',17,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1075' OR (nome='CORUÑA' AND codigo_cidade='CID-024'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CORUÑA' AND codigo_cidade='CID-024'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CORUÑA' AND codigo_cidade='CID-024'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1076','SAN NARCISO','CID-024',11,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1076' OR (nome='SAN NARCISO' AND codigo_cidade='CID-024'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='SAN NARCISO' AND codigo_cidade='CID-024'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='SAN NARCISO' AND codigo_cidade='CID-024'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1077','DELFIN','CID-024',15,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1077' OR (nome='DELFIN' AND codigo_cidade='CID-024'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='DELFIN' AND codigo_cidade='CID-024'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='DELFIN' AND codigo_cidade='CID-024'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1078','JULI','CID-024',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1078' OR (nome='JULI' AND codigo_cidade='CID-024'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='JULI' AND codigo_cidade='CID-024'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='JULI' AND codigo_cidade='CID-024'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1079','LA PAZ','CID-024',33,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1079' OR (nome='LA PAZ' AND codigo_cidade='CID-024'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LA PAZ' AND codigo_cidade='CID-024'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='LA PAZ' AND codigo_cidade='CID-024'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1080','CUCA LA VAINA','CID-024',7,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1080' OR (nome='CUCA LA VAINA' AND codigo_cidade='CID-024'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CUCA LA VAINA' AND codigo_cidade='CID-024'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CUCA LA VAINA' AND codigo_cidade='CID-024'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1081','MONTERREY','CID-024',20,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1081' OR (nome='MONTERREY' AND codigo_cidade='CID-024'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='MONTERREY' AND codigo_cidade='CID-024'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='MONTERREY' AND codigo_cidade='CID-024'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1082','EL TRASGU DE FONCEBADON','CID-025',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1082' OR (nome='EL TRASGU DE FONCEBADON' AND codigo_cidade='CID-025'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='EL TRASGU DE FONCEBADON' AND codigo_cidade='CID-025'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='EL TRASGU DE FONCEBADON' AND codigo_cidade='CID-025'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1083','CONVENTO  DE FONCEBADON','CID-025',13,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1083' OR (nome='CONVENTO  DE FONCEBADON' AND codigo_cidade='CID-025'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CONVENTO  DE FONCEBADON' AND codigo_cidade='CID-025'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CONVENTO  DE FONCEBADON' AND codigo_cidade='CID-025'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1084','HOSTERIA EL REFUGIO','CID-025',7,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1084' OR (nome='HOSTERIA EL REFUGIO' AND codigo_cidade='CID-025'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='HOSTERIA EL REFUGIO' AND codigo_cidade='CID-025'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='HOSTERIA EL REFUGIO' AND codigo_cidade='CID-025'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1085','EL DESCANSO DE GAIA','CID-025',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1085' OR (nome='EL DESCANSO DE GAIA' AND codigo_cidade='CID-025'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='EL DESCANSO DE GAIA' AND codigo_cidade='CID-025'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='EL DESCANSO DE GAIA' AND codigo_cidade='CID-025'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1086','EL TESIN','CID-025',3,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1086' OR (nome='EL TESIN' AND codigo_cidade='CID-025'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='EL TESIN' AND codigo_cidade='CID-025'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='EL TESIN' AND codigo_cidade='CID-025'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1087','LA CANDELA','CID-025',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1087' OR (nome='LA CANDELA' AND codigo_cidade='CID-025'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LA CANDELA' AND codigo_cidade='CID-025'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='LA CANDELA' AND codigo_cidade='CID-025'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1088','EL PALACIO','CID-026',14,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1088' OR (nome='EL PALACIO' AND codigo_cidade='CID-026'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='EL PALACIO' AND codigo_cidade='CID-026'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='EL PALACIO' AND codigo_cidade='CID-026'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1089','CASA MORROSCO','CID-026',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1089' OR (nome='CASA MORROSCO' AND codigo_cidade='CID-026'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA MORROSCO' AND codigo_cidade='CID-026'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CASA MORROSCO' AND codigo_cidade='CID-026'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1090','AC PONFERRADA','CID-026',45,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1090' OR (nome='AC PONFERRADA' AND codigo_cidade='CID-026'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='AC PONFERRADA' AND codigo_cidade='CID-026'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='AC PONFERRADA' AND codigo_cidade='CID-026'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1091','AROI BIERZO PLAZA','CID-026',29,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1091' OR (nome='AROI BIERZO PLAZA' AND codigo_cidade='CID-026'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='AROI BIERZO PLAZA' AND codigo_cidade='CID-026'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='AROI BIERZO PLAZA' AND codigo_cidade='CID-026'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1092','NIRVANA','CID-026',20,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1092' OR (nome='NIRVANA' AND codigo_cidade='CID-026'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='NIRVANA' AND codigo_cidade='CID-026'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='NIRVANA' AND codigo_cidade='CID-026'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1093','LOS ROSALES','CID-026',16,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1093' OR (nome='LOS ROSALES' AND codigo_cidade='CID-026'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LOS ROSALES' AND codigo_cidade='CID-026'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='LOS ROSALES' AND codigo_cidade='CID-026'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1094','AROI PONFERRADA','CID-026',27,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1094' OR (nome='AROI PONFERRADA' AND codigo_cidade='CID-026'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='AROI PONFERRADA' AND codigo_cidade='CID-026'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='AROI PONFERRADA' AND codigo_cidade='CID-026'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1095','LA CASA DEL PEREGRINO','CID-026',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1095' OR (nome='LA CASA DEL PEREGRINO' AND codigo_cidade='CID-026'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LA CASA DEL PEREGRINO' AND codigo_cidade='CID-026'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='LA CASA DEL PEREGRINO' AND codigo_cidade='CID-026'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1096','LAMAGRANDE SIGLO XIX','CID-027',9,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1096' OR (nome='LAMAGRANDE SIGLO XIX' AND codigo_cidade='CID-027'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LAMAGRANDE SIGLO XIX' AND codigo_cidade='CID-027'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='LAMAGRANDE SIGLO XIX' AND codigo_cidade='CID-027'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1097','VILLA DE CACABELOS','CID-027',32,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1097' OR (nome='VILLA DE CACABELOS' AND codigo_cidade='CID-027'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='VILLA DE CACABELOS' AND codigo_cidade='CID-027'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='VILLA DE CACABELOS' AND codigo_cidade='CID-027'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1098','LA CASITA DE TEROBE','CID-027',3,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1098' OR (nome='LA CASITA DE TEROBE' AND codigo_cidade='CID-027'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LA CASITA DE TEROBE' AND codigo_cidade='CID-027'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='LA CASITA DE TEROBE' AND codigo_cidade='CID-027'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1099','LAS PALMERAS','CID-027',18,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1099' OR (nome='LAS PALMERAS' AND codigo_cidade='CID-027'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LAS PALMERAS' AND codigo_cidade='CID-027'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='LAS PALMERAS' AND codigo_cidade='CID-027'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1100','HOSTAL CAMPONARAYA','CID-027',4,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1100' OR (nome='HOSTAL CAMPONARAYA' AND codigo_cidade='CID-027'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='HOSTAL CAMPONARAYA' AND codigo_cidade='CID-027'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='HOSTAL CAMPONARAYA' AND codigo_cidade='CID-027'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1101','TRES CAMPANAS','CID-027',4,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1101' OR (nome='TRES CAMPANAS' AND codigo_cidade='CID-027'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='TRES CAMPANAS' AND codigo_cidade='CID-027'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='TRES CAMPANAS' AND codigo_cidade='CID-027'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1102','LA PUERTA DEL PERDON','CID-027',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1102' OR (nome='LA PUERTA DEL PERDON' AND codigo_cidade='CID-027'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LA PUERTA DEL PERDON' AND codigo_cidade='CID-027'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='LA PUERTA DEL PERDON' AND codigo_cidade='CID-027'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1103','BURBIA','CID-027',5,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1103' OR (nome='BURBIA' AND codigo_cidade='CID-027'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='BURBIA' AND codigo_cidade='CID-027'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='BURBIA' AND codigo_cidade='CID-027'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1104','LAS ROCAS','CID-028',3,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1104' OR (nome='LAS ROCAS' AND codigo_cidade='CID-028'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LAS ROCAS' AND codigo_cidade='CID-028'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='LAS ROCAS' AND codigo_cidade='CID-028'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1105','FERNANDEZ','CID-028',5,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1105' OR (nome='FERNANDEZ' AND codigo_cidade='CID-028'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='FERNANDEZ' AND codigo_cidade='CID-028'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='FERNANDEZ' AND codigo_cidade='CID-028'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1106','CAMYNOS','CID-028',3,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1106' OR (nome='CAMYNOS' AND codigo_cidade='CID-028'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CAMYNOS' AND codigo_cidade='CID-028'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CAMYNOS' AND codigo_cidade='CID-028'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1107','EL PEREGRINO','CID-028',5,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1107' OR (nome='EL PEREGRINO' AND codigo_cidade='CID-028'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='EL PEREGRINO' AND codigo_cidade='CID-028'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='EL PEREGRINO' AND codigo_cidade='CID-028'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1108','VALCARCE','CID-028',45,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1108' OR (nome='VALCARCE' AND codigo_cidade='CID-028'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='VALCARCE' AND codigo_cidade='CID-028'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='VALCARCE' AND codigo_cidade='CID-028'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1109','ANCARES','CID-028',15,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1109' OR (nome='ANCARES' AND codigo_cidade='CID-028'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='ANCARES' AND codigo_cidade='CID-028'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='ANCARES' AND codigo_cidade='CID-028'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1110','NOVA RUTA','CID-028',13,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1110' OR (nome='NOVA RUTA' AND codigo_cidade='CID-028'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='NOVA RUTA' AND codigo_cidade='CID-028'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='NOVA RUTA' AND codigo_cidade='CID-028'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1111','CASA NAVARRO','CID-029',3,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1111' OR (nome='CASA NAVARRO' AND codigo_cidade='CID-029'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA NAVARRO' AND codigo_cidade='CID-029'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CASA NAVARRO' AND codigo_cidade='CID-029'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1112','CASA O CEBREIRO','CID-029',5,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1112' OR (nome='CASA O CEBREIRO' AND codigo_cidade='CID-029'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA O CEBREIRO' AND codigo_cidade='CID-029'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CASA O CEBREIRO' AND codigo_cidade='CID-029'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1113','CASA VALIÑA','CID-029',5,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1113' OR (nome='CASA VALIÑA' AND codigo_cidade='CID-029'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA VALIÑA' AND codigo_cidade='CID-029'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CASA VALIÑA' AND codigo_cidade='CID-029'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1114','CASA ANTÓN','CID-029',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1114' OR (nome='CASA ANTÓN' AND codigo_cidade='CID-029'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA ANTÓN' AND codigo_cidade='CID-029'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CASA ANTÓN' AND codigo_cidade='CID-029'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1115','CASA CAROLO','CID-029',18,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1115' OR (nome='CASA CAROLO' AND codigo_cidade='CID-029'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA CAROLO' AND codigo_cidade='CID-029'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CASA CAROLO' AND codigo_cidade='CID-029'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1116','A VENTA CELTA','CID-029',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1116' OR (nome='A VENTA CELTA' AND codigo_cidade='CID-029'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='A VENTA CELTA' AND codigo_cidade='CID-029'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='A VENTA CELTA' AND codigo_cidade='CID-029'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1117','FRADE','CID-029',5,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1117' OR (nome='FRADE' AND codigo_cidade='CID-029'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='FRADE' AND codigo_cidade='CID-029'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='FRADE' AND codigo_cidade='CID-029'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1118','ALBERGUERÍA FRADE','CID-029',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1118' OR (nome='ALBERGUERÍA FRADE' AND codigo_cidade='CID-029'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='ALBERGUERÍA FRADE' AND codigo_cidade='CID-029'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='ALBERGUERÍA FRADE' AND codigo_cidade='CID-029'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1119','CASA SIMON','CID-030',4,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1119' OR (nome='CASA SIMON' AND codigo_cidade='CID-030'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA SIMON' AND codigo_cidade='CID-030'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CASA SIMON' AND codigo_cidade='CID-030'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1120','PENSIÓN BOUTIQUE TRIACASTELA','CID-030',4,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1120' OR (nome='PENSIÓN BOUTIQUE TRIACASTELA' AND codigo_cidade='CID-030'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN BOUTIQUE TRIACASTELA' AND codigo_cidade='CID-030'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN BOUTIQUE TRIACASTELA' AND codigo_cidade='CID-030'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1121','PENSION VILA DE TRIACASTELA','CID-030',3,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1121' OR (nome='PENSION VILA DE TRIACASTELA' AND codigo_cidade='CID-030'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION VILA DE TRIACASTELA' AND codigo_cidade='CID-030'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION VILA DE TRIACASTELA' AND codigo_cidade='CID-030'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1122','O NOVO','CID-030',2,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1122' OR (nome='O NOVO' AND codigo_cidade='CID-030'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='O NOVO' AND codigo_cidade='CID-030'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='O NOVO' AND codigo_cidade='CID-030'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1123','PENSION LEMOS','CID-030',12,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1123' OR (nome='PENSION LEMOS' AND codigo_cidade='CID-030'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION LEMOS' AND codigo_cidade='CID-030'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION LEMOS' AND codigo_cidade='CID-030'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1124','CASA OLGA','CID-030',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1124' OR (nome='CASA OLGA' AND codigo_cidade='CID-030'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA OLGA' AND codigo_cidade='CID-030'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CASA OLGA' AND codigo_cidade='CID-030'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1125','CASA DAVID','CID-030',9,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1125' OR (nome='CASA DAVID' AND codigo_cidade='CID-030'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA DAVID' AND codigo_cidade='CID-030'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CASA DAVID' AND codigo_cidade='CID-030'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1126','PENSIÓN VILASANTE','CID-030',15,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1126' OR (nome='PENSIÓN VILASANTE' AND codigo_cidade='CID-030'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN VILASANTE' AND codigo_cidade='CID-030'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN VILASANTE' AND codigo_cidade='CID-030'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1127','PENSION CUATRO CAMINOS','CID-031',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1127' OR (nome='PENSION CUATRO CAMINOS' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION CUATRO CAMINOS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION CUATRO CAMINOS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION CUATRO CAMINOS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1128','PRAZA CAMELIAS','CID-031',12,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1128' OR (nome='PRAZA CAMELIAS' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PRAZA CAMELIAS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PRAZA CAMELIAS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PRAZA CAMELIAS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1129','PENSION SARRIA','CID-031',15,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1129' OR (nome='PENSION SARRIA' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION SARRIA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION SARRIA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION SARRIA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1130','PENSION LA ESTACION UNO','CID-031',4,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1130' OR (nome='PENSION LA ESTACION UNO' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION LA ESTACION UNO' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION LA ESTACION UNO' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION LA ESTACION UNO' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1131','LA ESTACIÓN','CID-031',5,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1131' OR (nome='LA ESTACIÓN' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LA ESTACIÓN' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='LA ESTACIÓN' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='LA ESTACIÓN' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1132','XARDÍN DE ESTRELAS','CID-031',4,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1132' OR (nome='XARDÍN DE ESTRELAS' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='XARDÍN DE ESTRELAS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='XARDÍN DE ESTRELAS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='XARDÍN DE ESTRELAS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1133','PENSIÓN CASTIÑEIRAS','CID-031',2,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1133' OR (nome='PENSIÓN CASTIÑEIRAS' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN CASTIÑEIRAS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN CASTIÑEIRAS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN CASTIÑEIRAS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1134','CASA MATÍAS','CID-031',10,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1134' OR (nome='CASA MATÍAS' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA MATÍAS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CASA MATÍAS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='CASA MATÍAS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1135','MAR DE PLATA','CID-031',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1135' OR (nome='MAR DE PLATA' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='MAR DE PLATA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='MAR DE PLATA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='MAR DE PLATA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1136','HOTEL MAR DE PLATA','CID-031',25,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1136' OR (nome='HOTEL MAR DE PLATA' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL MAR DE PLATA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL MAR DE PLATA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL MAR DE PLATA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1137','PENSIÓN MATÍAS ROOMS','CID-031',8,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1137' OR (nome='PENSIÓN MATÍAS ROOMS' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN MATÍAS ROOMS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN MATÍAS ROOMS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN MATÍAS ROOMS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1138','CASA SOLANCE','CID-031',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1138' OR (nome='CASA SOLANCE' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA SOLANCE' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CASA SOLANCE' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='CASA SOLANCE' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1139','TRAVESIA ROOMS','CID-031',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1139' OR (nome='TRAVESIA ROOMS' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='TRAVESIA ROOMS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='TRAVESIA ROOMS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='TRAVESIA ROOMS' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1140','PENSION LA CASONA DE SARRIA','CID-031',8,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1140' OR (nome='PENSION LA CASONA DE SARRIA' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION LA CASONA DE SARRIA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION LA CASONA DE SARRIA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION LA CASONA DE SARRIA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1141','ESCALINATA','CID-031',3,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1141' OR (nome='ESCALINATA' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='ESCALINATA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='ESCALINATA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='ESCALINATA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1142','PENSION GRECO 8','CID-031',7,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1142' OR (nome='PENSION GRECO 8' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION GRECO 8' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION GRECO 8' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION GRECO 8' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1143','AQUA ROOMS SARRIA','CID-031',4,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1143' OR (nome='AQUA ROOMS SARRIA' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='AQUA ROOMS SARRIA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='AQUA ROOMS SARRIA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='AQUA ROOMS SARRIA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1144','CASA BARAN','CID-031',4,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1144' OR (nome='CASA BARAN' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA BARAN' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CASA BARAN' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='CASA BARAN' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1145','ESCALINATA II','CID-031',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1145' OR (nome='ESCALINATA II' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='ESCALINATA II' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='ESCALINATA II' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='ESCALINATA II' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1146','CASA TABOADA','CID-031',3,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1146' OR (nome='CASA TABOADA' AND codigo_cidade='CID-031'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA TABOADA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CASA TABOADA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='CASA TABOADA' AND codigo_cidade='CID-031'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1147','PENSIÓN BOAVISTA','CID-032',5,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1147' OR (nome='PENSIÓN BOAVISTA' AND codigo_cidade='CID-032'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN BOAVISTA' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN BOAVISTA' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN BOAVISTA' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1148','VILLAJARDÍN','CID-032',36,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1148' OR (nome='VILLAJARDÍN' AND codigo_cidade='CID-032'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='VILLAJARDÍN' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='VILLAJARDÍN' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='VILLAJARDÍN' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1149','PORTOSANTIAGO BOUTIQUE & ROOMS','CID-032',10,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1149' OR (nome='PORTOSANTIAGO BOUTIQUE & ROOMS' AND codigo_cidade='CID-032'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PORTOSANTIAGO BOUTIQUE & ROOMS' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PORTOSANTIAGO BOUTIQUE & ROOMS' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PORTOSANTIAGO BOUTIQUE & ROOMS' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1150','ARENAS PORTO','CID-032',15,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1150' OR (nome='ARENAS PORTO' AND codigo_cidade='CID-032'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='ARENAS PORTO' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='ARENAS PORTO' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='ARENAS PORTO' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1151','CASA SAN NICOLÁS','CID-032',8,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1151' OR (nome='CASA SAN NICOLÁS' AND codigo_cidade='CID-032'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA SAN NICOLÁS' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CASA SAN NICOLÁS' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='CASA SAN NICOLÁS' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1152','CASA DO MAESTRO','CID-032',9,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1152' OR (nome='CASA DO MAESTRO' AND codigo_cidade='CID-032'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA DO MAESTRO' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CASA DO MAESTRO' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='CASA DO MAESTRO' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1153','POSADA DEL CAMINO','CID-032',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1153' OR (nome='POSADA DEL CAMINO' AND codigo_cidade='CID-032'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='POSADA DEL CAMINO' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='POSADA DEL CAMINO' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='POSADA DEL CAMINO' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1154','EL CAMINANTE II','CID-032',14,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1154' OR (nome='EL CAMINANTE II' AND codigo_cidade='CID-032'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='EL CAMINANTE II' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='EL CAMINANTE II' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='EL CAMINANTE II' AND codigo_cidade='CID-032'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1155','ARENAS PALAS','CID-033',15,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1155' OR (nome='ARENAS PALAS' AND codigo_cidade='CID-033'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='ARENAS PALAS' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='ARENAS PALAS' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='ARENAS PALAS' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1156','ACUBILLO','CID-033',10,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1156' OR (nome='ACUBILLO' AND codigo_cidade='CID-033'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='ACUBILLO' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='ACUBILLO' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='ACUBILLO' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1157','PENSION PARDELLAS','CID-033',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1157' OR (nome='PENSION PARDELLAS' AND codigo_cidade='CID-033'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION PARDELLAS' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION PARDELLAS' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION PARDELLAS' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1158','HOTEL TRINA 20','CID-033',9,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1158' OR (nome='HOTEL TRINA 20' AND codigo_cidade='CID-033'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL TRINA 20' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL TRINA 20' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL TRINA 20' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1159','CASA BENILDE','CID-033',18,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1159' OR (nome='CASA BENILDE' AND codigo_cidade='CID-033'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA BENILDE' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CASA BENILDE' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='CASA BENILDE' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1160','PENSIÓN AS HORTAS','CID-033',7,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1160' OR (nome='PENSIÓN AS HORTAS' AND codigo_cidade='CID-033'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN AS HORTAS' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN AS HORTAS' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN AS HORTAS' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1161','PENSION A FONTE','CID-033',9,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1161' OR (nome='PENSION A FONTE' AND codigo_cidade='CID-033'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION A FONTE' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION A FONTE' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION A FONTE' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1162','PENSION SAN MARCOS','CID-033',10,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1162' OR (nome='PENSION SAN MARCOS' AND codigo_cidade='CID-033'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION SAN MARCOS' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION SAN MARCOS' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION SAN MARCOS' AND codigo_cidade='CID-033'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1163','LA CASONA DE NENE','CID-034',7,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1163' OR (nome='LA CASONA DE NENE' AND codigo_cidade='CID-034'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LA CASONA DE NENE' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='LA CASONA DE NENE' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='LA CASONA DE NENE' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1164','CASA TEODORA BY ADELOLÓ','CID-034',27,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1164' OR (nome='CASA TEODORA BY ADELOLÓ' AND codigo_cidade='CID-034'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA TEODORA BY ADELOLÓ' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CASA TEODORA BY ADELOLÓ' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='CASA TEODORA BY ADELOLÓ' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1165','MAISON ONLY','CID-034',13,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1165' OR (nome='MAISON ONLY' AND codigo_cidade='CID-034'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='MAISON ONLY' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='MAISON ONLY' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='MAISON ONLY' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1166','CASA DO CABO','CID-034',10,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1166' OR (nome='CASA DO CABO' AND codigo_cidade='CID-034'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA DO CABO' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CASA DO CABO' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='CASA DO CABO' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1167','PENSIÓN CASA BLANCA','CID-034',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1167' OR (nome='PENSIÓN CASA BLANCA' AND codigo_cidade='CID-034'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN CASA BLANCA' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN CASA BLANCA' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN CASA BLANCA' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1168','PENSION LUIS','CID-034',8,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1168' OR (nome='PENSION LUIS' AND codigo_cidade='CID-034'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION LUIS' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION LUIS' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION LUIS' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1169','CARBALLEIRA III','CID-034',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1169' OR (nome='CARBALLEIRA III' AND codigo_cidade='CID-034'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CARBALLEIRA III' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CARBALLEIRA III' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='CARBALLEIRA III' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1170','CARBALLEIRA','CID-034',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1170' OR (nome='CARBALLEIRA' AND codigo_cidade='CID-034'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CARBALLEIRA' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CARBALLEIRA' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='CARBALLEIRA' AND codigo_cidade='CID-034'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1171','9 DE ABRIL ''3''','CID-035',3,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1171' OR (nome='9 DE ABRIL ''3''' AND codigo_cidade='CID-035'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='9 DE ABRIL ''3''' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='9 DE ABRIL ''3''' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='9 DE ABRIL ''3''' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1172','PENSIÓN 9 DE ABRIL 4','CID-035',3,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1172' OR (nome='PENSIÓN 9 DE ABRIL 4' AND codigo_cidade='CID-035'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN 9 DE ABRIL 4' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN 9 DE ABRIL 4' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN 9 DE ABRIL 4' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1173','PENSION MYRIAN O PEDROUZO','CID-035',3,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1173' OR (nome='PENSION MYRIAN O PEDROUZO' AND codigo_cidade='CID-035'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION MYRIAN O PEDROUZO' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION MYRIAN O PEDROUZO' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION MYRIAN O PEDROUZO' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1174','9 DE ABRIL','CID-035',5,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1174' OR (nome='9 DE ABRIL' AND codigo_cidade='CID-035'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='9 DE ABRIL' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='9 DE ABRIL' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='9 DE ABRIL' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1175','9 DE ABRIL ''2''','CID-035',3,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1175' OR (nome='9 DE ABRIL ''2''' AND codigo_cidade='CID-035'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='9 DE ABRIL ''2''' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='9 DE ABRIL ''2''' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='9 DE ABRIL ''2''' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1176','PENSION AMENEIRAL','CID-035',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1176' OR (nome='PENSION AMENEIRAL' AND codigo_cidade='CID-035'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION AMENEIRAL' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION AMENEIRAL' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION AMENEIRAL' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1177','PEREGRINA GRUPO PENSIONES 2','CID-035',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1177' OR (nome='PEREGRINA GRUPO PENSIONES 2' AND codigo_cidade='CID-035'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PEREGRINA GRUPO PENSIONES 2' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PEREGRINA GRUPO PENSIONES 2' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PEREGRINA GRUPO PENSIONES 2' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1178','PEREGRINA GRUPO PENSIONES','CID-035',5,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1178' OR (nome='PEREGRINA GRUPO PENSIONES' AND codigo_cidade='CID-035'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PEREGRINA GRUPO PENSIONES' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PEREGRINA GRUPO PENSIONES' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PEREGRINA GRUPO PENSIONES' AND codigo_cidade='CID-035'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1179','ALDA CATEDRAL','CID-036',19,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1179' OR (nome='ALDA CATEDRAL' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='ALDA CATEDRAL' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='ALDA CATEDRAL' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='ALDA CATEDRAL' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='ALDA CATEDRAL' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='ALDA CATEDRAL' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='ALDA CATEDRAL' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1180','FONSECA','CID-036',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1180' OR (nome='FONSECA' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='FONSECA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='FONSECA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='FONSECA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='FONSECA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='FONSECA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='FONSECA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1181','LIBREDÓN','CID-036',19,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1181' OR (nome='LIBREDÓN' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='LIBREDÓN' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='LIBREDÓN' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='LIBREDÓN' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='LIBREDÓN' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='LIBREDÓN' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='LIBREDÓN' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1182','HOTEL PLAZA OBRADOIRO','CID-036',14,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1182' OR (nome='HOTEL PLAZA OBRADOIRO' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL PLAZA OBRADOIRO' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL PLAZA OBRADOIRO' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL PLAZA OBRADOIRO' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL PLAZA OBRADOIRO' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL PLAZA OBRADOIRO' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL PLAZA OBRADOIRO' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1183','MONTES','CID-036',16,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1183' OR (nome='MONTES' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='MONTES' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='MONTES' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='MONTES' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='MONTES' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='MONTES' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='MONTES' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1184','RÚA VILLAR','CID-036',17,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1184' OR (nome='RÚA VILLAR' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='RÚA VILLAR' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='RÚA VILLAR' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='RÚA VILLAR' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='RÚA VILLAR' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='RÚA VILLAR' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='RÚA VILLAR' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1185','SAN JAIME','CID-036',5,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1185' OR (nome='SAN JAIME' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='SAN JAIME' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='SAN JAIME' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='SAN JAIME' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='SAN JAIME' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='SAN JAIME' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='SAN JAIME' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1186','PENSION ''CASA CELSA - BARBANTES''','CID-036',17,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1186' OR (nome='PENSION ''CASA CELSA - BARBANTES''' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION ''CASA CELSA - BARBANTES''' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION ''CASA CELSA - BARBANTES''' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION ''CASA CELSA - BARBANTES''' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION ''CASA CELSA - BARBANTES''' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION ''CASA CELSA - BARBANTES''' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION ''CASA CELSA - BARBANTES''' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1187','RAMOS','CID-036',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1187' OR (nome='RAMOS' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='RAMOS' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='RAMOS' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='RAMOS' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='RAMOS' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='RAMOS' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='RAMOS' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1188','PRAZA DA QUINTANA','CID-036',26,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1188' OR (nome='PRAZA DA QUINTANA' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PRAZA DA QUINTANA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PRAZA DA QUINTANA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PRAZA DA QUINTANA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='PRAZA DA QUINTANA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='PRAZA DA QUINTANA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='PRAZA DA QUINTANA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1189','CASA DA BALCONADA','CID-036',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1189' OR (nome='CASA DA BALCONADA' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='CASA DA BALCONADA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='CASA DA BALCONADA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='CASA DA BALCONADA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='CASA DA BALCONADA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='CASA DA BALCONADA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='CASA DA BALCONADA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1190','AIRAS NUNES','CID-036',10,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1190' OR (nome='AIRAS NUNES' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='AIRAS NUNES' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='AIRAS NUNES' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='AIRAS NUNES' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='AIRAS NUNES' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='AIRAS NUNES' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='AIRAS NUNES' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1191','PENSIÓN O CÓDICE','CID-036',10,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1191' OR (nome='PENSIÓN O CÓDICE' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN O CÓDICE' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN O CÓDICE' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN O CÓDICE' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN O CÓDICE' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN O CÓDICE' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN O CÓDICE' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1192','PENSIÓN RÚA NOVA','CID-036',11,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1192' OR (nome='PENSIÓN RÚA NOVA' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN RÚA NOVA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN RÚA NOVA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN RÚA NOVA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN RÚA NOVA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN RÚA NOVA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN RÚA NOVA' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1193','PARADOR HOSTAL DOS REIS CATÓLICOS','CID-036',136,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1193' OR (nome='PARADOR HOSTAL DOS REIS CATÓLICOS' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='PARADOR HOSTAL DOS REIS CATÓLICOS' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='PARADOR HOSTAL DOS REIS CATÓLICOS' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='PARADOR HOSTAL DOS REIS CATÓLICOS' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='PARADOR HOSTAL DOS REIS CATÓLICOS' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='PARADOR HOSTAL DOS REIS CATÓLICOS' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='PARADOR HOSTAL DOS REIS CATÓLICOS' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1194','SANTA CRUZ','CID-036',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1194' OR (nome='SANTA CRUZ' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='SANTA CRUZ' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='SANTA CRUZ' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='SANTA CRUZ' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='SANTA CRUZ' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='SANTA CRUZ' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='SANTA CRUZ' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1195','ACIBECHE','CID-036',3,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1195' OR (nome='ACIBECHE' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='ACIBECHE' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='ACIBECHE' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='ACIBECHE' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='ACIBECHE' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='ACIBECHE' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='ACIBECHE' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1196','25 DE JULIO','CID-036',7,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1196' OR (nome='25 DE JULIO' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='25 DE JULIO' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='25 DE JULIO' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='25 DE JULIO' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='25 DE JULIO' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='25 DE JULIO' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='25 DE JULIO' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1197','5 CAMINOS','CID-036',5,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1197' OR (nome='5 CAMINOS' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='5 CAMINOS' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='5 CAMINOS' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='5 CAMINOS' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='5 CAMINOS' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='5 CAMINOS' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='5 CAMINOS' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1198','MONTENEGRO','CID-036',15,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1198' OR (nome='MONTENEGRO' AND codigo_cidade='CID-036'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-001',p.codigo_parceiro FROM parceiro p WHERE nome='MONTENEGRO' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-001' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-002',p.codigo_parceiro FROM parceiro p WHERE nome='MONTENEGRO' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-002' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-003',p.codigo_parceiro FROM parceiro p WHERE nome='MONTENEGRO' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-003' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='MONTENEGRO' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='MONTENEGRO' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='MONTENEGRO' AND codigo_cidade='CID-036'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1199','DOCAS HOTEL','CID-037',40,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1199' OR (nome='DOCAS HOTEL' AND codigo_cidade='CID-037'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1200','ESTALAGEM SANTA IRIA HOTEL & SPA','CID-039',20,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1200' OR (nome='ESTALAGEM SANTA IRIA HOTEL & SPA' AND codigo_cidade='CID-039'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1201','HOTEL VILA GALÉ COLLECTION TOMAR','CID-039',100,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1201' OR (nome='HOTEL VILA GALÉ COLLECTION TOMAR' AND codigo_cidade='CID-039'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1202','HOTEL TROVADOR','CID-039',30,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1202' OR (nome='HOTEL TROVADOR' AND codigo_cidade='CID-039'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1203','THOMAR BOUTIQUE HOTEL','CID-039',24,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1203' OR (nome='THOMAR BOUTIQUE HOTEL' AND codigo_cidade='CID-039'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1204','CASA DOS OFÍCIOS HOTEL','CID-039',14,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1204' OR (nome='CASA DOS OFÍCIOS HOTEL' AND codigo_cidade='CID-039'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1205','HOTEL REPÚBLICA','CID-039',19,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1205' OR (nome='HOTEL REPÚBLICA' AND codigo_cidade='CID-039'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1206','CASA DOS AROMAS','CID-040',21,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1206' OR (nome='CASA DOS AROMAS' AND codigo_cidade='CID-040'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1207','HOTEL BOTÂNICO DE COIMBRA','CID-040',20,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1207' OR (nome='HOTEL BOTÂNICO DE COIMBRA' AND codigo_cidade='CID-040'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1208','IBN ARRIK','CID-040',23,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1208' OR (nome='IBN ARRIK' AND codigo_cidade='CID-040'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1209','NH COIMBRA DONA INÊS','CID-040',122,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1209' OR (nome='NH COIMBRA DONA INÊS' AND codigo_cidade='CID-040'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1210','SAPIENTIA BOUTIQUE HOTEL APARTAMENTO','CID-040',22,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1210' OR (nome='SAPIENTIA BOUTIQUE HOTEL APARTAMENTO' AND codigo_cidade='CID-040'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1211','HOTEL MONDEGO','CID-040',29,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1211' OR (nome='HOTEL MONDEGO' AND codigo_cidade='CID-040'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1212','HOTEL CONDE DE ÁGUEDA','CID-041',28,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1212' OR (nome='HOTEL CONDE DE ÁGUEDA' AND codigo_cidade='CID-041'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1213','IN GOLD HOTEL & SPA','CID-041',83,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1213' OR (nome='IN GOLD HOTEL & SPA' AND codigo_cidade='CID-041'));
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1214','TOREL PRIVATE COLLECTION','CID-042',16,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1214' OR (nome='TOREL PRIVATE COLLECTION' AND codigo_cidade='CID-042'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='TOREL PRIVATE COLLECTION' AND codigo_cidade='CID-042'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='TOREL PRIVATE COLLECTION' AND codigo_cidade='CID-042'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1215','705 O’PORTO HOTEL','CID-042',85,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1215' OR (nome='705 O’PORTO HOTEL' AND codigo_cidade='CID-042'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='705 O’PORTO HOTEL' AND codigo_cidade='CID-042'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='705 O’PORTO HOTEL' AND codigo_cidade='CID-042'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1216','HOTEL BAGOEIRA','CID-044',54,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1216' OR (nome='HOTEL BAGOEIRA' AND codigo_cidade='CID-044'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL BAGOEIRA' AND codigo_cidade='CID-044'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1217','HOTEL FLOR DO MINHO','CID-048',25,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1217' OR (nome='HOTEL FLOR DO MINHO' AND codigo_cidade='CID-048'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL FLOR DO MINHO' AND codigo_cidade='CID-048'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL FLOR DO MINHO' AND codigo_cidade='CID-048'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1218','POUSADA DE SÃO TEOTÓNIO','CID-048',18,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1218' OR (nome='POUSADA DE SÃO TEOTÓNIO' AND codigo_cidade='CID-048'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='POUSADA DE SÃO TEOTÓNIO' AND codigo_cidade='CID-048'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='POUSADA DE SÃO TEOTÓNIO' AND codigo_cidade='CID-048'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1219','QUINTA GRANDE DA RAPOSEIRA','CID-048',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1219' OR (nome='QUINTA GRANDE DA RAPOSEIRA' AND codigo_cidade='CID-048'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='QUINTA GRANDE DA RAPOSEIRA' AND codigo_cidade='CID-048'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='QUINTA GRANDE DA RAPOSEIRA' AND codigo_cidade='CID-048'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1220','LARA HOTEL - SOCIEDADE TURÍSTICA DO MINHO LDA','CID-048',54,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1220' OR (nome='LARA HOTEL - SOCIEDADE TURÍSTICA DO MINHO LDA' AND codigo_cidade='CID-048'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='LARA HOTEL - SOCIEDADE TURÍSTICA DO MINHO LDA' AND codigo_cidade='CID-048'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='LARA HOTEL - SOCIEDADE TURÍSTICA DO MINHO LDA' AND codigo_cidade='CID-048'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1221','HOTEL VALENÇA DO MINHO','CID-048',36,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1221' OR (nome='HOTEL VALENÇA DO MINHO' AND codigo_cidade='CID-048'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL VALENÇA DO MINHO' AND codigo_cidade='CID-048'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL VALENÇA DO MINHO' AND codigo_cidade='CID-048'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1222','HOTEL MABI','CID-048',11,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1222' OR (nome='HOTEL MABI' AND codigo_cidade='CID-048'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL MABI' AND codigo_cidade='CID-048'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL MABI' AND codigo_cidade='CID-048'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1223','STONE HOUSE ROOMS','CID-049',2,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1223' OR (nome='STONE HOUSE ROOMS' AND codigo_cidade='CID-049'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='STONE HOUSE ROOMS' AND codigo_cidade='CID-049'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='STONE HOUSE ROOMS' AND codigo_cidade='CID-049'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1224','CANDO','CID-049',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1224' OR (nome='CANDO' AND codigo_cidade='CID-049'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='CANDO' AND codigo_cidade='CID-049'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='CANDO' AND codigo_cidade='CID-049'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1225','PARQUE','CID-049',47,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1225' OR (nome='PARQUE' AND codigo_cidade='CID-049'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='PARQUE' AND codigo_cidade='CID-049'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='PARQUE' AND codigo_cidade='CID-049'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1226','MARACAIBO','CID-049',16,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1226' OR (nome='MARACAIBO' AND codigo_cidade='CID-049'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='MARACAIBO' AND codigo_cidade='CID-049'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='MARACAIBO' AND codigo_cidade='CID-049'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1227','AZUL','CID-049',16,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1227' OR (nome='AZUL' AND codigo_cidade='CID-049'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='AZUL' AND codigo_cidade='CID-049'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='AZUL' AND codigo_cidade='CID-049'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1228','MALLADOURA PASSIVE HOUSE','CID-049',6,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1228' OR (nome='MALLADOURA PASSIVE HOUSE' AND codigo_cidade='CID-049'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='MALLADOURA PASSIVE HOUSE' AND codigo_cidade='CID-049'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='MALLADOURA PASSIVE HOUSE' AND codigo_cidade='CID-049'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1229','INTERNACIONAL','CID-049',50,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1229' OR (nome='INTERNACIONAL' AND codigo_cidade='CID-049'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='INTERNACIONAL' AND codigo_cidade='CID-049'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='INTERNACIONAL' AND codigo_cidade='CID-049'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1230','NOVALAR','CID-049',2,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1230' OR (nome='NOVALAR' AND codigo_cidade='CID-049'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='NOVALAR' AND codigo_cidade='CID-049'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='NOVALAR' AND codigo_cidade='CID-049'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1231','A BOA ESTRELA','CID-050',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1231' OR (nome='A BOA ESTRELA' AND codigo_cidade='CID-050'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='A BOA ESTRELA' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='A BOA ESTRELA' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='A BOA ESTRELA' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1232','PENSION RUA DO MEDIO','CID-050',10,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1232' OR (nome='PENSION RUA DO MEDIO' AND codigo_cidade='CID-050'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION RUA DO MEDIO' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION RUA DO MEDIO' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION RUA DO MEDIO' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1233','PENSION D´CANTEIRA','CID-050',2,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1233' OR (nome='PENSION D´CANTEIRA' AND codigo_cidade='CID-050'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION D´CANTEIRA' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION D´CANTEIRA' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION D´CANTEIRA' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1234','BAHÍA DE SAN SIMÓN','CID-050',8,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1234' OR (nome='BAHÍA DE SAN SIMÓN' AND codigo_cidade='CID-050'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='BAHÍA DE SAN SIMÓN' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='BAHÍA DE SAN SIMÓN' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='BAHÍA DE SAN SIMÓN' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1235','A MARISMA','CID-050',23,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1235' OR (nome='A MARISMA' AND codigo_cidade='CID-050'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='A MARISMA' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='A MARISMA' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='A MARISMA' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1236','TORRES DE AGRELO','CID-050',10,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1236' OR (nome='TORRES DE AGRELO' AND codigo_cidade='CID-050'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='TORRES DE AGRELO' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='TORRES DE AGRELO' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='TORRES DE AGRELO' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1237','BRASIL-2','CID-050',13,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1237' OR (nome='BRASIL-2' AND codigo_cidade='CID-050'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='BRASIL-2' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='BRASIL-2' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='BRASIL-2' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1238','ANTOLÍN','CID-050',17,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1238' OR (nome='ANTOLÍN' AND codigo_cidade='CID-050'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='ANTOLÍN' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='ANTOLÍN' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='ANTOLÍN' AND codigo_cidade='CID-050'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1239','A XANELA','CID-051',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1239' OR (nome='A XANELA' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='A XANELA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='A XANELA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='A XANELA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1240','RÚAS','CID-051',16,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1240' OR (nome='RÚAS' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='RÚAS' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='RÚAS' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='RÚAS' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1241','BOA VILA','CID-051',10,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1241' OR (nome='BOA VILA' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='BOA VILA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='BOA VILA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='BOA VILA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1242','LA FONDA','CID-051',3,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1242' OR (nome='LA FONDA' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='LA FONDA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='LA FONDA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='LA FONDA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1243','PARADORES DE TURISMO DE ESPAÑA -PARADOR DE PONTEVEDRA','CID-051',47,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1243' OR (nome='PARADORES DE TURISMO DE ESPAÑA -PARADOR DE PONTEVEDRA' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='PARADORES DE TURISMO DE ESPAÑA -PARADOR DE PONTEVEDRA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='PARADORES DE TURISMO DE ESPAÑA -PARADOR DE PONTEVEDRA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='PARADORES DE TURISMO DE ESPAÑA -PARADOR DE PONTEVEDRA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1244','CASA MARUXA','CID-051',7,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1244' OR (nome='CASA MARUXA' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='CASA MARUXA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='CASA MARUXA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='CASA MARUXA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1245','ALICIA','CID-051',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1245' OR (nome='ALICIA' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='ALICIA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='ALICIA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='ALICIA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1246','RÍAS BAJAS','CID-051',99,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1246' OR (nome='RÍAS BAJAS' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='RÍAS BAJAS' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='RÍAS BAJAS' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='RÍAS BAJAS' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1247','FLORIDA','CID-051',9,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1247' OR (nome='FLORIDA' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='FLORIDA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='FLORIDA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='FLORIDA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1248','SANTA CLARA','CID-051',19,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1248' OR (nome='SANTA CLARA' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='SANTA CLARA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='SANTA CLARA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='SANTA CLARA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1249','HOSTAL ACOLÁ ROOMS','CID-051',8,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1249' OR (nome='HOSTAL ACOLÁ ROOMS' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='HOSTAL ACOLÁ ROOMS' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='HOSTAL ACOLÁ ROOMS' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='HOSTAL ACOLÁ ROOMS' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1250','HOTEL ALDA CENTRO PONTEVEDRA','CID-051',26,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1250' OR (nome='HOTEL ALDA CENTRO PONTEVEDRA' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL ALDA CENTRO PONTEVEDRA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL ALDA CENTRO PONTEVEDRA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL ALDA CENTRO PONTEVEDRA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1251','MADRID','CID-051',28,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1251' OR (nome='MADRID' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='MADRID' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='MADRID' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='MADRID' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1252','DABARCA','CID-051',21,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1252' OR (nome='DABARCA' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='DABARCA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='DABARCA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='DABARCA' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1253','ATLÁNTICO','CID-051',10,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1253' OR (nome='ATLÁNTICO' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='ATLÁNTICO' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='ATLÁNTICO' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='ATLÁNTICO' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1254','VIRGEN DEL CAMINO','CID-051',52,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1254' OR (nome='VIRGEN DEL CAMINO' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='VIRGEN DEL CAMINO' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='VIRGEN DEL CAMINO' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='VIRGEN DEL CAMINO' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1255','GALICIA PALACE','CID-051',85,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1255' OR (nome='GALICIA PALACE' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='GALICIA PALACE' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='GALICIA PALACE' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='GALICIA PALACE' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1256','PENSION TABLADA 10','CID-051',2,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1256' OR (nome='PENSION TABLADA 10' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION TABLADA 10' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION TABLADA 10' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION TABLADA 10' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1257','PLAZA DE LA TORRE','CID-051',2,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1257' OR (nome='PLAZA DE LA TORRE' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='PLAZA DE LA TORRE' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='PLAZA DE LA TORRE' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='PLAZA DE LA TORRE' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1258','ROOM','CID-051',34,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1258' OR (nome='ROOM' AND codigo_cidade='CID-051'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='ROOM' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='ROOM' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='ROOM' AND codigo_cidade='CID-051'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1259','CASA BREY','CID-052',2,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1259' OR (nome='CASA BREY' AND codigo_cidade='CID-052'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='CASA BREY' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='CASA BREY' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='CASA BREY' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1260','BALNEARIO DAVILA','CID-052',27,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1260' OR (nome='BALNEARIO DAVILA' AND codigo_cidade='CID-052'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='BALNEARIO DAVILA' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='BALNEARIO DAVILA' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='BALNEARIO DAVILA' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1261','VILLA MAYER','CID-052',3,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1261' OR (nome='VILLA MAYER' AND codigo_cidade='CID-052'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='VILLA MAYER' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='VILLA MAYER' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='VILLA MAYER' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1262','ALOJAMIENTOS CALDAS DE REIS II','CID-052',2,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1262' OR (nome='ALOJAMIENTOS CALDAS DE REIS II' AND codigo_cidade='CID-052'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='ALOJAMIENTOS CALDAS DE REIS II' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='ALOJAMIENTOS CALDAS DE REIS II' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='ALOJAMIENTOS CALDAS DE REIS II' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1263','A CASA DO LATONEIRO','CID-052',3,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1263' OR (nome='A CASA DO LATONEIRO' AND codigo_cidade='CID-052'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='A CASA DO LATONEIRO' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='A CASA DO LATONEIRO' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='A CASA DO LATONEIRO' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1264','PENSION AUGAS QUENTES','CID-052',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1264' OR (nome='PENSION AUGAS QUENTES' AND codigo_cidade='CID-052'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION AUGAS QUENTES' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION AUGAS QUENTES' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION AUGAS QUENTES' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1265','LA MODERNA','CID-052',10,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1265' OR (nome='LA MODERNA' AND codigo_cidade='CID-052'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='LA MODERNA' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='LA MODERNA' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='LA MODERNA' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1266','PENSIÓN RÍO UMIA','CID-052',3,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1266' OR (nome='PENSIÓN RÍO UMIA' AND codigo_cidade='CID-052'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN RÍO UMIA' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN RÍO UMIA' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN RÍO UMIA' AND codigo_cidade='CID-052'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1267','CASA CUCO','CID-053',11,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1267' OR (nome='CASA CUCO' AND codigo_cidade='CID-053'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='CASA CUCO' AND codigo_cidade='CID-053'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='CASA CUCO' AND codigo_cidade='CID-053'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1268','PENSIÓN DOÑA ELENA','CID-053',2,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1268' OR (nome='PENSIÓN DOÑA ELENA' AND codigo_cidade='CID-053'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN DOÑA ELENA' AND codigo_cidade='CID-053'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN DOÑA ELENA' AND codigo_cidade='CID-053'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1269','TERRA DE PADRÓN','CID-053',14,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1269' OR (nome='TERRA DE PADRÓN' AND codigo_cidade='CID-053'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='TERRA DE PADRÓN' AND codigo_cidade='CID-053'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='TERRA DE PADRÓN' AND codigo_cidade='CID-053'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1270','RIVERA','CID-053',17,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1270' OR (nome='RIVERA' AND codigo_cidade='CID-053'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='RIVERA' AND codigo_cidade='CID-053'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='RIVERA' AND codigo_cidade='CID-053'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1271','JARDÍN','CID-053',10,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1271' OR (nome='JARDÍN' AND codigo_cidade='CID-053'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='JARDÍN' AND codigo_cidade='CID-053'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='JARDÍN' AND codigo_cidade='CID-053'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1272','PENSIÓN D´CAMIÑO','CID-053',1,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1272' OR (nome='PENSIÓN D´CAMIÑO' AND codigo_cidade='CID-053'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN D´CAMIÑO' AND codigo_cidade='CID-053'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN D´CAMIÑO' AND codigo_cidade='CID-053'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1273','ECOROOMS BED & BREAKFAST','CID-053',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1273' OR (nome='ECOROOMS BED & BREAKFAST' AND codigo_cidade='CID-053'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='ECOROOMS BED & BREAKFAST' AND codigo_cidade='CID-053'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='ECOROOMS BED & BREAKFAST' AND codigo_cidade='CID-053'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1274','FLAVIA','CID-053',7,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1274' OR (nome='FLAVIA' AND codigo_cidade='CID-053'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-005',p.codigo_parceiro FROM parceiro p WHERE nome='FLAVIA' AND codigo_cidade='CID-053'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-005' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='FLAVIA' AND codigo_cidade='CID-053'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1275','B&B HOTEL VILA DO CONDE','CID-054',99,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1275' OR (nome='B&B HOTEL VILA DO CONDE' AND codigo_cidade='CID-054'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='B&B HOTEL VILA DO CONDE' AND codigo_cidade='CID-054'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1276','THE LINCE SANTA CLARA HISTORIC HOTEL','CID-054',87,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1276' OR (nome='THE LINCE SANTA CLARA HISTORIC HOTEL' AND codigo_cidade='CID-054'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='THE LINCE SANTA CLARA HISTORIC HOTEL' AND codigo_cidade='CID-054'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1277','HOTEL BRAZÃO','CID-054',30,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1277' OR (nome='HOTEL BRAZÃO' AND codigo_cidade='CID-054'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL BRAZÃO' AND codigo_cidade='CID-054'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1278','HOTEL SLOW STAY | ESPOSENDE','CID-055',13,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1278' OR (nome='HOTEL SLOW STAY | ESPOSENDE' AND codigo_cidade='CID-055'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL SLOW STAY | ESPOSENDE' AND codigo_cidade='CID-055'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1279','HOTEL SUAVE MAR','CID-055',81,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1279' OR (nome='HOTEL SUAVE MAR' AND codigo_cidade='CID-055'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL SUAVE MAR' AND codigo_cidade='CID-055'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1280','B&B HOTEL VIANA DO CASTELO','CID-056',116,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1280' OR (nome='B&B HOTEL VIANA DO CASTELO' AND codigo_cidade='CID-056'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='B&B HOTEL VIANA DO CASTELO' AND codigo_cidade='CID-056'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1281','CAVIBE, LDA','CID-056',8,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1281' OR (nome='CAVIBE, LDA' AND codigo_cidade='CID-056'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='CAVIBE, LDA' AND codigo_cidade='CID-056'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1282','ELIMAR','CID-058',18,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1282' OR (nome='ELIMAR' AND codigo_cidade='CID-058'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='ELIMAR' AND codigo_cidade='CID-058'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1283','CONVENTO DE SAN BENITO','CID-058',24,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1283' OR (nome='CONVENTO DE SAN BENITO' AND codigo_cidade='CID-058'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='CONVENTO DE SAN BENITO' AND codigo_cidade='CID-058'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1284','HOTEL BRUSELAS','CID-058',15,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1284' OR (nome='HOTEL BRUSELAS' AND codigo_cidade='CID-058'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL BRUSELAS' AND codigo_cidade='CID-058'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1285','HOTEL VILA DA GUARDA','CID-058',25,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1285' OR (nome='HOTEL VILA DA GUARDA' AND codigo_cidade='CID-058'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL VILA DA GUARDA' AND codigo_cidade='CID-058'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1286','HOTEL GBC CELTA','CID-058',20,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1286' OR (nome='HOTEL GBC CELTA' AND codigo_cidade='CID-058'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL GBC CELTA' AND codigo_cidade='CID-058'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1287','MAR','CID-058',10,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1287' OR (nome='MAR' AND codigo_cidade='CID-058'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='MAR' AND codigo_cidade='CID-058'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1288','BRISAMAR, S.L.','CID-058',30,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1288' OR (nome='BRISAMAR, S.L.' AND codigo_cidade='CID-058'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='BRISAMAR, S.L.' AND codigo_cidade='CID-058'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1289','MAROUCO','CID-058',16,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1289' OR (nome='MAROUCO' AND codigo_cidade='CID-058'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='MAROUCO' AND codigo_cidade='CID-058'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1290','CASA PUERTAS','CID-059',8,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1290' OR (nome='CASA PUERTAS' AND codigo_cidade='CID-059'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='CASA PUERTAS' AND codigo_cidade='CID-059'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1291','CASA A PICOTA','CID-059',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1291' OR (nome='CASA A PICOTA' AND codigo_cidade='CID-059'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='CASA A PICOTA' AND codigo_cidade='CID-059'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1292','HOTEL A RAIÑA','CID-059',12,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1292' OR (nome='HOTEL A RAIÑA' AND codigo_cidade='CID-059'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL A RAIÑA' AND codigo_cidade='CID-059'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1293','GLASGOW','CID-059',64,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1293' OR (nome='GLASGOW' AND codigo_cidade='CID-059'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='GLASGOW' AND codigo_cidade='CID-059'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1294','HOTEL COSTA VERDE','CID-059',25,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1294' OR (nome='HOTEL COSTA VERDE' AND codigo_cidade='CID-059'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL COSTA VERDE' AND codigo_cidade='CID-059'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1295','BUDIÑO DE SERRASECA','CID-059',5,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1295' OR (nome='BUDIÑO DE SERRASECA' AND codigo_cidade='CID-059'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='BUDIÑO DE SERRASECA' AND codigo_cidade='CID-059'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1296','AGUNCHEIRO','CID-059',6,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1296' OR (nome='AGUNCHEIRO' AND codigo_cidade='CID-059'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='AGUNCHEIRO' AND codigo_cidade='CID-059'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1297','TRES CARABELAS','CID-060',10,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1297' OR (nome='TRES CARABELAS' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='TRES CARABELAS' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1298','PINZÓN','CID-060',25,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1298' OR (nome='PINZÓN' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='PINZÓN' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1299','LA ANUNCIADA','CID-060',31,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1299' OR (nome='LA ANUNCIADA' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='LA ANUNCIADA' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1300','CARABELA LA PINTA','CID-060',14,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1300' OR (nome='CARABELA LA PINTA' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='CARABELA LA PINTA' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1301','BAYONA','CID-060',33,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1301' OR (nome='BAYONA' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='BAYONA' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1302','EL MOSQUITO','CID-060',12,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1302' OR (nome='EL MOSQUITO' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='EL MOSQUITO' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1303','QUIN','CID-060',5,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1303' OR (nome='QUIN' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='QUIN' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1304','PAZO DE MENDOZA','CID-060',11,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1304' OR (nome='PAZO DE MENDOZA' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='PAZO DE MENDOZA' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1305','CAIS','CID-060',12,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1305' OR (nome='CAIS' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='CAIS' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1306','PENSION ESCONDIDIÑO','CID-060',10,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1306' OR (nome='PENSION ESCONDIDIÑO' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION ESCONDIDIÑO' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1307','PARADOR DE BAIONA','CID-060',122,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1307' OR (nome='PARADOR DE BAIONA' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='PARADOR DE BAIONA' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1308','ROMPEOLAS','CID-060',34,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1308' OR (nome='ROMPEOLAS' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='ROMPEOLAS' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1309','SANTA MARTA PLAYA','CID-060',8,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1309' OR (nome='SANTA MARTA PLAYA' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='SANTA MARTA PLAYA' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1310','BAHÍA BAYONA','CID-060',89,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1310' OR (nome='BAHÍA BAYONA' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='BAHÍA BAYONA' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1311','SAN ANTÓN','CID-060',5,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1311' OR (nome='SAN ANTÓN' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='SAN ANTÓN' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1312','CASA DO MARQUES','CID-060',14,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1312' OR (nome='CASA DO MARQUES' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='CASA DO MARQUES' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1313','EL VIEJO GALEÓN','CID-060',17,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1313' OR (nome='EL VIEJO GALEÓN' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='EL VIEJO GALEÓN' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1314','HOTEL VASCO DA GAMA','CID-060',10,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1314' OR (nome='HOTEL VASCO DA GAMA' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL VASCO DA GAMA' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1315','MIRAMAR','CID-060',49,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1315' OR (nome='MIRAMAR' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='MIRAMAR' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1316','AVENIDA','CID-060',13,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1316' OR (nome='AVENIDA' AND codigo_cidade='CID-060'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='AVENIDA' AND codigo_cidade='CID-060'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1317','CIUDAD DE VIGO','CID-061',101,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1317' OR (nome='CIUDAD DE VIGO' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='CIUDAD DE VIGO' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1318','HOTEL DEL MAR','CID-061',27,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1318' OR (nome='HOTEL DEL MAR' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL DEL MAR' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1319','NÁUTICO','CID-061',18,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1319' OR (nome='NÁUTICO' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='NÁUTICO' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1320','GRAN HOTEL NAGARI BOUTIQUE & SPA','CID-061',72,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1320' OR (nome='GRAN HOTEL NAGARI BOUTIQUE & SPA' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='GRAN HOTEL NAGARI BOUTIQUE & SPA' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1321','HOTEL MAROA','CID-061',52,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1321' OR (nome='HOTEL MAROA' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL MAROA' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1322','PUERTO','CID-061',3,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1322' OR (nome='PUERTO' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='PUERTO' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1323','BUENOS AIRES','CID-061',18,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1323' OR (nome='BUENOS AIRES' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='BUENOS AIRES' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1324','NH COLLECTION VIGO','CID-061',108,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1324' OR (nome='NH COLLECTION VIGO' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='NH COLLECTION VIGO' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1325','ATLÁNTICO','CID-061',58,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1325' OR (nome='ATLÁNTICO' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='ATLÁNTICO' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1326','COMPOSTELA','CID-061',30,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1326' OR (nome='COMPOSTELA' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='COMPOSTELA' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1327','HOTEL INFFINIT VIGO','CID-061',34,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1327' OR (nome='HOTEL INFFINIT VIGO' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL INFFINIT VIGO' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1328','EL ÁGUILA','CID-061',16,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1328' OR (nome='EL ÁGUILA' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='EL ÁGUILA' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1329','AC HOTEL PALACIO UNIVERSAL','CID-061',69,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1329' OR (nome='AC HOTEL PALACIO UNIVERSAL' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='AC HOTEL PALACIO UNIVERSAL' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1330','QUIJOTE, EL','CID-061',11,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1330' OR (nome='QUIJOTE, EL' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='QUIJOTE, EL' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1331','PUERTA DE GAMBOA','CID-061',11,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1331' OR (nome='PUERTA DE GAMBOA' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='PUERTA DE GAMBOA' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1332','PENSION PRINCIPE SOL','CID-061',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1332' OR (nome='PENSION PRINCIPE SOL' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='PENSION PRINCIPE SOL' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1333','HOTEL PRINCESA','CID-061',16,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1333' OR (nome='HOTEL PRINCESA' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL PRINCESA' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1334','CONTINENTAL','CID-061',13,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1334' OR (nome='CONTINENTAL' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='CONTINENTAL' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1335','JUNQUERA','CID-061',55,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1335' OR (nome='JUNQUERA' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='JUNQUERA' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1336','BAHIA DE VIGO SA','CID-061',91,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1336' OR (nome='BAHIA DE VIGO SA' AND codigo_cidade='CID-061'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-006',p.codigo_parceiro FROM parceiro p WHERE nome='BAHIA DE VIGO SA' AND codigo_cidade='CID-061'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-006' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1337','O NOVO CABALO FURADO','CID-062',7,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1337' OR (nome='O NOVO CABALO FURADO' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='O NOVO CABALO FURADO' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1338','HOTEL A TORRE DO XUDEU','CID-062',8,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1338' OR (nome='HOTEL A TORRE DO XUDEU' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL A TORRE DO XUDEU' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1339','LA SIGRINA','CID-062',7,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1339' OR (nome='LA SIGRINA' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='LA SIGRINA' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1340','HOTEL VILLABLANCA','CID-062',11,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1340' OR (nome='HOTEL VILLABLANCA' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL VILLABLANCA' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1341','PENSIÓN LA CORREDERA','CID-062',24,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1341' OR (nome='PENSIÓN LA CORREDERA' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN LA CORREDERA' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1342','COLÓN TUI','CID-062',45,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1342' OR (nome='COLÓN TUI' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='COLÓN TUI' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1343','APARTHOTEL COLÓN TUY','CID-062',9,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1343' OR (nome='APARTHOTEL COLÓN TUY' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='APARTHOTEL COLÓN TUY' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1344','RAIANOS ALASEN','CID-062',7,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1344' OR (nome='RAIANOS ALASEN' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='RAIANOS ALASEN' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1345','PARADOR DE TUI','CID-062',32,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1345' OR (nome='PARADOR DE TUI' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='PARADOR DE TUI' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1346','SAN TELMO 91','CID-062',14,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1346' OR (nome='SAN TELMO 91' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='SAN TELMO 91' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1347','HOTEL AMORIÑO','CID-062',5,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1347' OR (nome='HOTEL AMORIÑO' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='HOTEL AMORIÑO' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1348','CRUCEIRO DO MONTE','CID-062',53,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1348' OR (nome='CRUCEIRO DO MONTE' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='CRUCEIRO DO MONTE' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1349','RECTORAL DE AREAS','CID-062',7,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1349' OR (nome='RECTORAL DE AREAS' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='RECTORAL DE AREAS' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1350','O  ROZO','CID-062',2,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1350' OR (nome='O  ROZO' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='O  ROZO' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1351','ALFONSO I','CID-062',64,'Premium'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1351' OR (nome='ALFONSO I' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='ALFONSO I' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1352','EL TRÉBOL','CID-062',30,'Conforto'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1352' OR (nome='EL TRÉBOL' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='EL TRÉBOL' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1353','GUEST HOUSE ''CLAREVAR''','CID-062',3,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1353' OR (nome='GUEST HOUSE ''CLAREVAR''' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='GUEST HOUSE ''CLAREVAR''' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1354','PENSIÓN PONTE DAS FEBRES','CID-062',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1354' OR (nome='PENSIÓN PONTE DAS FEBRES' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='PENSIÓN PONTE DAS FEBRES' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1355','Ó CARON DAS TERMAS','CID-062',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1355' OR (nome='Ó CARON DAS TERMAS' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='Ó CARON DAS TERMAS' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
INSERT INTO parceiro (codigo_parceiro,nome,codigo_cidade,numero_quartos,codigo_categoria)
SELECT 'PAR-1356','LISBOA','CID-062',4,'Economica'
WHERE NOT EXISTS (SELECT 1 FROM parceiro WHERE codigo_parceiro='PAR-1356' OR (nome='LISBOA' AND codigo_cidade='CID-062'));
INSERT INTO roteiro_parceiro (codigo_roteiro,codigo_parceiro)
SELECT 'ROT-007',p.codigo_parceiro FROM parceiro p WHERE nome='LISBOA' AND codigo_cidade='CID-062'
AND NOT EXISTS (SELECT 1 FROM roteiro_parceiro rp WHERE rp.codigo_roteiro='ROT-007' AND rp.codigo_parceiro=p.codigo_parceiro);
COMMIT;
