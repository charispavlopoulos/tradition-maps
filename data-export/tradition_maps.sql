--
-- PostgreSQL database dump
--

\restrict t9QJNAQO009DSn15swSVe6z32ts7Z0hPbTu5ZPpS3GhaoxuTum0N5PBplHAEHge

-- Dumped from database version 16.14
-- Dumped by pg_dump version 16.14

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

ALTER TABLE IF EXISTS ONLY public.traditions DROP CONSTRAINT IF EXISTS "traditions_placeId_fkey";
ALTER TABLE IF EXISTS ONLY public.traditions DROP CONSTRAINT IF EXISTS traditions_pkey;
ALTER TABLE IF EXISTS ONLY public.places DROP CONSTRAINT IF EXISTS places_pkey;
ALTER TABLE IF EXISTS public.traditions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.places ALTER COLUMN id DROP DEFAULT;
DROP SEQUENCE IF EXISTS public.traditions_id_seq;
DROP TABLE IF EXISTS public.traditions;
DROP SEQUENCE IF EXISTS public.places_id_seq;
DROP TABLE IF EXISTS public.places;
DROP TYPE IF EXISTS public.enum_traditions_category;
--
-- Name: enum_traditions_category; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.enum_traditions_category AS ENUM (
    'festival',
    'museum',
    'church',
    'music',
    'dance',
    'food',
    'custom'
);


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: places; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.places (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    region character varying(255),
    latitude double precision NOT NULL,
    longitude double precision NOT NULL,
    image text,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


--
-- Name: places_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.places_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: places_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.places_id_seq OWNED BY public.places.id;


--
-- Name: traditions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.traditions (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    "detailedDescription" text,
    category public.enum_traditions_category DEFAULT 'custom'::public.enum_traditions_category,
    image text,
    images jsonb DEFAULT '[]'::jsonb,
    youtube text,
    google text,
    visitgreece text,
    "placeId" integer
);


--
-- Name: traditions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.traditions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: traditions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.traditions_id_seq OWNED BY public.traditions.id;


--
-- Name: places id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.places ALTER COLUMN id SET DEFAULT nextval('public.places_id_seq'::regclass);


--
-- Name: traditions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.traditions ALTER COLUMN id SET DEFAULT nextval('public.traditions_id_seq'::regclass);


--
-- Data for Name: places; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.places (id, name, description, region, latitude, longitude, image, "createdAt", "updatedAt") FROM stdin;
2	Πωγώνι	Ορεινή παραμεθόρια περιοχή της Ηπείρου, βασική εστία του ηπειρώτικου πολυφωνικού τραγουδιού. Φωτογραφία: ΟΙΚΟΝΟΜΟΥ Α ΝΙΚΟΛΑΟΣ (CC BY-SA 4.0), μέσω Wikimedia Commons.	Ήπειρος	39.93	20.466	/uploads/1792232355182-231663981.webp	2026-10-17 08:31:16.929+00	2026-10-17 10:19:15.662+00
6	Καλαμάτα	Πρωτεύουσα της Μεσσηνίας, από την οποία πήρε το όνομά του ο δημοφιλέστερος ελληνικός χορός. Φωτογραφία: G Da (CC BY-SA 3.0), μέσω Wikimedia Commons.	Πελοπόννησος	37.039	22.114	/uploads/1792232355777-733234678.webp	2026-10-17 08:31:17.135+00	2026-10-17 10:19:16.297+00
4	Μαστιχοχώρια Χίου	Τα 24 μεσαιωνικά χωριά της νότιας Χίου, τα μόνα όπου καλλιεργείται η μαστίχα. Φωτογραφία: KONSTANTINOS ZANNARAS (CC BY-SA 4.0), μέσω Wikimedia Commons.	Βόρειο Αιγαίο	38.228	26.02	/uploads/1792232356359-52576846.webp	2026-10-17 08:31:17.031+00	2026-10-17 10:19:16.744+00
5	Κοζάνη	Πόλη της Δυτικής Μακεδονίας με ισχυρή παρουσία ποντιακών πολιτιστικών συλλόγων. Φωτογραφία: Makedonas at Spanish Wikipedia (CC BY-SA 3.0), μέσω Wikimedia Commons.	Δυτική Μακεδονία	40.3	21.789	/uploads/1792232356771-100546323.webp	2026-10-17 08:31:17.077+00	2026-10-17 10:19:17.277+00
3	Πάτρα	Η τρίτη μεγαλύτερη πόλη της Ελλάδας και πρωτεύουσα του ελληνικού καρναβαλιού. Φωτογραφία: Michael Paraskevas (CC BY-SA 3.0), μέσω Wikimedia Commons.	Πελοπόννησος	38.246	21.735	/uploads/1792232357315-920060038.webp	2026-10-17 08:31:16.988+00	2026-10-17 10:19:17.67+00
7	Σουφλί	Ακριτική πόλη του Έβρου, λίγο πριν από τα ελληνοτουρκικά σύνορα, γνωστή ως η «πατρίδα του μεταξιού» στην Ελλάδα. Φωτογραφία: Neptuul (CC BY-SA 4.0), μέσω Wikimedia Commons.	Ανατολική Μακεδονία και Θράκη (Έβρος)	41.2017	26.2988	/uploads/1792226478296-316435128.webp	2026-10-17 08:41:18.532+00	2026-10-17 10:19:17.694+00
\.


--
-- Data for Name: traditions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.traditions (id, name, description, "detailedDescription", category, image, images, youtube, google, visitgreece, "placeId") FROM stdin;
3	Ηπειρώτικο Πολυφωνικό Τραγούδι	Φωνητική πολυφωνία πανάρχαιας καταγωγής, όπου κάθε φωνή έχει τον δικό της ρόλο μέσα στην ομάδα.	<p>Το ηπειρώτικο πολυφωνικό τραγούδι είναι διαδεδομένο κυρίως στην παραμεθόρια Ήπειρο και είναι γραμμένο στο Εθνικό Ευρετήριο Άυλης Πολιτιστικής Κληρονομιάς. Τραγουδιέται από μικρές ομάδες, όπου οι φωνές μοιράζονται διακριτούς ρόλους.</p><p><b>Ρόλοι φωνών</b></p><ul><li>Πάρτης – ξεκινά τη μελωδία</li><li>Γυριστής / κλώστης</li><li>Ισοκράτες – κρατούν το ίσο</li></ul><p>Το πρόγραμμα «Πολυφωνικό Καραβάνι» για τη διαφύλαξή του εντάχθηκε το 2020 στον Κατάλογο Καλών Πρακτικών Διαφύλαξης της UNESCO.</p><p><a href="https://ayla.culture.gr/wp-content/uploads/2016/11/Ipeirotiko_polyphoniko_tragoudi_deltio.pdf" target="_blank">Δελτίο Εθνικού Ευρετηρίου ΑΠΚ</a></p>	music	\N	[]	https://www.youtube.com/results?search_query=%CE%B7%CF%80%CE%B5%CE%B9%CF%81%CF%8E%CF%84%CE%B9%CE%BA%CE%BF%20%CF%80%CE%BF%CE%BB%CF%85%CF%86%CF%89%CE%BD%CE%B9%CE%BA%CF%8C%20%CF%84%CF%81%CE%B1%CE%B3%CE%BF%CF%8D%CE%B4%CE%B9	https://www.google.com/search?q=%CE%97%CF%80%CE%B5%CE%B9%CF%81%CF%8E%CF%84%CE%B9%CE%BA%CE%BF%20%CF%80%CE%BF%CE%BB%CF%85%CF%86%CF%89%CE%BD%CE%B9%CE%BA%CF%8C%20%CF%84%CF%81%CE%B1%CE%B3%CE%BF%CF%8D%CE%B4%CE%B9	\N	2
7	Καλαματιανός Χορός	Συρτός κυκλικός χορός σε επτάσημο ρυθμό 7/8, ο «εθνικός» χορός της Ελλάδας.	<p>Ο Καλαματιανός είναι συρτός κυκλικός χορός, του οποίου η μουσική κινείται σε ασύμμετρο επτάσημο ρυθμό (7/8: 3+2+2). Διαδόθηκε σε όλη την Ελλάδα και τη Διασπορά, κυρίως μέσω του σχολείου, και θεωρείται ο κατεξοχήν εθνικός χορός.</p><p>Εγγράφηκε το 2024 στο Εθνικό Ευρετήριο Άυλης Πολιτιστικής Κληρονομιάς.</p><p><a href="https://ayla.culture.gr/en/kalamatianos-xoros/" target="_blank">Εθνικό Ευρετήριο ΑΠΚ – Καλαματιανός</a></p>	dance	\N	[]	https://www.youtube.com/results?search_query=%CE%BA%CE%B1%CE%BB%CE%B1%CE%BC%CE%B1%CF%84%CE%B9%CE%B1%CE%BD%CF%8C%CF%82%20%CF%87%CE%BF%CF%81%CF%8C%CF%82	https://www.google.com/search?q=%CE%9A%CE%B1%CE%BB%CE%B1%CE%BC%CE%B1%CF%84%CE%B9%CE%B1%CE%BD%CF%8C%CF%82%20%CF%87%CE%BF%CF%81%CF%8C%CF%82	\N	6
5	Καλλιέργεια της Μαστίχας	Η τεχνογνωσία καλλιέργειας της μαστίχας Χίου, εγγεγραμμένη στην Άυλη Πολιτιστική Κληρονομιά της UNESCO (2014).	<p>Η μαστίχα είναι αρωματική ρητίνη του σχίνου (Pistacia lentiscus var. Chia). Η καλλιέργειά της είναι οικογενειακή απασχόληση όλο τον χρόνο, στην οποία συμμετέχουν άνδρες και γυναίκες όλων των ηλικιών.</p><p><b>Κύκλος εργασιών</b></p><ul><li>Χειμώνας: κλάδεμα και φροντίδα των δέντρων</li><li>Από τα μέσα Ιουνίου: καθάρισμα και ισιάδωμα του εδάφους γύρω από τον κορμό</li><li>Από τον Ιούλιο: κέντημα του φλοιού</li><li>Συλλογή, πλύσιμο και διαλογή των «δακρύων»</li></ul><p>Η UNESCO την ενέγραψε το 2014 στον Αντιπροσωπευτικό Κατάλογο.</p><p><a href="https://ich.unesco.org/en/RL/00993" target="_blank">UNESCO – Know-how of cultivating mastic</a></p><p><small>Φωτογραφίες: <a href="https://commons.wikimedia.org/wiki/File:Mastic.jpg" target="_blank">Άγνωστος δημιουργός</a> (CC BY-SA 3.0) · <a href="https://commons.wikimedia.org/wiki/File:A_jar_of_Chios_Mastic-7631.jpg" target="_blank">Raimond Spekking</a> (CC BY-SA 4.0), μέσω Wikimedia Commons.</small></p>	food	/uploads/1792226235253-743326173.webp	["/uploads/1792226235253-743326173.webp", "/uploads/1792226235545-953820147.webp"]	https://www.youtube.com/results?search_query=%CE%BC%CE%B1%CF%83%CF%84%CE%AF%CF%87%CE%B1%20%CE%A7%CE%AF%CE%BF%CF%85%20%CE%BA%CE%B1%CE%BB%CE%BB%CE%B9%CE%AD%CF%81%CE%B3%CE%B5%CE%B9%CE%B1%20%CE%BA%CE%AD%CE%BD%CF%84%CE%B7%CE%BC%CE%B1	https://www.google.com/search?q=%CE%9C%CE%B1%CF%83%CF%84%CE%AF%CF%87%CE%B1%20%CE%A7%CE%AF%CE%BF%CF%85%20UNESCO		4
6	Μωμόγεροι (Μωμοέρια)	Ποντιακό δρώμενο του Δωδεκαημέρου που τελείται σε οκτώ χωριά της Κοζάνης. UNESCO, 2016.	<p>Οι Μωμόγεροι είναι μεταμφιεσμένο δρώμενο του Δωδεκαημέρου, που ήρθε από την ορεινή Τραπεζούντα του Πόντου με τους πρόσφυγες και διατηρείται σε οκτώ χωριά του νομού Κοζάνης.</p><p>Η ομάδα των μεταμφιεσμένων περιφέρεται στο χωριό και παρουσιάζει μιμητική παράσταση με χορό και σάτιρα.</p><p>Εντάχθηκε το 2016 στον Αντιπροσωπευτικό Κατάλογο Άυλης Πολιτιστικής Κληρονομιάς της UNESCO.</p><p><a href="https://ich.unesco.org/en/RL/momoeria-new-year-s-celebration-in-eight-villages-of-kozani-area-west-macedonia-greece-01184" target="_blank">UNESCO – Momoeria</a></p><p><small>Φωτογραφίες: <a href="https://commons.wikimedia.org/wiki/File:Dancing_Momogeri_3.jpg" target="_blank">Dimitris Esperidis</a> (CC BY-SA 4.0) · <a href="https://commons.wikimedia.org/wiki/File:Actor_portraying_an_old_man.jpg" target="_blank">Dimitris Esperidis</a> (CC BY-SA 4.0), μέσω Wikimedia Commons.</small></p>	custom	/uploads/1792226238191-770293299.webp	["/uploads/1792226238191-770293299.webp", "/uploads/1792226238476-535115961.webp"]	https://www.youtube.com/results?search_query=%CE%9C%CF%89%CE%BC%CF%8C%CE%B3%CE%B5%CF%81%CE%BF%CE%B9%20%CE%9A%CE%BF%CE%B6%CE%AC%CE%BD%CE%B7	https://www.google.com/search?q=%CE%9C%CF%89%CE%BC%CF%8C%CE%B3%CE%B5%CF%81%CE%BF%CE%B9%20%CE%9A%CE%BF%CE%B6%CE%AC%CE%BD%CE%B7%CF%82		5
9	Πωγωνίσιος Χορός	Αργός, βαρύς και εκφραστικός ηπειρώτικος χορός, με τον οποίο ανοίγουν παραδοσιακά τα πανηγύρια.	<p>Ο πωγωνίσιος είναι από τους χαρακτηριστικότερους χορούς της Ηπείρου και πήρε το όνομά του από το Πωγώνι. Χορεύεται σε αργό ρυθμό (4/4), με βαρύ και συγκρατημένο ύφος.</p><p>Στα ηπειρώτικα πανηγύρια το γλέντι ανοίγει με τους αργούς χορούς, όπως ο πωγωνίσιος και ο «στα τρία», και μόνο αργότερα περνά σε γρηγορότερους σκοπούς. Συνοδεύεται από κομπανία με κλαρίνο, βιολί, λαούτο και ντέφι.</p>	dance	\N	[]	https://www.youtube.com/results?search_query=%CF%80%CF%89%CE%B3%CF%89%CE%BD%CE%AF%CF%83%CE%B9%CE%BF%CF%82%20%CF%87%CE%BF%CF%81%CF%8C%CF%82	https://www.google.com/search?q=%CE%A0%CF%89%CE%B3%CF%89%CE%BD%CE%AF%CF%83%CE%B9%CE%BF%CF%82%20%CF%87%CE%BF%CF%81%CF%8C%CF%82	\N	2
12	Μουσείο Μαστίχας Χίου	Μουσείο του Πολιτιστικού Ιδρύματος Ομίλου Πειραιώς για την καλλιέργεια και την παραγωγή της μαστίχας.	<p>Το Μουσείο Μαστίχας Χίου βρίσκεται στα Μαστιχοχώρια της νότιας Χίου, κοντά στο Πυργί, και ανήκει στο δίκτυο μουσείων του Πολιτιστικού Ιδρύματος Ομίλου Πειραιώς (ΠΙΟΠ).</p><p>Η έκθεση παρουσιάζει την παραδοσιακή τεχνογνωσία καλλιέργειας του σχίνου, την επεξεργασία της μαστίχας και την ιστορία της παραγωγής της, συνδέοντας την καλλιέργεια με το τοπίο και την κοινωνική ζωή των χωριών.</p><p><a href="https://www.piop.gr/en/diktuo-mouseion/chios-mastic-museum/" target="_blank">ΠΙΟΠ – Μουσείο Μαστίχας Χίου</a></p>	museum	\N	[]	https://www.youtube.com/results?search_query=%CE%9C%CE%BF%CF%85%CF%83%CE%B5%CE%AF%CE%BF%20%CE%9C%CE%B1%CF%83%CF%84%CE%AF%CF%87%CE%B1%CF%82%20%CE%A7%CE%AF%CE%BF%CF%85	https://www.google.com/search?q=%CE%9C%CE%BF%CF%85%CF%83%CE%B5%CE%AF%CE%BF%20%CE%9C%CE%B1%CF%83%CF%84%CE%AF%CF%87%CE%B1%CF%82%20%CE%A7%CE%AF%CE%BF%CF%85	\N	4
11	Τα Ξυστά του Πυργίου	Οι ασπρόμαυρες γεωμετρικές διακοσμήσεις στις προσόψεις των σπιτιών του Πυργίου, του μεγαλύτερου Μαστιχοχωριού.	<p>Τα «ξυστά» είναι διακοσμητικά μοτίβα που χαράσσονται πάνω σε νωπό επίχρισμα στις προσόψεις των σπιτιών. Το πάνω στρώμα ξύνεται ώστε να φανεί το σκούρο υπόστρωμα, δημιουργώντας ασπρόμαυρα γεωμετρικά σχέδια.</p><p>Η τεχνική συγγενεύει με το ιταλικό sgraffito και συνδέεται συχνά με την περίοδο της γενουατικής κυριαρχίας στη Χίο. Στο Πυργί καλύπτουν σχεδόν κάθε πρόσοψη και έχουν γίνει το σήμα κατατεθέν του χωριού. Σήμερα λίγοι τεχνίτες γνωρίζουν να τα φτιάχνουν σωστά.</p><p><small>Φωτογραφίες: <a href="https://commons.wikimedia.org/wiki/File:%CE%A0%CF%85%CF%81%CE%B3%CE%AF_-_%CE%9F%CE%B9%CE%BA%CE%AF%CE%B1_%CE%BC%CE%B5_%CE%9E%CF%85%CF%83%CF%84%CE%AC.jpg" target="_blank">Lunar sea n</a> (CC BY-SA 4.0) · <a href="https://commons.wikimedia.org/wiki/File:%CE%9E%CF%85%CF%83%CF%84%CE%AC_%CF%83%CE%B5_%CE%BF%CE%AF%CE%BA%CE%B7%CE%BC%CE%B1_-_%CE%A0%CF%85%CF%81%CE%B3%CE%AF,_%CE%A7%CE%AF%CE%BF%CF%82.jpg" target="_blank">Meltedrainbow</a> (CC BY-SA 4.0) · <a href="https://commons.wikimedia.org/wiki/File:%CE%A0%CF%85%CF%81%CE%B3%CE%AF_-_%CE%9A%CE%B1%CE%BC%CE%AC%CF%81%CE%B5%CF%82_%CE%BC%CE%B5_%CE%9E%CF%85%CF%83%CF%84%CE%AC.jpg" target="_blank">Lunar sea n</a> (CC BY-SA 4.0), μέσω Wikimedia Commons.</small></p>	custom	/uploads/1792226235758-895570121.webp	["/uploads/1792226235758-895570121.webp", "/uploads/1792226236388-728403171.webp", "/uploads/1792226237352-34892242.webp"]	https://www.youtube.com/results?search_query=%CE%A0%CF%85%CF%81%CE%B3%CE%AF%20%CE%A7%CE%AF%CE%BF%CF%85%20%CE%BE%CF%85%CF%83%CF%84%CE%AC	https://www.google.com/search?q=%CE%9E%CF%85%CF%83%CF%84%CE%AC%20%CE%A0%CF%85%CF%81%CE%B3%CE%AF%CE%BF%CF%85%20%CE%A7%CE%AF%CE%BF%CF%85		4
8	Μονή Παναγίας Μολυβδοσκεπάστου	Βυζαντινό μοναστήρι στη συμβολή Αώου και Σαρανταπόρου, ιστορική έδρα της Αρχιεπισκοπής Πωγωνιανής.	<p>Η Μονή Κοιμήσεως της Θεοτόκου Μολυβδοσκεπάστου βρίσκεται λίγα μέτρα από τα ελληνοαλβανικά σύνορα, περίπου 17 χλμ. από την Κόνιτσα. Το όνομά της οφείλεται στα φύλλα μολύβδου που κάλυπταν τη στέγη.</p><p>Κατά την παράδοση ιδρύθηκε τον 7ο αιώνα από τον αυτοκράτορα Κωνσταντίνο Δ΄ Πωγωνάτο. Ανακαινίστηκε επί Ανδρονίκου Παλαιολόγου, ενώ από τον 12ο έως τον 17ο αιώνα ήταν έδρα της Αρχιεπισκοπής Πωγωνιανής. Το 1943 βομβαρδίστηκε, αλλά το καθολικό σώθηκε.</p><p><b>Εορτές</b></p><ul><li>15 Αυγούστου – κεντρική πανήγυρη</li><li>Τρίτη της Διακαινησίμου – Σύναξη της Παναγίας Πωγωνιανίτισσας, με λιτανεία της θαυματουργής εικόνας</li></ul><p><small>Φωτογραφίες: <a href="https://commons.wikimedia.org/wiki/File:Molyvdoskepasti_1.jpg" target="_blank">Vassiliki Feidopoulou</a> (CC BY-SA 4.0) · <a href="https://commons.wikimedia.org/wiki/File:Molyvdoskepasti_2.jpg" target="_blank">Vassiliki Feidopoulou</a> (CC BY-SA 4.0), μέσω Wikimedia Commons.</small></p>	church	/uploads/1792226238707-822396829.webp	["/uploads/1792226238707-822396829.webp", "/uploads/1792226238989-937059845.webp"]	https://www.youtube.com/results?search_query=%CE%9C%CE%BF%CE%BD%CE%AE%20%CE%9C%CE%BF%CE%BB%CF%85%CE%B2%CE%B4%CE%BF%CF%83%CE%BA%CE%B5%CF%80%CE%AC%CF%83%CF%84%CE%BF%CF%85	https://www.google.com/search?q=%CE%9C%CE%BF%CE%BD%CE%AE%20%CE%9C%CE%BF%CE%BB%CF%85%CE%B2%CE%B4%CE%BF%CF%83%CE%BA%CE%B5%CF%80%CE%AC%CF%83%CF%84%CE%BF%CF%85		2
14	Ιστορικό-Λαογραφικό Μουσείο Κοζάνης	Μουσείο ιστορίας, λαογραφίας και φυσικής ιστορίας της περιοχής, εγκαινιασμένο το 1987.	<p>Το Ιστορικό-Λαογραφικό και Φυσικής Ιστορίας Μουσείο Κοζάνης ιδρύθηκε το 1969 και εγκαινιάστηκε επίσημα στις 10 Οκτωβρίου 1987. Είναι δημιούργημα του Συνδέσμου Γραμμάτων και Τεχνών Νομού Κοζάνης, με ιδρυτή τον Κωνσταντίνο Σιαμπανόπουλο.</p><p><b>Ενότητες</b></p><ul><li>Φυσική ιστορία, από την παλαιολιθική εποχή</li><li>Αρχαιολογική και βυζαντινή έκθεση</li><li>Ιστορική και λαογραφική έκθεση, με προβιομηχανικά εργαστήρια</li><li>Πινακοθήκη</li></ul>	museum	\N	[]	https://www.youtube.com/results?search_query=%CE%9B%CE%B1%CE%BF%CE%B3%CF%81%CE%B1%CF%86%CE%B9%CE%BA%CF%8C%20%CE%9C%CE%BF%CF%85%CF%83%CE%B5%CE%AF%CE%BF%20%CE%9A%CE%BF%CE%B6%CE%AC%CE%BD%CE%B7%CF%82	https://www.google.com/search?q=%CE%99%CF%83%CF%84%CE%BF%CF%81%CE%B9%CE%BA%CF%8C%20%CE%9B%CE%B1%CE%BF%CE%B3%CF%81%CE%B1%CF%86%CE%B9%CE%BA%CF%8C%20%CE%9C%CE%BF%CF%85%CF%83%CE%B5%CE%AF%CE%BF%20%CE%9A%CE%BF%CE%B6%CE%AC%CE%BD%CE%B7%CF%82	\N	5
15	Καλαματιανό Μαντήλι	Το μεταξωτό μαντήλι της Καλαμάτας, που υφαίνουν ακόμη οι μοναχές της Μονής Καλογραιών.	<p>Τον 18ο και 19ο αιώνα η Καλαμάτα γνώρισε μεγάλη ακμή στη σηροτροφία και τη μεταξουργία. Πρωτοστάτησε η Μονή Καλογραιών (Αγίων Κωνσταντίνου και Ελένης), που ιδρύθηκε το 1796.</p><p>Οι μοναχές ασχολήθηκαν συστηματικά με την εκτροφή μεταξοσκώληκα και την ύφανση. Οι ξύλινοι αργαλειοί τους λειτουργούν ακόμη στη δυτική πτέρυγα του μοναστηριού, αν και το νήμα έρχεται πλέον από το Σουφλί.</p><p>Το γνήσιο καλαματιανό μαντήλι είναι μονόχρωμο. Συνδέθηκε με τον ομώνυμο χορό και με το γνωστό δημοτικό τραγούδι.</p>	custom	\N	[]	https://www.youtube.com/results?search_query=%CE%BA%CE%B1%CE%BB%CE%B1%CE%BC%CE%B1%CF%84%CE%B9%CE%B1%CE%BD%CF%8C%20%CE%BC%CE%B1%CE%BD%CF%84%CE%AE%CE%BB%CE%B9%20%CE%9C%CE%BF%CE%BD%CE%AE%20%CE%9A%CE%B1%CE%BB%CE%BF%CE%B3%CF%81%CE%B1%CE%B9%CF%8E%CE%BD	https://www.google.com/search?q=%CE%9A%CE%B1%CE%BB%CE%B1%CE%BC%CE%B1%CF%84%CE%B9%CE%B1%CE%BD%CF%8C%20%CE%BC%CE%B1%CE%BD%CF%84%CE%AE%CE%BB%CE%B9%20%CE%9C%CE%BF%CE%BD%CE%AE%20%CE%9A%CE%B1%CE%BB%CE%BF%CE%B3%CF%81%CE%B1%CE%B9%CF%8E%CE%BD	\N	6
4	Πατρινό Καρναβάλι	Το μεγαλύτερο και αρχαιότερο καρναβάλι της Ελλάδας, με ρίζες στο 1829.	<p>Το Πατρινό Καρναβάλι ξεκινά τον Ιανουάριο και κορυφώνεται την τελευταία Κυριακή της Αποκριάς. Οι απαρχές του τοποθετούνται το 1829, ενώ οι εμπορικοί δεσμοί του λιμανιού με την Ιταλία επηρέασαν έντονα τον χαρακτήρα του.</p><p><b>Κύριες εκδηλώσεις</b></p><ul><li>Κυνήγι Θησαυρού</li><li>Μπουρμπούλια</li><li>Παιδικό Καρναβάλι</li><li>Μεγάλη Παρέλαση αρμάτων</li><li>Κάψιμο του Βασιλιά Καρνάβαλου στο λιμάνι</li></ul><p><small>Φωτογραφίες: <a href="https://commons.wikimedia.org/wiki/File:Kingcarnival.jpg" target="_blank">Original photo by Gontzi. Uploaded to the commons by by Conudrum</a> (CC BY-SA 3.0) · <a href="https://commons.wikimedia.org/wiki/File:Great_Sunday_Parade.JPG" target="_blank">Gontzi at en.wikipedia</a> (CC BY-SA 3.0) · <a href="https://commons.wikimedia.org/wiki/File:The_Night_Parade.jpg" target="_blank">The original uploader was Gontzi at English Wikipedia.</a> (CC BY-SA 3.0), μέσω Wikimedia Commons.</small></p>	festival	/uploads/1792226231828-215032525.webp	["/uploads/1792226231828-215032525.webp", "/uploads/1792226232144-429308803.webp", "/uploads/1792226233791-330376989.webp"]	https://www.youtube.com/results?search_query=%CE%A0%CE%B1%CF%84%CF%81%CE%B9%CE%BD%CF%8C%20%CE%BA%CE%B1%CF%81%CE%BD%CE%B1%CE%B2%CE%AC%CE%BB%CE%B9%20%CF%80%CE%B1%CF%81%CE%AD%CE%BB%CE%B1%CF%83%CE%B7	https://www.google.com/search?q=%CE%A0%CE%B1%CF%84%CF%81%CE%B9%CE%BD%CF%8C%20%CE%9A%CE%B1%CF%81%CE%BD%CE%B1%CE%B2%CE%AC%CE%BB%CE%B9	https://www.visitgreece.gr/en/experiences/happenings/fairs/patras-carnival	3
16	Ελιά Καλαμάτας	Η επιτραπέζια ελιά ποικιλίας Καλαμών της Μεσσηνίας, Προστατευόμενη Ονομασία Προέλευσης από το 1996.	<p>Η «Ελιά Καλαμάτας» είναι Προϊόν Προστατευόμενης Ονομασίας Προέλευσης (ΠΟΠ), αναγνωρισμένο από την ΕΕ το 1996. Αφορά αποκλειστικά ελιές της ποικιλίας Καλαμών που παράγονται στη Μεσσηνία.</p><p>Η ποικιλία Καλαμών (ή Καλαματιανή, Χοντρολιά) καλλιεργείται και σε άλλες περιοχές, όπως η Λακωνία και η Αιτωλοακαρνανία. Είναι η ελληνική επιτραπέζια ελιά με τη μεγαλύτερη διεθνή αναγνώριση. Τα δέντρα είναι ψηλά, με μεγάλους καρπούς και φύλλα.</p><p><small>Φωτογραφίες: <a href="https://commons.wikimedia.org/wiki/File:Kalamataolives.jpg" target="_blank">Michael Fielitz</a> (CC BY-SA 2.0), μέσω Wikimedia Commons.</small></p>	food	/uploads/1792226239244-503748863.webp	["/uploads/1792226239244-503748863.webp"]	https://www.youtube.com/results?search_query=%CE%B5%CE%BB%CE%B9%CE%AC%20%CE%9A%CE%B1%CE%BB%CE%B1%CE%BC%CE%AC%CF%84%CE%B1%CF%82%20%CF%83%CF%85%CE%B3%CE%BA%CE%BF%CE%BC%CE%B9%CE%B4%CE%AE	https://www.google.com/search?q=%CE%95%CE%BB%CE%B9%CE%AC%20%CE%9A%CE%B1%CE%BB%CE%B1%CE%BC%CE%AC%CF%84%CE%B1%CF%82%20%CE%A0%CE%9F%CE%A0		6
10	Ναός Αγίου Ανδρέα	Ο μεγαλύτερος ναός της Ελλάδας, όπου φυλάσσονται η Κάρα και ο Σταυρός του μαρτυρίου του Αποστόλου Ανδρέα.	<p>Η Πάτρα είναι η πόλη του μαρτυρίου του Αποστόλου Ανδρέα του Πρωτοκλήτου, πολιούχου της. Ο νέος Ιερός Ναός του Αγίου Ανδρέα είναι ο μεγαλύτερος ναός της Ελλάδας.</p><p><b>Τα ιερά λείψανα</b></p><ul><li>Η Τιμία Κάρα επέστρεψε από τη Ρώμη στις 26 Σεπτεμβρίου 1964, μετά από 502 χρόνια.</li><li>Τμήμα του Σταυρού του μαρτυρίου επανακομίστηκε από τη Μασσαλία τον Ιανουάριο του 1980.</li></ul><p><b>Εορτές</b></p><ul><li>30 Νοεμβρίου – εορτή του Αγίου Ανδρέα</li><li>Τέλη Σεπτεμβρίου – επέτειος Επανακομιδής, με λιτανεία της Κάρας στους δρόμους της πόλης</li></ul><p><small>Φωτογραφίες: <a href="https://commons.wikimedia.org/wiki/File:Cathedral_Agios_Andreas,_Patra_-_1.jpg" target="_blank">Annatsach</a> (CC BY-SA 4.0) · <a href="https://commons.wikimedia.org/wiki/File:Cathedral_Agios_Andreas,_Patra_(inside)_-_1.jpg" target="_blank">Annatsach</a> (CC BY-SA 4.0), μέσω Wikimedia Commons.</small></p>	church	/uploads/1792226234236-277106821.webp	["/uploads/1792226234236-277106821.webp", "/uploads/1792226234535-102517013.webp"]	https://www.youtube.com/results?search_query=%CE%86%CE%B3%CE%B9%CE%BF%CF%82%20%CE%91%CE%BD%CE%B4%CF%81%CE%AD%CE%B1%CF%82%20%CE%A0%CE%AC%CF%84%CF%81%CE%B1%20%CE%BB%CE%B9%CF%84%CE%B1%CE%BD%CE%B5%CE%AF%CE%B1	https://www.google.com/search?q=%CE%9D%CE%B1%CF%8C%CF%82%20%CE%91%CE%B3%CE%AF%CE%BF%CF%85%20%CE%91%CE%BD%CE%B4%CF%81%CE%AD%CE%B1%20%CE%A0%CE%AC%CF%84%CF%81%CE%B1		3
13	Φανοί της Κοζάνης	Αποκριάτικες φωτιές στις γειτονιές της Κοζάνης, με σκωπτικά τραγούδια, χορό και κρασί ως τα ξημερώματα.	<p>Οι Φανοί είναι ο πυρήνας της κοζανίτικης Αποκριάς. Οι κάτοικοι κάθε γειτονιάς στήνουν μεγάλες πυρές, γύρω από τις οποίες γλεντούν με τα παραδοσιακά αποκριάτικα, τα λεγόμενα «ξινέτροπα» ή σκωπτικά τραγούδια.</p><p><b>Το τελετουργικό</b></p><ul><li>Οι Φανοί ανάβουν σε όλη την πόλη γύρω στις 8 το βράδυ της Μεγάλης Αποκριάς.</li><li>Ο δήμαρχος ανάβει τον φανό της κεντρικής πλατείας και χορεύει το «Έντεκα».</li><li>Ο κόσμος περνά από γειτονιά σε γειτονιά, με κρασί που προσφέρεται σε όλους.</li></ul><p>Εγγράφηκαν το 2023 στο Εθνικό Ευρετήριο Άυλης Πολιτιστικής Κληρονομιάς.</p><p><small>Φωτογραφίες: <a href="https://commons.wikimedia.org/wiki/File:%CE%91%CF%80%CF%8C%CE%BA%CF%81%CE%B9%CE%B5%CF%82_2012,_%CE%9A%CE%BF%CE%B6%CE%AC%CE%BD%CE%B7_-_%CE%A6%CE%B1%CE%BD%CF%8C%CF%82_%CE%91%CE%BB%CF%8E%CE%BD%CE%B9%CE%B1_-_Flickr_-_Nick-K_(Nikos_Koutoulas).jpg" target="_blank">Nikos Koutoulas from Kozani, Greece</a> (CC BY 2.0), μέσω Wikimedia Commons.</small></p>	festival	/uploads/1792226237860-289404627.webp	["/uploads/1792226237860-289404627.webp"]	https://www.youtube.com/results?search_query=%CE%A6%CE%B1%CE%BD%CE%BF%CE%AF%20%CE%9A%CE%BF%CE%B6%CE%AC%CE%BD%CE%B7%CF%82	https://www.google.com/search?q=%CE%A6%CE%B1%CE%BD%CE%BF%CE%AF%20%CE%9A%CE%BF%CE%B6%CE%AC%CE%BD%CE%B7%CF%82		5
17	Σηροτροφία και Μετάξι του Σουφλίου	Η εκτροφή μεταξοσκώληκα και η επεξεργασία του μεταξιού, που καθόρισαν την οικονομία και την αρχιτεκτονική του Σουφλίου.	<p>Ήδη από την οθωμανική περίοδο, όταν η πόλη ονομαζόταν «Σοφουλού», το Σουφλί ξεχώριζε για την παραγωγή μεταξιού. Η μεγάλη ακμή ήρθε στα τέλη του 19ου αιώνα, όταν η σηροτροφία μαζί με την έλευση του σιδηροδρόμου έφερε μεγάλα εργοστάσια επεξεργασίας μεταξιού.</p><p><b>Η διαδικασία</b></p><ul><li>Οι μεταξοσκώληκες τρέφονται με φύλλα μουριάς, του «ιερού δέντρου» του Σουφλίου.</li><li>Η εκτροφή γινόταν στα «κουκουλόσπιτα» και διαρκεί περίπου 40 ημέρες.</li><li>Από τα κουκούλια ξετυλίγεται η κλωστή, που στη συνέχεια υφαίνεται.</li></ul><p>Η παράδοση συνεχίζεται σήμερα από τοπικούς οίκους μεταξιού. Από το Σουφλί προέρχεται ακόμη και το νήμα με το οποίο υφαίνουν οι μοναχές της Καλαμάτας το καλαματιανό μαντήλι.</p><p><small>Φωτογραφίες: <a href="https://commons.wikimedia.org/wiki/File:Silkworm_cocoons.jpg" target="_blank">Fumikas Sagisavas</a> (CC0) · <a href="https://commons.wikimedia.org/wiki/File:VisitSoufliMprikamouseum.jpg" target="_blank">Elizakalesi</a> (CC BY-SA 4.0), μέσω Wikimedia Commons.</small></p>	custom	/uploads/1792226478591-472743113.webp	["/uploads/1792226478591-472743113.webp", "/uploads/1792226478818-186499718.webp"]	https://www.youtube.com/results?search_query=%CE%A3%CE%BF%CF%85%CF%86%CE%BB%CE%AF%20%CE%BC%CE%B5%CF%84%CE%AC%CE%BE%CE%B9%20%CF%83%CE%B7%CF%81%CE%BF%CF%84%CF%81%CE%BF%CF%86%CE%AF%CE%B1	https://www.google.com/search?q=%CE%A3%CE%BF%CF%85%CF%86%CE%BB%CE%AF%20%CF%83%CE%B7%CF%81%CE%BF%CF%84%CF%81%CE%BF%CF%86%CE%AF%CE%B1%20%CE%BC%CE%B5%CF%84%CE%AC%CE%BE%CE%B9	\N	7
18	Μουσείο Μετάξης (ΠΙΟΠ)	Μουσείο του ΠΙΟΠ στο Αρχοντικό Κουρτίδη (1883), αφιερωμένο στην προβιομηχανική σηροτροφία και μεταξουργία.	<p>Το Μουσείο Μετάξης στεγάζεται στο Αρχοντικό Κουρτίδη, που χτίστηκε το 1883 από ντόπιους τεχνίτες και αποτελεί χαρακτηριστικό δείγμα αστικής αρχιτεκτονικής της περιοχής. Εκεί έζησε ο γιατρός και λόγιος Κωνσταντίνος Κουρτίδης (1870–1944). Η κόρη του, Μαρία Κουρτίδη-Πάστρα, δώρισε το κτίριο το 1976 για να γίνει μουσείο.</p><p>Η έκθεση παρουσιάζει όλα τα στάδια της προβιομηχανικής σηροτροφίας και μεταξουργίας, καθώς και το πώς το Σουφλί εξελίχθηκε σε σημαντικό κέντρο παραγωγής μεταξιού από τα τέλη του 19ου αιώνα. Ανήκει στο Δίκτυο Μουσείων του Πολιτιστικού Ιδρύματος Ομίλου Πειραιώς και έχει αναγνωριστεί από το Υπουργείο Πολιτισμού.</p><p>Διεύθυνση: Ελευθερίου Βενιζέλου 73, Σουφλί</p><p><small>Φωτογραφίες: <a href="https://commons.wikimedia.org/wiki/File:Silk_museum_soufli.jpg" target="_blank">user:Kalogeropoulos</a> (CC BY-SA 3.0) · <a href="https://commons.wikimedia.org/wiki/File:%CE%9C%CE%BF%CF%85%CF%83%CE%B5%CE%AF%CE%BF_%CE%9C%CE%B5%CF%84%CE%AC%CE%BE%CE%B7%CF%82_%CE%B5%CE%AF%CF%83%CE%BF%CE%B4%CE%BF%CF%82.jpg" target="_blank">Gaidatzis</a> (CC BY-SA 4.0), μέσω Wikimedia Commons.</small></p>	museum	/uploads/1792226479039-627647753.webp	["/uploads/1792226479039-627647753.webp", "/uploads/1792226479221-784287367.webp"]	https://www.youtube.com/results?search_query=%CE%9C%CE%BF%CF%85%CF%83%CE%B5%CE%AF%CE%BF%20%CE%9C%CE%B5%CF%84%CE%AC%CE%BE%CE%B7%CF%82%20%CE%A3%CE%BF%CF%85%CF%86%CE%BB%CE%AF	https://www.google.com/search?q=%CE%9C%CE%BF%CF%85%CF%83%CE%B5%CE%AF%CE%BF%20%CE%9C%CE%B5%CF%84%CE%AC%CE%BE%CE%B7%CF%82%20%CE%A3%CE%BF%CF%85%CF%86%CE%BB%CE%AF%20%CE%A0%CE%99%CE%9F%CE%A0	\N	7
19	Ζωναράδικος Χορός	Ο πιο γνωστός θρακιώτικος χορός, όπου οι χορευτές πιάνονται από τα ζωνάρια, με συνοδεία γκάιντας και τουμπελεκιού.	<p>Ο ζωναράδικος είναι από τους πιο αγαπημένους και διαδεδομένους χορούς της Θράκης. Πήρε το όνομά του από τη λαβή: οι χορευτές πιάνονται από τα ζωνάρια ο ένας του άλλου.</p><p>Παραδοσιακά συνοδεύεται από γκάιντα και τουμπελέκι, ενώ σήμερα χορεύεται και με κλαρίνο ή βιολί. Στον Έβρο απαντά σε πολλές τοπικές παραλλαγές. Μια από αυτές είναι ο «Ζωναράδικος-Κουλουριαστός» των Ασβεστάδων, χωριού του Δήμου Σουφλίου, που έχει μελετηθεί ως παράδειγμα για το πώς μετασχηματίζεται ένας χορός μέσα στην κοινότητα.</p>	dance	\N	[]	https://www.youtube.com/results?search_query=%CE%B6%CF%89%CE%BD%CE%B1%CF%81%CE%AC%CE%B4%CE%B9%CE%BA%CE%BF%CF%82%20%CF%87%CE%BF%CF%81%CF%8C%CF%82%20%CE%88%CE%B2%CF%81%CE%BF%CF%82	https://www.google.com/search?q=%CE%96%CF%89%CE%BD%CE%B1%CF%81%CE%AC%CE%B4%CE%B9%CE%BA%CE%BF%CF%82%20%CF%87%CE%BF%CF%81%CF%8C%CF%82%20%CE%98%CF%81%CE%AC%CE%BA%CE%B7	\N	7
\.


--
-- Name: places_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.places_id_seq', 7, true);


--
-- Name: traditions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.traditions_id_seq', 19, true);


--
-- Name: places places_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.places
    ADD CONSTRAINT places_pkey PRIMARY KEY (id);


--
-- Name: traditions traditions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.traditions
    ADD CONSTRAINT traditions_pkey PRIMARY KEY (id);


--
-- Name: traditions traditions_placeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.traditions
    ADD CONSTRAINT "traditions_placeId_fkey" FOREIGN KEY ("placeId") REFERENCES public.places(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict t9QJNAQO009DSn15swSVe6z32ts7Z0hPbTu5ZPpS3GhaoxuTum0N5PBplHAEHge

