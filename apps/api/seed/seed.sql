-- Peggy Project Forum initial database configuration.
-- Existing records are preserved when this script is rerun.

-- User groups.
INSERT OR IGNORE INTO bbs_group
(gid, name, creditsfrom, creditsto, allowread, allowthread,
 allowpost, allowattach, allowdown, allowtop, allowupdate,
 allowdelete, allowmove, allowbanuser, allowdeleteuser, allowviewip)
VALUES
(0,   'Guests',             0,     0,        1,0,0,0,1,0,0,0,0,0,0,0),
(1,   'Administrators',     0,     0,        1,1,1,1,1,1,1,1,1,1,1,1),
(2,   'Senior Moderators',  0,     0,        1,1,1,1,1,1,1,1,1,1,1,1),
(4,   'Moderators',         0,     0,        1,1,1,1,1,1,1,1,1,1,0,1),
(5,   'Junior Moderators',  0,     0,        1,1,1,1,1,1,1,1,0,1,0,0),
(6,   'Unverified Members', 0,     0,        1,0,0,0,1,0,0,0,0,0,0,0),
(7,   'Banned Members',     0,     0,        0,0,0,0,0,0,0,0,0,0,0,0),
(101, 'Members',            0,     50,       1,1,1,1,1,0,0,0,0,0,0,0),
(102, 'Members Level 2',    50,    200,      1,1,1,1,1,0,0,0,0,0,0,0),
(103, 'Members Level 3',    200,   1000,     1,1,1,1,1,0,0,0,0,0,0,0),
(104, 'Members Level 4',    1000,  10000,    1,1,1,1,1,0,0,0,0,0,0,0),
(105, 'Members Level 5',    10000, 10000000, 1,1,1,1,1,0,0,0,0,0,0,0),
(106, 'VIP Members',        0,     0,        1,1,1,1,1,0,0,0,0,0,0,0);

-- Initial discussion categories.
INSERT OR IGNORE INTO bbs_forum
(fid, name, rank, brief, create_date)
VALUES
(1, 'Announcements & Updates', 1,
 'Official Peggy Project news and software updates.', 0),

(2, 'General Discussion', 2,
 'General discussion about Peggy and motorcycles.', 0),

(3, 'Getting Started', 3,
 'New members, introductions and getting started with Peggy.', 0),

(4, 'Installation & Setup', 4,
 'Software installation, configuration and setup assistance.', 0),

(5, 'Hardware & Wiring', 5,
 'Displays, GPS receivers, vehicle interfaces, power and wiring.', 0),

(6, 'Motorcycle Compatibility', 6,
 'Supported motorcycles, model years and vehicle protocols.', 0),

(7, 'Technical Support', 7,
 'Questions, troubleshooting and technical assistance.', 0),

(8, 'Bug Reports', 8,
 'Report software problems and unexpected behavior.', 0),

(9, 'Feature Requests', 9,
 'Suggest new features and improvements for Peggy.', 0),

(10, 'Show Your Motorcycle', 10,
 'Share photographs of your motorcycle and Peggy installation.', 0),

(11, 'Ride Reports', 11,
 'Share your rides, routes, photographs and adventures.', 0);

-- Populate category permissions using the user group permissions.
INSERT OR IGNORE INTO bbs_forum_access
(fid, gid, allowread, allowthread, allowpost, allowattach, allowdown)
SELECT
    f.fid,
    g.gid,
    g.allowread,
    g.allowthread,
    g.allowpost,
    g.allowattach,
    g.allowdown
FROM bbs_forum AS f
CROSS JOIN bbs_group AS g
WHERE f.fid BETWEEN 1 AND 11;

-- Restrict announcement posting to administrators and moderators.
UPDATE bbs_forum_access
SET allowthread = 0
WHERE fid = 1
AND gid NOT IN (1, 2, 4, 5);

-- Administrator account is provisioned separately.
-- Never install a publicly known default administrator password.

-- Initial website configuration.
INSERT OR IGNORE INTO bbs_kv (k, v, expiry)
VALUES
(
 'setting',
 '{"sitename":"Peggy Project Forum","brief":"The Peggy Project motorcycle community","url":"https://forum.peggyproject.com","kw":"Peggy Project,motorcycle,dashboard,GPS,Harley-Davidson","desc":"Community discussion and technical support for the Peggy Project.","runlevel":5,"user_create_on":0,"user_create_email_on":1,"user_resetpw_on":1,"admin_on":1,"forum_orderby":0,"update_views_on":1,"upload_max_size":20971520,"lang":"en-us"}',
 0
),
('extensions', '{}', 0);

-- Initial forum statistics.
INSERT OR IGNORE INTO bbs_kv (k, v, expiry)
VALUES
(
 'runtime',
 '{"users":0,"threads":0,"posts":0,"onlines":0,"todayusers":0,"todayposts":0,"todaythreads":0,"cron_1_last_date":0,"cron_2_last_date":0}',
 0
);
