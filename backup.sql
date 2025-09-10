PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "active_storage_blobs" ("id" integer PRIMARY KEY AUTOINCREMENT NOT NULL, "key" varchar NOT NULL, "filename" varchar NOT NULL, "content_type" varchar, "metadata" text, "service_name" varchar NOT NULL, "byte_size" bigint NOT NULL, "checksum" varchar, "created_at" datetime(6) NOT NULL);
INSERT INTO active_storage_blobs VALUES(1,'jybvvbttwznvuvvhg6q7x85zvflb','FB_IMG_1729722399906.jpg','image/jpeg','{"identified":true,"analyzed":true}','local',38208,'Wo2UXcAjHuRyrc5x2gnNaA==','2025-05-24 17:21:14.753181');
INSERT INTO active_storage_blobs VALUES(2,'r1e5h1ut0cdzdmwug0r0t5niiyeh','FB_IMG_1729722399906.jpg','image/jpeg','{"identified":true,"width":300,"height":300,"analyzed":true}','local',16764,'U+YXlm9/wsZDpoWNWPEXeA==','2025-05-24 23:23:43.847273');
CREATE TABLE IF NOT EXISTS "active_storage_attachments" ("id" integer PRIMARY KEY AUTOINCREMENT NOT NULL, "name" varchar NOT NULL, "record_type" varchar NOT NULL, "record_id" bigint NOT NULL, "blob_id" bigint NOT NULL, "created_at" datetime(6) NOT NULL, CONSTRAINT "fk_rails_c3b3935057"
FOREIGN KEY ("blob_id")
  REFERENCES "active_storage_blobs" ("id")
);
INSERT INTO active_storage_attachments VALUES(1,'images','Article',12,1,'2025-05-24 17:21:14.755130');
INSERT INTO active_storage_attachments VALUES(2,'image','ActiveStorage::VariantRecord',1,2,'2025-05-24 23:23:43.850030');
CREATE TABLE IF NOT EXISTS "active_storage_variant_records" ("id" integer PRIMARY KEY AUTOINCREMENT NOT NULL, "blob_id" bigint NOT NULL, "variation_digest" varchar NOT NULL, CONSTRAINT "fk_rails_993965df05"
FOREIGN KEY ("blob_id")
  REFERENCES "active_storage_blobs" ("id")
);
INSERT INTO active_storage_variant_records VALUES(1,1,'wzYI6hb+UmWxzcS2LUnbMX+zIK8=');
CREATE TABLE IF NOT EXISTS "schema_migrations" ("version" varchar NOT NULL PRIMARY KEY);
INSERT INTO schema_migrations VALUES('20250514094103');
INSERT INTO schema_migrations VALUES('20250512180257');
INSERT INTO schema_migrations VALUES('20250512175339');
INSERT INTO schema_migrations VALUES('20250508095346');
INSERT INTO schema_migrations VALUES('20250507110135');
INSERT INTO schema_migrations VALUES('20250505011248');
INSERT INTO schema_migrations VALUES('20250423160010');
INSERT INTO schema_migrations VALUES('20250423141338');
INSERT INTO schema_migrations VALUES('20250423114017');
INSERT INTO schema_migrations VALUES('20250423110119');
INSERT INTO schema_migrations VALUES('20250423081508');
INSERT INTO schema_migrations VALUES('20250520000631');
INSERT INTO schema_migrations VALUES('20250520021820');
INSERT INTO schema_migrations VALUES('20250520063607');
INSERT INTO schema_migrations VALUES('20250522202742');
INSERT INTO schema_migrations VALUES('20250522203319');
INSERT INTO schema_migrations VALUES('20250522203333');
INSERT INTO schema_migrations VALUES('20250522203354');
INSERT INTO schema_migrations VALUES('20250522204611');
INSERT INTO schema_migrations VALUES('20250522204641');
INSERT INTO schema_migrations VALUES('20250522224521');
INSERT INTO schema_migrations VALUES('20250524161307');
CREATE TABLE IF NOT EXISTS "ar_internal_metadata" ("key" varchar NOT NULL PRIMARY KEY, "value" varchar, "created_at" datetime(6) NOT NULL, "updated_at" datetime(6) NOT NULL);
INSERT INTO ar_internal_metadata VALUES('environment','development','2025-05-19 23:46:58.255268','2025-05-19 23:46:58.255273');
INSERT INTO ar_internal_metadata VALUES('schema_sha1','097724aad8c9ce2a60040ea9d219114e3b99d47c','2025-05-19 23:46:58.259285','2025-05-19 23:46:58.259288');
CREATE TABLE IF NOT EXISTS "accounts" ("id" integer PRIMARY KEY AUTOINCREMENT NOT NULL, "name" varchar, "subdomain" varchar, "settings" text, "created_at" datetime(6) NOT NULL, "updated_at" datetime(6) NOT NULL);
INSERT INTO accounts VALUES(1,'Compte de Ramatou',NULL,NULL,'2025-05-24 16:17:58.364764','2025-05-24 16:17:58.364764');
INSERT INTO accounts VALUES(2,'Compte de Fatouma',NULL,NULL,'2025-05-24 16:19:21.036327','2025-05-24 16:19:21.036327');
INSERT INTO accounts VALUES(3,'Compte d''Ibrahim',NULL,NULL,'2025-05-24 16:19:41.095048','2025-05-24 16:19:41.095048');
CREATE TABLE IF NOT EXISTS "comments" ("id" integer PRIMARY KEY AUTOINCREMENT NOT NULL, "author" varchar DEFAULT NULL, "content" text DEFAULT NULL, "status" integer DEFAULT 0 NOT NULL, "article_id" integer NOT NULL, "created_at" datetime(6) NOT NULL, "updated_at" datetime(6) NOT NULL, "user_id" integer NOT NULL, "account_id" integer DEFAULT NULL, CONSTRAINT "fk_rails_03de2dc08c"
FOREIGN KEY ("user_id")
  REFERENCES "users" ("id")
, CONSTRAINT "fk_rails_3bf61a60d3"
FOREIGN KEY ("article_id")
  REFERENCES "articles" ("id")
, CONSTRAINT "fk_rails_cf9764b6b1"
FOREIGN KEY ("account_id")
  REFERENCES "accounts" ("id")
);
INSERT INTO comments VALUES(3,'Louise','React 18 apporte une vraie révolution dans la façon de gérer le rendu côté client et serveur. J’ai hâte de tester le mode concurrent sur mes projets pour améliorer la réactivité de mes applications.',0,2,'2025-05-21 02:11:27.510785','2025-05-22 00:06:06.694235',2,NULL);
INSERT INTO comments VALUES(4,'Phelixe','Je suis passé à TypeScript récemment et la différence est notable, surtout dans les projets complexes où les erreurs de typage deviennent vite difficiles à traquer. C’est clairement l’avenir du développement front-end.',0,3,'2025-05-21 02:15:07.792428','2025-05-21 02:15:07.792428',2,NULL);
INSERT INTO comments VALUES(5,'Pascal','Je suis fan de Tailwind CSS, il a complètement changé ma façon de construire des interfaces. Plus besoin de feuille de style massive, tout est directement dans le HTML.',2,4,'2025-05-21 02:18:07.240928','2025-05-22 00:05:23.662266',2,NULL);
INSERT INTO comments VALUES(6,'Mariam','C’est vraiment inspirant de voir ces initiatives et ces femmes talentueuses qui ouvrent la voie. La diversité est une richesse pour la tech !',2,5,'2025-05-21 02:26:01.998384','2025-05-22 00:04:55.337884',2,NULL);
INSERT INTO comments VALUES(7,'Ali','Le full-stack offre une liberté incroyable et c’est inspirant de voir des femmes y exceller et montrer l’exemple.',1,6,'2025-05-21 02:29:28.959013','2025-05-21 02:29:28.959013',2,NULL);
INSERT INTO comments VALUES(8,'Alexandre ','Ces témoignages montrent que peu importe la spécialité, la passion et la motivation ouvrent toutes les portes.',0,7,'2025-05-21 02:31:23.219568','2025-05-21 02:31:23.219568',2,NULL);
INSERT INTO comments VALUES(9,'Bibata',replace('Le front-end et le back-end sont deux facettes essentielles du développement web, chacune avec ses défis et ses compétences spécifiques. Que vous soyez attiré par la créativité et l’interaction (front-end), ou par la logique et la gestion des données (back-end), il y a une place pour vous dans le monde du développement web.\nLe plus important est de comprendre ces deux mondes pour mieux collaborer et construire des applications web solides, performantes et user-friendly.\n\n','\n',char(10)),2,8,'2025-05-21 02:38:41.367449','2025-05-22 00:04:18.096290',2,NULL);
INSERT INTO comments VALUES(10,'Toto','L’IA améliore vraiment la qualité des soins, mais il faut rester vigilant sur la protection des données.',0,9,'2025-05-21 02:41:44.635168','2025-05-22 00:03:56.930546',2,NULL);
INSERT INTO comments VALUES(11,'Claire ','Rails est peut-être moins "tendance", mais sa stabilité et sa productivité restent impressionnantes pour des projets sérieux.',1,10,'2025-05-21 02:48:05.863525','2025-05-21 20:06:11.655991',2,NULL);
INSERT INTO comments VALUES(12,'Assia',replace('Le back-end a parfois une image un peu “technique”, mais c’est un domaine où les femmes excellent et qui mérite plus de visibilité. Leur travail est fondamental !\n\n','\n',char(10)),0,11,'2025-05-21 02:50:49.612439','2025-05-21 02:50:49.612439',2,NULL);
INSERT INTO comments VALUES(13,'Fatouma',replace('Pour garder une base propre, il faut sortir du modèle MVC strict et organiser son code intelligemment dès le départ......\n\n','\n',char(10)),1,10,'2025-05-21 04:07:54.501127','2025-05-21 22:04:26.935817',1,NULL);
INSERT INTO comments VALUES(14,'Fatouma','Le développeur front-end crée des interfaces intuitives, accessibles et compatibles avec différents navigateurs et appareils. Il travaille souvent en collaboration avec des designers UI/UX pour donner vie aux maquettes graphiques..',2,8,'2025-05-21 04:12:11.324826','2025-05-22 00:20:25.168568',1,NULL);
INSERT INTO comments VALUES(15,'Alexandre ','hrzjskfr',0,12,'2025-05-24 17:22:46.891086','2025-05-24 17:22:46.891086',2,NULL);
CREATE TABLE IF NOT EXISTS "likes" ("id" integer PRIMARY KEY AUTOINCREMENT NOT NULL, "user_id" integer NOT NULL, "post_id" integer NOT NULL, "account_id" integer NOT NULL, "created_at" datetime(6) NOT NULL, "updated_at" datetime(6) NOT NULL, CONSTRAINT "fk_rails_1e09b5dabf"
FOREIGN KEY ("user_id")
  REFERENCES "users" ("id")
, CONSTRAINT "fk_rails_87a8aac469"
FOREIGN KEY ("post_id")
  REFERENCES "posts" ("id")
, CONSTRAINT "fk_rails_2af2d0f74f"
FOREIGN KEY ("account_id")
  REFERENCES "accounts" ("id")
);
CREATE TABLE IF NOT EXISTS "categories" ("id" integer PRIMARY KEY AUTOINCREMENT NOT NULL, "name" varchar, "description" text, "account_id" integer NOT NULL, "created_at" datetime(6) NOT NULL, "updated_at" datetime(6) NOT NULL, CONSTRAINT "fk_rails_4fd3bba7e8"
FOREIGN KEY ("account_id")
  REFERENCES "accounts" ("id")
);
CREATE TABLE IF NOT EXISTS "articles" ("id" integer PRIMARY KEY AUTOINCREMENT NOT NULL, "title" varchar DEFAULT NULL, "content" text DEFAULT NULL, "created_at" datetime(6) NOT NULL, "updated_at" datetime(6) NOT NULL, "secure_id" varchar DEFAULT NULL, "status" integer DEFAULT 0 NOT NULL, "published_at" datetime DEFAULT NULL, "image" varchar DEFAULT NULL, "account_id" integer DEFAULT NULL, "user_id" integer DEFAULT NULL, CONSTRAINT "fk_rails_9033ab037f"
FOREIGN KEY ("account_id")
  REFERENCES "accounts" ("id")
, CONSTRAINT "fk_rails_3d31dad1cc"
FOREIGN KEY ("user_id")
  REFERENCES "users" ("id")
);
INSERT INTO articles VALUES(2,'Les dernières nouveautés de React 18 et leur impact sur le développement','React 18 introduit des fonctionnalités majeures comme le mode concurrent, les transitions, et le streaming SSR (Server-Side Rendering). Ces nouveautés améliorent la performance, l’expérience utilisateur et facilitent la création d’interfaces réactives plus fluides. Les développeurs doivent toutefois se familiariser avec ces concepts pour bien tirer parti de ces outils.','2025-05-21 01:55:50.428239','2025-05-24 17:04:52.628188','1a3c29bab6325c59eaed',1,'2025-05-21 01:55:50.428189',NULL,2,1);
INSERT INTO articles VALUES(3,'Pourquoi TypeScript s’impose comme le standard dans le développement front-end','TypeScript gagne en popularité grâce à son typage statique qui réduit les bugs et améliore la maintenabilité du code. Il s’intègre parfaitement avec les frameworks modernes comme React, Vue et Angular, et bénéficie d’un écosystème riche. Son adoption devient un véritable atout pour les équipes cherchant à produire du code robuste.','2025-05-21 02:14:07.529248','2025-05-24 17:04:52.639387','a4ae7b5ca03030721d00',0,NULL,NULL,2,1);
INSERT INTO articles VALUES(4,' Les frameworks CSS modernes : Tailwind CSS et sa montée fulgurante','Tailwind CSS se distingue par son approche utilitaire-first, qui permet de créer rapidement des interfaces personnalisées sans écrire beaucoup de CSS. Son adoption rapide est motivée par sa flexibilité et sa facilité d’intégration avec les frameworks JS modernes.','2025-05-21 02:17:17.889153','2025-05-24 17:04:52.644716','92b5d420ccf776170b07',1,'2025-05-21 02:17:17.889086',NULL,2,1);
INSERT INTO articles VALUES(5,'Les femmes qui révolutionnent le développement web en 2025','De plus en plus de femmes prennent la tête de projets innovants dans le développement web, à la fois en tant que développeuses, cheffes de projet ou contributrices open source. Des communautés comme Girls can code WomenTechmakers. Code encouragent la diversité et l’inclusion dans la tech, aidant à casser les stéréotypes et à ouvrir des opportunités pour les femmes dans le secteur.','2025-05-21 02:25:28.778065','2025-05-24 17:04:52.650840','4b6f1d740a0448d98953',1,'2025-05-21 02:25:28.777997',NULL,2,1);
INSERT INTO articles VALUES(6,' Le pont entre front-end et back-end : femmes full-stack','De plus en plus de femmes se spécialisent en full-stack, maîtrisant à la fois les technologies front-end (HTML, CSS, JavaScript) et back-end (bases de données, APIs, serveurs). Cette polyvalence leur permet de gérer des projets web de A à Z, avec une vision globale et une grande autonomie. Elles sont devenues des figures clés dans les startups et les grandes entreprises tech.','2025-05-21 02:28:53.787405','2025-05-24 17:04:52.657413','84d4f8061ab66a54dbed',1,'2025-05-21 02:28:53.787318',NULL,2,1);
INSERT INTO articles VALUES(7,'Portraits de femmes front-end et back-end qui inspirent la communauté','Cet article présente des interviews de femmes expertes en front-end et back-end, qui racontent leurs parcours, les technologies qu’elles utilisent, et les conseils qu’elles donnent aux jeunes développeuses. Elles mettent en avant la passion, la persévérance et l’importance du réseau pour réussir dans ces domaines.','2025-05-21 02:30:53.308338','2025-05-24 17:04:52.662612','db2e6669edde99f0e467',2,NULL,NULL,2,1);
INSERT INTO articles VALUES(8,'Front-end et Back-end : les deux faces du développement web','Le développement web repose sur deux piliers complémentaires : le front-end et le back-end. Ces deux domaines travaillent ensemble pour créer des sites web et applications fonctionnels, performants et agréables à utiliser.','2025-05-21 02:35:21.638871','2025-05-24 17:04:52.670262','d839578db0d94dc2d327',1,'2025-05-21 02:36:12.596426',NULL,2,1);
INSERT INTO articles VALUES(9,'L’intelligence artificielle, nouvelle alliée de la médecine moderne','L’IA révolutionne la médecine en permettant des diagnostics plus rapides et précis grâce à l’analyse d’images médicales et de données massives. Elle ouvre la voie à une médecine personnalisée, adaptée à chaque patient.','2025-05-21 02:41:02.724819','2025-05-24 17:04:52.675370','61c762c3d2794865da48',1,'2025-05-21 02:41:02.724774',NULL,2,1);
INSERT INTO articles VALUES(10,'Ruby on Rails : toujours pertinent en 2025 ?','Malgré la montée en puissance de nouveaux frameworks, Ruby on Rails reste un choix solide pour le développement web rapide. Sa convention sur la configuration, son écosystème mature et sa communauté active en font un outil toujours très apprécié pour les applications MVP, les back-offices et les projets SaaS.','2025-05-21 02:47:22.314094','2025-05-24 17:04:52.680363','31d925af0ac5dc2056d3',1,'2025-05-21 02:47:22.314029',NULL,2,1);
INSERT INTO articles VALUES(11,' Femmes en back-end : les architectes invisibles du web moderne','Les femmes back-end jouent un rôle crucial dans la conception des architectures serveur, la gestion des bases de données, la sécurité et les APIs. Malgré un environnement souvent perçu comme technique et complexe, elles innovent et pilotent des projets d’envergure, utilisant des langages comme Ruby, Python, Java ou Node.js. Leur expertise garantit la robustesse et la scalabilité des applications.','2025-05-21 02:49:51.316363','2025-05-24 17:04:52.686822','d766492ceab572a83ab8',0,NULL,NULL,2,1);
INSERT INTO articles VALUES(12,'Evenementzzer','rgsddseqh','2025-05-24 17:21:14.746946','2025-05-24 23:38:03.565604','3b0e317f6b1d967e33ee',1,'2025-05-30 00:20:00',NULL,1,2);
CREATE TABLE IF NOT EXISTS "users" ("id" integer PRIMARY KEY AUTOINCREMENT NOT NULL, "email" varchar DEFAULT '' NOT NULL, "encrypted_password" varchar DEFAULT '' NOT NULL, "reset_password_token" varchar DEFAULT NULL, "reset_password_sent_at" datetime(6) DEFAULT NULL, "remember_created_at" datetime(6) DEFAULT NULL, "created_at" datetime(6) NOT NULL, "updated_at" datetime(6) NOT NULL, "role" integer DEFAULT 1 NOT NULL, "username" varchar DEFAULT NULL, "account_id" integer DEFAULT NULL, CONSTRAINT "fk_rails_61ac11da2b"
FOREIGN KEY ("account_id")
  REFERENCES "accounts" ("id")
);
INSERT INTO users VALUES(1,'atou@gmail.com','$2a$12$nt/zZKu7zwyX65gexddmfekPNqf9mgA3EZq5kd63SKDjOphCdgVse',NULL,NULL,NULL,'2025-05-19 23:54:36.749392','2025-05-24 16:19:21.038545',1,'Fatouma',2);
INSERT INTO users VALUES(2,'admin@example.com','$2a$12$aL3vUBIfB8rWepix5rQwZe/jPsbx6RcEZXX2BLerrWpfzEE47MMYK',NULL,NULL,NULL,'2025-05-19 23:54:36.979637','2025-05-24 16:31:18.060454',0,'Ramatou',1);
INSERT INTO users VALUES(3,'article@gmail.com','$2a$12$zCejBo6Xx.hzCf2aMgOo6OKhF5ur75RnuSfTCQg0MBmxaB7wjSfkO',NULL,NULL,NULL,'2025-05-20 22:38:11.909710','2025-05-24 16:19:41.097766',1,'Ibrahim',3);
DELETE FROM sqlite_sequence;
INSERT INTO sqlite_sequence VALUES('active_storage_attachments',2);
INSERT INTO sqlite_sequence VALUES('active_storage_variant_records',1);
INSERT INTO sqlite_sequence VALUES('comments',15);
INSERT INTO sqlite_sequence VALUES('articles',12);
INSERT INTO sqlite_sequence VALUES('accounts',3);
INSERT INTO sqlite_sequence VALUES('active_storage_blobs',2);
INSERT INTO sqlite_sequence VALUES('users',3);
CREATE UNIQUE INDEX "index_active_storage_blobs_on_key" ON "active_storage_blobs" ("key") /*application='Blog'*/;
CREATE INDEX "index_active_storage_attachments_on_blob_id" ON "active_storage_attachments" ("blob_id") /*application='Blog'*/;
CREATE UNIQUE INDEX "index_active_storage_attachments_uniqueness" ON "active_storage_attachments" ("record_type", "record_id", "name", "blob_id") /*application='Blog'*/;
CREATE UNIQUE INDEX "index_active_storage_variant_records_uniqueness" ON "active_storage_variant_records" ("blob_id", "variation_digest") /*application='Blog'*/;
CREATE INDEX "index_comments_on_article_id" ON "comments" ("article_id") /*application='Blog'*/;
CREATE INDEX "index_comments_on_user_id" ON "comments" ("user_id") /*application='Blog'*/;
CREATE INDEX "index_comments_on_account_id" ON "comments" ("account_id") /*application='Blog'*/;
CREATE INDEX "index_likes_on_user_id" ON "likes" ("user_id") /*application='Blog'*/;
CREATE INDEX "index_likes_on_post_id" ON "likes" ("post_id") /*application='Blog'*/;
CREATE INDEX "index_likes_on_account_id" ON "likes" ("account_id") /*application='Blog'*/;
CREATE INDEX "index_categories_on_account_id" ON "categories" ("account_id") /*application='Blog'*/;
CREATE UNIQUE INDEX "index_articles_on_secure_id" ON "articles" ("secure_id") /*application='Blog'*/;
CREATE INDEX "index_articles_on_account_id" ON "articles" ("account_id") /*application='Blog'*/;
CREATE INDEX "index_articles_on_user_id" ON "articles" ("user_id") /*application='Blog'*/;
CREATE UNIQUE INDEX "index_users_on_email" ON "users" ("email") /*application='Blog'*/;
CREATE UNIQUE INDEX "index_users_on_reset_password_token" ON "users" ("reset_password_token") /*application='Blog'*/;
CREATE INDEX "index_users_on_account_id" ON "users" ("account_id") /*application='Blog'*/;
COMMIT;
