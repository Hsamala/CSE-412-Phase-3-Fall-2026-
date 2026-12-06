--
-- PostgreSQL database dump
--


-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: club; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.club (
    club_id integer NOT NULL,
    club_name character varying(100) NOT NULL
);


--
-- Name: club_club_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.club_club_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: club_club_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.club_club_id_seq OWNED BY public.club.club_id;


--
-- Name: goalkeeper_stats; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.goalkeeper_stats (
    player_id integer NOT NULL,
    saves integer,
    penalties_saved integer,
    clearances_off_line integer,
    punches integer,
    high_claims integer,
    xgot_conceded numeric(6,2),
    goals_prevented numeric(6,2),
    CONSTRAINT goalkeeper_stats_saves_check CHECK ((saves >= 0))
);


--
-- Name: nationality; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.nationality (
    nationality_id integer NOT NULL,
    country_name character varying(100) NOT NULL
);


--
-- Name: nationality_nationality_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.nationality_nationality_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: nationality_nationality_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.nationality_nationality_id_seq OWNED BY public.nationality.nationality_id;


--
-- Name: player; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.player (
    player_id integer NOT NULL,
    player_name character varying(100) NOT NULL,
    "position" character(3) NOT NULL,
    club_id integer NOT NULL,
    nationality_id integer,
    CONSTRAINT player_position_check CHECK (("position" = ANY (ARRAY['GKP'::bpchar, 'DEF'::bpchar, 'MID'::bpchar, 'FWD'::bpchar])))
);


--
-- Name: player_player_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.player_player_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: player_player_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.player_player_id_seq OWNED BY public.player.player_id;


--
-- Name: player_stats; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.player_stats (
    player_id integer NOT NULL,
    appearances integer DEFAULT 0 NOT NULL,
    minutes integer DEFAULT 0 NOT NULL,
    goals integer DEFAULT 0 NOT NULL,
    assists integer DEFAULT 0 NOT NULL,
    shots integer,
    shots_on_target integer,
    big_chances_missed integer,
    hit_woodwork integer,
    offsides integer,
    touches integer,
    passes integer,
    successful_passes integer,
    crosses integer,
    successful_crosses integer,
    fthird_passes integer,
    successful_fthird_passes integer,
    through_balls integer,
    carries integer,
    progressive_carries integer,
    carries_ended_goal integer,
    carries_ended_assist integer,
    carries_ended_shot integer,
    carries_ended_chance integer,
    possession_won integer,
    dispossessed integer,
    clean_sheets integer,
    clearances integer,
    interceptions integer,
    blocks integer,
    tackles integer,
    ground_duels integer,
    gduels_won integer,
    aerial_duels integer,
    aduels_won integer,
    goals_conceded integer,
    own_goals integer,
    fouls integer,
    yellow_cards integer,
    red_cards integer,
    CONSTRAINT player_stats_appearances_check CHECK ((appearances >= 0)),
    CONSTRAINT player_stats_assists_check CHECK ((assists >= 0)),
    CONSTRAINT player_stats_check CHECK ((successful_passes <= passes)),
    CONSTRAINT player_stats_goals_check CHECK ((goals >= 0)),
    CONSTRAINT player_stats_minutes_check CHECK ((minutes >= 0)),
    CONSTRAINT player_stats_red_cards_check CHECK ((red_cards >= 0)),
    CONSTRAINT player_stats_shots_check CHECK ((shots >= 0)),
    CONSTRAINT player_stats_shots_on_target_check CHECK ((shots_on_target >= 0)),
    CONSTRAINT player_stats_yellow_cards_check CHECK ((yellow_cards >= 0))
);


--
-- Name: club club_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.club ALTER COLUMN club_id SET DEFAULT nextval('public.club_club_id_seq'::regclass);


--
-- Name: nationality nationality_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nationality ALTER COLUMN nationality_id SET DEFAULT nextval('public.nationality_nationality_id_seq'::regclass);


--
-- Name: player player_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.player ALTER COLUMN player_id SET DEFAULT nextval('public.player_player_id_seq'::regclass);


--
-- Data for Name: club; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.club VALUES (1, 'Bournemouth');
INSERT INTO public.club VALUES (2, 'Wolverhampton Wanderers');
INSERT INTO public.club VALUES (3, 'Manchester City');
INSERT INTO public.club VALUES (4, 'West Ham United');
INSERT INTO public.club VALUES (5, 'Newcastle United');
INSERT INTO public.club VALUES (6, 'Everton');
INSERT INTO public.club VALUES (7, 'Fulham');
INSERT INTO public.club VALUES (8, 'Brentford');
INSERT INTO public.club VALUES (9, 'Ipswich Town');
INSERT INTO public.club VALUES (10, 'Tottenham Hotspur');
INSERT INTO public.club VALUES (11, 'Manchester United');
INSERT INTO public.club VALUES (12, 'Nottingham Forest');
INSERT INTO public.club VALUES (13, 'Aston Villa');
INSERT INTO public.club VALUES (14, 'Brighton & Hove Albion');
INSERT INTO public.club VALUES (15, 'Crystal Palace');
INSERT INTO public.club VALUES (16, 'Arsenal');
INSERT INTO public.club VALUES (17, 'Southampton');
INSERT INTO public.club VALUES (18, 'Chelsea');
INSERT INTO public.club VALUES (19, 'Leicester City');
INSERT INTO public.club VALUES (20, 'Liverpool');


--
-- Data for Name: goalkeeper_stats; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.goalkeeper_stats VALUES (14, 54, 0, 0, 5, 13, 30.00, 5.40);
INSERT INTO public.goalkeeper_stats VALUES (34, 0, 0, 0, 0, 0, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (52, 122, 2, 0, 22, 31, 50.00, 6.00);
INSERT INTO public.goalkeeper_stats VALUES (65, 68, 0, 0, 19, 30, 38.00, 2.60);
INSERT INTO public.goalkeeper_stats VALUES (73, 27, 1, 0, 2, 6, 12.00, 1.90);
INSERT INTO public.goalkeeper_stats VALUES (78, 29, 0, 0, 0, 4, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (125, 3, 0, 0, 2, 2, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (140, 90, 1, 0, 0, 22, 45.00, 1.50);
INSERT INTO public.goalkeeper_stats VALUES (156, 28, 0, 0, 0, 10, 15.00, 0.50);
INSERT INTO public.goalkeeper_stats VALUES (161, 82, 0, 0, 0, 15, 36.00, -2.20);
INSERT INTO public.goalkeeper_stats VALUES (164, 29, 0, 0, 2, 10, 13.00, 2.90);
INSERT INTO public.goalkeeper_stats VALUES (168, 95, 1, 0, 0, 47, 36.00, 2.10);
INSERT INTO public.goalkeeper_stats VALUES (178, 69, 0, 0, 0, 39, 32.00, -0.10);
INSERT INTO public.goalkeeper_stats VALUES (205, 71, 2, 0, 0, 32, 44.00, -2.20);
INSERT INTO public.goalkeeper_stats VALUES (221, 2, 0, 0, 0, 5, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (226, 91, 0, 0, 0, 27, 52.00, -4.20);
INSERT INTO public.goalkeeper_stats VALUES (234, 23, 0, 0, 2, 8, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (264, 50, 0, 0, 0, 10, 23.00, 3.90);
INSERT INTO public.goalkeeper_stats VALUES (268, 20, 0, 0, 4, 1, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (274, 0, 0, 0, 0, 0, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (275, 88, 1, 0, 21, 39, 35.00, 2.20);
INSERT INTO public.goalkeeper_stats VALUES (293, 8, 0, 0, 2, 0, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (295, 4, 0, 0, 0, 0, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (307, 100, 1, 0, 3, 56, 46.00, 1.20);
INSERT INTO public.goalkeeper_stats VALUES (319, 13, 0, 0, 2, 2, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (328, 125, 2, 0, 0, 25, 66.00, 0.10);
INSERT INTO public.goalkeeper_stats VALUES (332, 153, 0, 0, 20, 46, 53.00, 0.50);
INSERT INTO public.goalkeeper_stats VALUES (333, 24, 0, 0, 2, 8, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (339, 1, 0, 0, 1, 0, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (346, 110, 1, 0, 21, 23, 49.00, -2.70);
INSERT INTO public.goalkeeper_stats VALUES (350, 20, 0, 0, 0, 2, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (351, 8, 0, 0, 5, 4, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (369, 3, 0, 0, 1, 2, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (372, 0, 0, 0, 0, 0, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (376, 103, 1, 0, 20, 26, 57.00, 2.50);
INSERT INTO public.goalkeeper_stats VALUES (386, 120, 0, 0, 28, 19, 50.00, 4.30);
INSERT INTO public.goalkeeper_stats VALUES (387, 97, 0, 0, 21, 22, 41.00, 2.10);
INSERT INTO public.goalkeeper_stats VALUES (390, 11, 0, 0, 2, 2, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (423, 33, 0, 0, 3, 6, 17.00, 1.20);
INSERT INTO public.goalkeeper_stats VALUES (433, 78, 0, 0, 18, 11, 31.00, 4.00);
INSERT INTO public.goalkeeper_stats VALUES (437, 8, 0, 0, 1, 3, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (447, 24, 0, 0, 6, 10, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (464, 20, 0, 0, 2, 12, 0.00, 0.00);
INSERT INTO public.goalkeeper_stats VALUES (495, 104, 1, 0, 18, 30, 53.00, 5.10);
INSERT INTO public.goalkeeper_stats VALUES (551, 86, 0, 0, 8, 53, 36.00, 2.10);


--
-- Data for Name: nationality; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.nationality VALUES (1, 'Bangladesh');
INSERT INTO public.nationality VALUES (2, 'Cameroon');
INSERT INTO public.nationality VALUES (3, 'Czech Republic');
INSERT INTO public.nationality VALUES (4, 'Sweden');
INSERT INTO public.nationality VALUES (5, 'Ireland');
INSERT INTO public.nationality VALUES (6, 'Uzbekistan');
INSERT INTO public.nationality VALUES (7, 'Portugal');
INSERT INTO public.nationality VALUES (8, 'Colombia');
INSERT INTO public.nationality VALUES (9, 'Albania');
INSERT INTO public.nationality VALUES (10, 'Wales');
INSERT INTO public.nationality VALUES (11, 'Ukraine');
INSERT INTO public.nationality VALUES (12, 'Turkiye');
INSERT INTO public.nationality VALUES (13, 'Northern Ireland');
INSERT INTO public.nationality VALUES (14, 'Algeria');
INSERT INTO public.nationality VALUES (15, 'France');
INSERT INTO public.nationality VALUES (16, 'Slovakia');
INSERT INTO public.nationality VALUES (17, 'Senegal');
INSERT INTO public.nationality VALUES (18, 'Ghana');
INSERT INTO public.nationality VALUES (19, 'Zambia');
INSERT INTO public.nationality VALUES (20, 'Iceland');
INSERT INTO public.nationality VALUES (21, 'United States');
INSERT INTO public.nationality VALUES (22, 'Nigeria');
INSERT INTO public.nationality VALUES (23, 'Zimbabwe');
INSERT INTO public.nationality VALUES (24, 'Scotland');
INSERT INTO public.nationality VALUES (25, 'Netherlands');
INSERT INTO public.nationality VALUES (26, 'Gabon');
INSERT INTO public.nationality VALUES (27, 'Paraguay');
INSERT INTO public.nationality VALUES (28, 'Australia');
INSERT INTO public.nationality VALUES (29, 'Serbia');
INSERT INTO public.nationality VALUES (30, 'Spain');
INSERT INTO public.nationality VALUES (31, 'Belgium');
INSERT INTO public.nationality VALUES (32, 'DR Congo');
INSERT INTO public.nationality VALUES (33, 'Burkina Faso');
INSERT INTO public.nationality VALUES (34, 'Cote D’Ivoire');
INSERT INTO public.nationality VALUES (35, 'Italy');
INSERT INTO public.nationality VALUES (36, 'Uruguay');
INSERT INTO public.nationality VALUES (37, 'Germany');
INSERT INTO public.nationality VALUES (38, 'Canada');
INSERT INTO public.nationality VALUES (39, 'South Korea');
INSERT INTO public.nationality VALUES (40, 'Argentina');
INSERT INTO public.nationality VALUES (41, 'England');
INSERT INTO public.nationality VALUES (42, 'Greece');
INSERT INTO public.nationality VALUES (43, 'Egypt');
INSERT INTO public.nationality VALUES (44, 'Chile');
INSERT INTO public.nationality VALUES (45, 'Gambia');
INSERT INTO public.nationality VALUES (46, 'Kosovo');
INSERT INTO public.nationality VALUES (47, 'Japan');
INSERT INTO public.nationality VALUES (48, 'Denmark');
INSERT INTO public.nationality VALUES (49, 'Jamaica');
INSERT INTO public.nationality VALUES (50, 'Iraq');
INSERT INTO public.nationality VALUES (51, 'Switzerland');
INSERT INTO public.nationality VALUES (52, 'New Zealand');
INSERT INTO public.nationality VALUES (53, 'Ecuador');
INSERT INTO public.nationality VALUES (54, 'Hungary');
INSERT INTO public.nationality VALUES (55, 'Norway');
INSERT INTO public.nationality VALUES (56, 'Romania');
INSERT INTO public.nationality VALUES (57, 'Brazil');
INSERT INTO public.nationality VALUES (58, 'Austria');
INSERT INTO public.nationality VALUES (59, 'Guinea-Bissau');
INSERT INTO public.nationality VALUES (60, 'Croatia');
INSERT INTO public.nationality VALUES (61, 'Mali');
INSERT INTO public.nationality VALUES (62, 'Morocco');
INSERT INTO public.nationality VALUES (63, 'Mexico');
INSERT INTO public.nationality VALUES (64, 'Poland');


--
-- Data for Name: player; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.player VALUES (1, 'Boubacar Traoré', 'MID', 2, 61);
INSERT INTO public.player VALUES (2, 'Matheus França', 'MID', 15, 57);
INSERT INTO public.player VALUES (3, 'James Hill', 'DEF', 1, 41);
INSERT INTO public.player VALUES (4, 'Cameron Burgess', 'DEF', 9, 28);
INSERT INTO public.player VALUES (5, 'Joël Veltman', 'DEF', 14, 25);
INSERT INTO public.player VALUES (6, 'Nathan Broadhead', 'MID', 9, 10);
INSERT INTO public.player VALUES (7, 'Ross Stewart', 'FWD', 17, 24);
INSERT INTO public.player VALUES (8, 'Mikkel Damsgaard', 'MID', 8, 48);
INSERT INTO public.player VALUES (9, 'James Ward-Prowse', 'MID', 4, 41);
INSERT INTO public.player VALUES (10, 'Mateus Fernandes', 'MID', 17, 7);
INSERT INTO public.player VALUES (11, 'Craig Dawson', 'DEF', 2, 41);
INSERT INTO public.player VALUES (12, 'Darwin Núñez', 'FWD', 20, 36);
INSERT INTO public.player VALUES (13, 'Gabriel Jesus', 'FWD', 16, 57);
INSERT INTO public.player VALUES (14, 'Ederson', 'GKP', 3, 57);
INSERT INTO public.player VALUES (15, 'Kyle Walker-Peters', 'DEF', 17, 41);
INSERT INTO public.player VALUES (16, 'Lucas Bergvall', 'MID', 10, 4);
INSERT INTO public.player VALUES (17, 'Alfie Pond', 'DEF', 2, 41);
INSERT INTO public.player VALUES (18, 'Max Aarons', 'DEF', 1, 41);
INSERT INTO public.player VALUES (19, 'Wilfred Ndidi', 'MID', 19, 22);
INSERT INTO public.player VALUES (20, 'Yoane Wissa', 'FWD', 8, 32);
INSERT INTO public.player VALUES (21, 'Ollie Scarles', 'DEF', 4, 41);
INSERT INTO public.player VALUES (22, 'Lewis Cook', 'MID', 1, 41);
INSERT INTO public.player VALUES (23, 'Yerson Mosquera', 'DEF', 2, 8);
INSERT INTO public.player VALUES (24, 'William Saliba', 'DEF', 16, 15);
INSERT INTO public.player VALUES (25, 'Gonçalo Guedes', 'MID', 2, 7);
INSERT INTO public.player VALUES (26, 'Matt O''Riley', 'MID', 14, 48);
INSERT INTO public.player VALUES (27, 'Ian Maatsen', 'DEF', 13, 25);
INSERT INTO public.player VALUES (28, 'Tim Iroegbunam', 'MID', 6, 41);
INSERT INTO public.player VALUES (29, 'André', 'MID', 2, 57);
INSERT INTO public.player VALUES (30, 'Marc Cucurella', 'DEF', 18, 30);
INSERT INTO public.player VALUES (31, 'Ross Barkley', 'MID', 13, 41);
INSERT INTO public.player VALUES (32, 'Maximilian Kilman', 'DEF', 4, 41);
INSERT INTO public.player VALUES (33, 'Kaelan Casey', 'DEF', 4, 41);
INSERT INTO public.player VALUES (34, 'Emerson', 'GKP', 4, 35);
INSERT INTO public.player VALUES (35, 'Harry Maguire', 'DEF', 11, 41);
INSERT INTO public.player VALUES (36, 'David Brooks', 'MID', 1, 10);
INSERT INTO public.player VALUES (37, 'Tyler Fredricson', 'DEF', 11, 41);
INSERT INTO public.player VALUES (38, 'Harry Clarke', 'DEF', 9, 41);
INSERT INTO public.player VALUES (39, 'Kevin Schade', 'MID', 8, 37);
INSERT INTO public.player VALUES (40, 'Cheick Doucouré', 'MID', 15, 61);
INSERT INTO public.player VALUES (41, 'Kevin De Bruyne', 'MID', 3, 31);
INSERT INTO public.player VALUES (42, 'Emil Krafth', 'DEF', 5, 4);
INSERT INTO public.player VALUES (43, 'Bernardo Silva', 'MID', 3, 7);
INSERT INTO public.player VALUES (44, 'Nélson Semedo', 'DEF', 2, 7);
INSERT INTO public.player VALUES (45, 'Fabian Schär', 'DEF', 5, 51);
INSERT INTO public.player VALUES (46, 'Milos Kerkez', 'DEF', 1, 54);
INSERT INTO public.player VALUES (47, 'Boubakary Soumaré', 'MID', 19, 15);
INSERT INTO public.player VALUES (48, 'Abdul Fatawu', 'MID', 19, 18);
INSERT INTO public.player VALUES (49, 'Antony', 'DEF', 11, 57);
INSERT INTO public.player VALUES (50, 'Jack Hinshelwood', 'MID', 14, 41);
INSERT INTO public.player VALUES (51, 'Radu Dragusin', 'DEF', 10, 56);
INSERT INTO public.player VALUES (52, 'Jordan Pickford', 'GKP', 6, 41);
INSERT INTO public.player VALUES (53, 'Wesley Fofana', 'DEF', 18, 15);
INSERT INTO public.player VALUES (54, 'Mario Lemina', 'MID', 2, 26);
INSERT INTO public.player VALUES (55, 'Tino Livramento', 'DEF', 5, 41);
INSERT INTO public.player VALUES (56, 'Mathis Amougou', 'MID', 18, 15);
INSERT INTO public.player VALUES (57, 'Marcus Rashford', 'MID', 13, 41);
INSERT INTO public.player VALUES (58, 'Jacob Murphy', 'MID', 5, 41);
INSERT INTO public.player VALUES (59, 'Yankuba Minteh', 'MID', 14, 45);
INSERT INTO public.player VALUES (60, 'Lewis Miley', 'MID', 5, 41);
INSERT INTO public.player VALUES (61, 'Pape Sarr', 'MID', 10, 17);
INSERT INTO public.player VALUES (62, 'Morato', 'DEF', 12, 57);
INSERT INTO public.player VALUES (63, 'Eddie Nketiah', 'FWD', 15, 41);
INSERT INTO public.player VALUES (64, 'Andy Irving', 'MID', 4, 24);
INSERT INTO public.player VALUES (65, 'Guglielmo Vicario', 'GKP', 10, 35);
INSERT INTO public.player VALUES (66, 'Benoît Badiashile', 'DEF', 18, 15);
INSERT INTO public.player VALUES (67, 'Leandro Trossard', 'MID', 16, 31);
INSERT INTO public.player VALUES (68, 'Ryan Christie', 'MID', 1, 24);
INSERT INTO public.player VALUES (69, 'Kristoffer Ajer', 'DEF', 8, 55);
INSERT INTO public.player VALUES (70, 'Santiago Bueno', 'DEF', 2, 36);
INSERT INTO public.player VALUES (71, 'Chadi Riad', 'DEF', 15, 62);
INSERT INTO public.player VALUES (72, 'Mathys Tel', 'FWD', 10, 15);
INSERT INTO public.player VALUES (73, 'Caoimhín Kelleher', 'GKP', 20, 5);
INSERT INTO public.player VALUES (74, 'Kostas Tsimikas', 'DEF', 20, 42);
INSERT INTO public.player VALUES (75, 'Dejan Kulusevski', 'MID', 10, 4);
INSERT INTO public.player VALUES (76, 'James Justin', 'DEF', 19, 41);
INSERT INTO public.player VALUES (77, 'Timothy Castagne', 'DEF', 7, 31);
INSERT INTO public.player VALUES (78, 'Fraser Forster', 'GKP', 10, 41);
INSERT INTO public.player VALUES (79, 'Raheem Sterling', 'MID', 16, 41);
INSERT INTO public.player VALUES (80, 'Casemiro', 'MID', 11, 57);
INSERT INTO public.player VALUES (81, 'Alex Palmer', 'MID', 9, 41);
INSERT INTO public.player VALUES (82, 'Moisés Caicedo', 'MID', 18, 53);
INSERT INTO public.player VALUES (83, 'Jørgen Strand Larsen', 'FWD', 2, 55);
INSERT INTO public.player VALUES (84, 'Jota Silva', 'FWD', 12, 7);
INSERT INTO public.player VALUES (85, 'Bilal El Khannouss', 'MID', 19, 62);
INSERT INTO public.player VALUES (86, 'Rasmus Højlund', 'FWD', 11, 48);
INSERT INTO public.player VALUES (87, 'Jadon Sancho', 'MID', 18, 41);
INSERT INTO public.player VALUES (88, 'Vladimír Coufal', 'DEF', 4, 3);
INSERT INTO public.player VALUES (89, 'Djed Spence', 'DEF', 10, 41);
INSERT INTO public.player VALUES (90, 'Aaron Wan-Bissaka', 'DEF', 4, 41);
INSERT INTO public.player VALUES (91, 'Vitor Reis', 'DEF', 3, 57);
INSERT INTO public.player VALUES (92, 'Tyrone Mings', 'DEF', 13, 41);
INSERT INTO public.player VALUES (93, 'Adam Webster', 'DEF', 14, 41);
INSERT INTO public.player VALUES (94, 'Luis Sinisterra', 'MID', 1, 8);
INSERT INTO public.player VALUES (95, 'Odsonne Édouard', 'FWD', 19, 15);
INSERT INTO public.player VALUES (96, 'Ilkay Gündogan', 'MID', 3, 37);
INSERT INTO public.player VALUES (97, 'Gustavo Nunes', 'FWD', 8, 57);
INSERT INTO public.player VALUES (98, 'Omar Marmoush', 'FWD', 3, 43);
INSERT INTO public.player VALUES (99, 'Kosta Nedeljkovic', 'DEF', 13, 29);
INSERT INTO public.player VALUES (100, 'Joachim Kayi-Sanda', 'DEF', 17, 15);
INSERT INTO public.player VALUES (101, 'Enzo Fernández', 'MID', 18, 40);
INSERT INTO public.player VALUES (102, 'Manuel Akanji', 'DEF', 3, 51);
INSERT INTO public.player VALUES (103, 'Daniel Muñoz', 'DEF', 15, 8);
INSERT INTO public.player VALUES (104, 'Daniel Jebbison', 'FWD', 1, 38);
INSERT INTO public.player VALUES (105, 'Kyle Walker', 'DEF', 3, 41);
INSERT INTO public.player VALUES (106, 'Jeremy Sarmiento', 'MID', 14, 53);
INSERT INTO public.player VALUES (107, 'Frank Onyeka', 'MID', 8, 22);
INSERT INTO public.player VALUES (108, 'Ethan Pinnock', 'DEF', 8, 49);
INSERT INTO public.player VALUES (109, 'Michael Kayode', 'DEF', 8, 35);
INSERT INTO public.player VALUES (110, 'Jérémy Doku', 'MID', 3, 31);
INSERT INTO public.player VALUES (111, 'Orel Mangala', 'MID', 6, 31);
INSERT INTO public.player VALUES (112, 'Taylor Harwood-Bellis', 'DEF', 17, 41);
INSERT INTO public.player VALUES (113, 'Bruno Guimarães', 'MID', 5, 57);
INSERT INTO public.player VALUES (114, 'Eberechi Eze', 'MID', 15, 41);
INSERT INTO public.player VALUES (115, 'Will Alves', 'FWD', 19, 41);
INSERT INTO public.player VALUES (116, 'Levi Colwill', 'DEF', 18, 41);
INSERT INTO public.player VALUES (117, 'Evan Ferguson', 'FWD', 4, 5);
INSERT INTO public.player VALUES (118, 'Dwight McNeil', 'MID', 6, 41);
INSERT INTO public.player VALUES (119, 'Rodrigo Gomes', 'MID', 2, 7);
INSERT INTO public.player VALUES (120, 'Álex Moreno', 'DEF', 12, 30);
INSERT INTO public.player VALUES (121, 'Savinho', 'FWD', 3, 57);
INSERT INTO public.player VALUES (122, 'Brajan Gruda', 'MID', 14, 37);
INSERT INTO public.player VALUES (123, 'Issa Diop', 'DEF', 7, 15);
INSERT INTO public.player VALUES (124, 'Marc Guiu', 'DEF', 18, 30);
INSERT INTO public.player VALUES (125, 'Jason Steele', 'GKP', 14, 41);
INSERT INTO public.player VALUES (126, 'Harry Toffolo', 'DEF', 12, 41);
INSERT INTO public.player VALUES (127, 'Leny Yoro', 'DEF', 11, 15);
INSERT INTO public.player VALUES (128, 'Mohamed Salah', 'MID', 20, 43);
INSERT INTO public.player VALUES (129, 'Patson Daka', 'FWD', 19, 19);
INSERT INTO public.player VALUES (130, 'Edson Álvarez', 'MID', 4, 63);
INSERT INTO public.player VALUES (131, 'Tyler Dibling', 'FWD', 17, 41);
INSERT INTO public.player VALUES (132, 'Jahmai Simpson-Pusey', 'DEF', 3, 41);
INSERT INTO public.player VALUES (133, 'Vitaly Janelt', 'MID', 8, 37);
INSERT INTO public.player VALUES (134, 'Luke Woolfenden', 'DEF', 9, 41);
INSERT INTO public.player VALUES (135, 'Jakub Kiwior', 'DEF', 16, 64);
INSERT INTO public.player VALUES (136, 'Phil Foden', 'MID', 3, 41);
INSERT INTO public.player VALUES (137, 'Georginio Rutter', 'MID', 14, 15);
INSERT INTO public.player VALUES (138, 'Kaoru Mitoma', 'FWD', 14, 47);
INSERT INTO public.player VALUES (139, 'Anthony Elanga', 'MID', 12, 4);
INSERT INTO public.player VALUES (140, 'André Onana', 'GKP', 11, 2);
INSERT INTO public.player VALUES (141, 'Luke Thomas', 'DEF', 19, 41);
INSERT INTO public.player VALUES (142, 'Guido Rodríguez', 'MID', 4, 40);
INSERT INTO public.player VALUES (143, 'Caleb Okoli', 'DEF', 19, 35);
INSERT INTO public.player VALUES (144, 'Cole Palmer', 'MID', 18, 41);
INSERT INTO public.player VALUES (145, 'Kalvin Phillips', 'MID', 9, 41);
INSERT INTO public.player VALUES (146, 'Welington', 'DEF', 17, 57);
INSERT INTO public.player VALUES (147, 'Ryan Fraser', 'MID', 17, 24);
INSERT INTO public.player VALUES (148, 'Ismaïla Sarr', 'MID', 15, 17);
INSERT INTO public.player VALUES (149, 'Dango Ouattara', 'MID', 1, 33);
INSERT INTO public.player VALUES (150, 'Mikey Moore', 'FWD', 10, 41);
INSERT INTO public.player VALUES (151, 'Jay Robinson', 'MID', 17, 41);
INSERT INTO public.player VALUES (152, 'Tyrick Mitchell', 'DEF', 15, 41);
INSERT INTO public.player VALUES (153, 'Yunus Konak', 'MID', 8, 12);
INSERT INTO public.player VALUES (154, 'Sam Szmodics', 'FWD', 9, 5);
INSERT INTO public.player VALUES (155, 'Emiliano Buendía', 'MID', 13, 40);
INSERT INTO public.player VALUES (156, 'Jakub Stolarczyk', 'GKP', 19, 64);
INSERT INTO public.player VALUES (157, 'Thomas Partey', 'MID', 16, 18);
INSERT INTO public.player VALUES (158, 'Pedro Porro', 'DEF', 10, 30);
INSERT INTO public.player VALUES (159, 'Kiernan Dewsbury-Hall', 'MID', 18, 41);
INSERT INTO public.player VALUES (160, 'Joachim Andersen', 'DEF', 7, 48);
INSERT INTO public.player VALUES (161, 'Alphonse Areola', 'GKP', 4, 15);
INSERT INTO public.player VALUES (162, 'Charlie Taylor', 'DEF', 17, 41);
INSERT INTO public.player VALUES (163, 'Mason Mount', 'MID', 11, 41);
INSERT INTO public.player VALUES (164, 'Martin Dúbravka', 'GKP', 5, 16);
INSERT INTO public.player VALUES (165, 'Taiwo Awoniyi', 'FWD', 12, 22);
INSERT INTO public.player VALUES (166, 'Luke Shaw', 'DEF', 11, 41);
INSERT INTO public.player VALUES (167, 'Nico González', 'MID', 3, 30);
INSERT INTO public.player VALUES (168, 'Robert Sánchez', 'GKP', 18, 30);
INSERT INTO public.player VALUES (169, 'Kenny Tete', 'DEF', 7, 25);
INSERT INTO public.player VALUES (170, 'Manuel Ugarte', 'MID', 11, 36);
INSERT INTO public.player VALUES (171, 'Adam Wharton', 'MID', 15, 41);
INSERT INTO public.player VALUES (172, 'Destiny Udogie', 'DEF', 10, 35);
INSERT INTO public.player VALUES (173, 'João Félix', 'FWD', 18, 7);
INSERT INTO public.player VALUES (174, 'Brennan Johnson', 'MID', 10, 10);
INSERT INTO public.player VALUES (175, 'Jhon Durán', 'FWD', 13, 8);
INSERT INTO public.player VALUES (176, 'Noni Madueke', 'MID', 18, 41);
INSERT INTO public.player VALUES (177, 'Harvey Elliott', 'MID', 20, 41);
INSERT INTO public.player VALUES (178, 'Arijanet Muric', 'GKP', 9, 46);
INSERT INTO public.player VALUES (179, 'Carlos Forbs', 'MID', 2, 7);
INSERT INTO public.player VALUES (180, 'Josko Gvardiol', 'DEF', 3, 60);
INSERT INTO public.player VALUES (181, 'Facundo Buonanotte', 'MID', 19, 40);
INSERT INTO public.player VALUES (182, 'Axel Tuanzebe', 'DEF', 9, 32);
INSERT INTO public.player VALUES (183, 'Ben Mee', 'DEF', 8, 41);
INSERT INTO public.player VALUES (184, 'Nico O''Reilly', 'DEF', 3, 41);
INSERT INTO public.player VALUES (185, 'Billy Gilmour', 'MID', 14, 24);
INSERT INTO public.player VALUES (186, 'Pervis Estupiñán', 'DEF', 14, 53);
INSERT INTO public.player VALUES (187, 'Declan Rice', 'MID', 16, 41);
INSERT INTO public.player VALUES (188, 'George Hirst', 'FWD', 9, 24);
INSERT INTO public.player VALUES (189, 'Pablo Sarabia', 'MID', 2, 30);
INSERT INTO public.player VALUES (190, 'Conor Chaplin', 'MID', 9, 41);
INSERT INTO public.player VALUES (191, 'Jack Grealish', 'MID', 3, 41);
INSERT INTO public.player VALUES (192, 'Jan Paul van Hecke', 'DEF', 14, 25);
INSERT INTO public.player VALUES (193, 'Archie Gray', 'MID', 10, 41);
INSERT INTO public.player VALUES (194, 'Mykhailo Mudryk', 'MID', 18, 11);
INSERT INTO public.player VALUES (195, 'Ben Godfrey', 'DEF', 9, 41);
INSERT INTO public.player VALUES (196, 'Romain Esse', 'MID', 15, 41);
INSERT INTO public.player VALUES (197, 'Andrés García', 'DEF', 13, 30);
INSERT INTO public.player VALUES (198, 'Matt Targett', 'DEF', 5, 41);
INSERT INTO public.player VALUES (199, 'Tommy Doyle', 'MID', 2, 41);
INSERT INTO public.player VALUES (200, 'Will Lankshear', 'FWD', 10, 41);
INSERT INTO public.player VALUES (201, 'Ryan Manning', 'DEF', 17, 5);
INSERT INTO public.player VALUES (202, 'Gabriel Magalhães', 'DEF', 16, 57);
INSERT INTO public.player VALUES (203, 'Tyler Adams', 'MID', 1, 21);
INSERT INTO public.player VALUES (204, 'Woyo Coulibaly', 'DEF', 19, 15);
INSERT INTO public.player VALUES (205, 'José Sá', 'GKP', 2, 7);
INSERT INTO public.player VALUES (206, 'Hwang Hee-Chan', 'MID', 2, 39);
INSERT INTO public.player VALUES (207, 'Mohammed Kudus', 'MID', 4, 18);
INSERT INTO public.player VALUES (208, 'Julián Araujo', 'DEF', 1, 63);
INSERT INTO public.player VALUES (209, 'Jonny Evans', 'DEF', 11, 13);
INSERT INTO public.player VALUES (210, 'Michael Golding', 'MID', 19, 41);
INSERT INTO public.player VALUES (211, 'William Osula', 'FWD', 5, 48);
INSERT INTO public.player VALUES (212, 'Youssef Chermiti', 'FWD', 6, 7);
INSERT INTO public.player VALUES (213, 'Shumaira Mheuka', 'FWD', 18, 41);
INSERT INTO public.player VALUES (214, 'Jarrad Branthwaite', 'DEF', 6, 41);
INSERT INTO public.player VALUES (215, 'João Pedro', 'FWD', 14, 57);
INSERT INTO public.player VALUES (216, 'Joshua Zirkzee', 'FWD', 11, 25);
INSERT INTO public.player VALUES (217, 'Kieran Trippier', 'DEF', 5, 41);
INSERT INTO public.player VALUES (218, 'Conor Coady', 'DEF', 19, 41);
INSERT INTO public.player VALUES (219, 'Antonee Robinson', 'DEF', 7, 21);
INSERT INTO public.player VALUES (220, 'Christian Nørgaard', 'MID', 8, 48);
INSERT INTO public.player VALUES (221, 'Brandon Austin', 'GKP', 10, 41);
INSERT INTO public.player VALUES (222, 'James Bree', 'DEF', 17, 41);
INSERT INTO public.player VALUES (223, 'Jacob Greaves', 'DEF', 9, 41);
INSERT INTO public.player VALUES (224, 'Ryan Sessegnon', 'DEF', 7, 41);
INSERT INTO public.player VALUES (225, 'Kasey McAteer', 'MID', 19, 5);
INSERT INTO public.player VALUES (226, 'Bart Verbruggen', 'GKP', 14, 25);
INSERT INTO public.player VALUES (227, 'Adam Armstrong', 'FWD', 6, 41);
INSERT INTO public.player VALUES (228, 'Reiss Nelson', 'MID', 7, 41);
INSERT INTO public.player VALUES (229, 'Sasa Lukic', 'MID', 7, 29);
INSERT INTO public.player VALUES (230, 'James Milner', 'MID', 14, 41);
INSERT INTO public.player VALUES (231, 'Justin Kluivert', 'MID', 1, 25);
INSERT INTO public.player VALUES (232, 'Miguel Almirón', 'MID', 5, 27);
INSERT INTO public.player VALUES (233, 'Will Hughes', 'MID', 15, 41);
INSERT INTO public.player VALUES (234, 'Sam Johnstone', 'GKP', 2, 41);
INSERT INTO public.player VALUES (235, 'Leif Davis', 'DEF', 9, 41);
INSERT INTO public.player VALUES (236, 'Cody Gakpo', 'FWD', 20, 25);
INSERT INTO public.player VALUES (237, 'Yehor Yarmoliuk', 'MID', 8, 11);
INSERT INTO public.player VALUES (238, 'Lewis Hall', 'DEF', 5, 41);
INSERT INTO public.player VALUES (239, 'Lewis Orford', 'MID', 4, 41);
INSERT INTO public.player VALUES (240, 'Antoine Semenyo', 'MID', 1, 18);
INSERT INTO public.player VALUES (241, 'Sepp van den Berg', 'DEF', 8, 25);
INSERT INTO public.player VALUES (242, 'Ola Aina', 'DEF', 12, 22);
INSERT INTO public.player VALUES (243, 'Michael Keane', 'DEF', 6, 41);
INSERT INTO public.player VALUES (244, 'Andy Robertson', 'DEF', 20, 24);
INSERT INTO public.player VALUES (245, 'Armel Bella-Kotchap', 'DEF', 17, 37);
INSERT INTO public.player VALUES (246, 'Abdukodir Khusanov', 'DEF', 3, 6);
INSERT INTO public.player VALUES (247, 'Ethan Nwaneri', 'MID', 16, 41);
INSERT INTO public.player VALUES (248, 'Caleb Kporha', 'DEF', 15, 41);
INSERT INTO public.player VALUES (249, 'Gabriel Martinelli', 'MID', 16, 57);
INSERT INTO public.player VALUES (250, 'Toti Gomes', 'DEF', 2, 7);
INSERT INTO public.player VALUES (251, 'Victor Kristiansen', 'DEF', 19, 48);
INSERT INTO public.player VALUES (252, 'Lewis Dunk', 'DEF', 14, 41);
INSERT INTO public.player VALUES (253, 'Ryan Gravenberch', 'MID', 20, 25);
INSERT INTO public.player VALUES (254, 'Daichi Kamada', 'MID', 15, 47);
INSERT INTO public.player VALUES (255, 'Nasser Djiga', 'DEF', 2, 33);
INSERT INTO public.player VALUES (256, 'Divin Mubama', 'FWD', 3, 41);
INSERT INTO public.player VALUES (257, 'Ollie Watkins', 'FWD', 13, 41);
INSERT INTO public.player VALUES (258, 'Chris Wood', 'FWD', 12, 52);
INSERT INTO public.player VALUES (259, 'Jesper Lindstrøm', 'MID', 6, 48);
INSERT INTO public.player VALUES (260, 'Keane Lewis-Potter', 'MID', 8, 41);
INSERT INTO public.player VALUES (261, 'Ronnie Edwards', 'DEF', 17, 41);
INSERT INTO public.player VALUES (262, 'Jack Taylor', 'MID', 9, 5);
INSERT INTO public.player VALUES (263, 'Will Smallbone', 'MID', 17, 5);
INSERT INTO public.player VALUES (264, 'Lukasz Fabianski', 'GKP', 4, 64);
INSERT INTO public.player VALUES (265, 'Axel Disasi', 'DEF', 13, 15);
INSERT INTO public.player VALUES (266, 'Nicolas Jackson', 'FWD', 18, 17);
INSERT INTO public.player VALUES (267, 'Kim Ji-Soo', 'DEF', 8, 39);
INSERT INTO public.player VALUES (268, 'Mark Travers', 'GKP', 1, 5);
INSERT INTO public.player VALUES (269, 'Mateus Mané', 'MID', 2, 41);
INSERT INTO public.player VALUES (270, 'Ryan Yates', 'MID', 12, 41);
INSERT INTO public.player VALUES (271, 'Jack Harrison', 'MID', 6, 41);
INSERT INTO public.player VALUES (272, 'Morgan Gibbs-White', 'MID', 12, 41);
INSERT INTO public.player VALUES (273, 'Noussair Mazraoui', 'DEF', 11, 62);
INSERT INTO public.player VALUES (274, 'Tom King', 'GKP', 2, 10);
INSERT INTO public.player VALUES (275, 'Nick Pope', 'GKP', 5, 41);
INSERT INTO public.player VALUES (276, 'George Edmundson', 'DEF', 9, 41);
INSERT INTO public.player VALUES (277, 'Raúl Jiménez', 'FWD', 7, 63);
INSERT INTO public.player VALUES (278, 'Sam Amo-Ameyaw', 'MID', 17, 41);
INSERT INTO public.player VALUES (279, 'Donyell Malen', 'FWD', 13, 25);
INSERT INTO public.player VALUES (280, 'Mads Roerslev', 'DEF', 8, 48);
INSERT INTO public.player VALUES (281, 'Dominik Szoboszlai', 'MID', 20, 54);
INSERT INTO public.player VALUES (282, 'Jens Cajuste', 'MID', 9, 4);
INSERT INTO public.player VALUES (283, 'Matheus Cunha', 'MID', 2, 57);
INSERT INTO public.player VALUES (284, 'Pedro Lima', 'DEF', 2, 57);
INSERT INTO public.player VALUES (285, 'João Gomes', 'DEF', 2, 57);
INSERT INTO public.player VALUES (286, 'Ben Chilwell', 'DEF', 15, 41);
INSERT INTO public.player VALUES (287, 'Tyrique George', 'FWD', 18, 41);
INSERT INTO public.player VALUES (288, 'Rodrigo Bentancur', 'MID', 10, 36);
INSERT INTO public.player VALUES (289, 'Erling Haaland', 'FWD', 3, 55);
INSERT INTO public.player VALUES (290, 'Elliot Anderson', 'MID', 12, 41);
INSERT INTO public.player VALUES (291, 'Aaron Cresswell', 'DEF', 4, 41);
INSERT INTO public.player VALUES (292, 'Jay Stansfield', 'FWD', 7, 41);
INSERT INTO public.player VALUES (293, 'Dan Bentley', 'GKP', 2, 41);
INSERT INTO public.player VALUES (294, 'Youri Tielemans', 'MID', 13, 31);
INSERT INTO public.player VALUES (295, 'Danny Ward', 'GKP', 19, 10);
INSERT INTO public.player VALUES (296, 'Christopher Nkunku', 'MID', 18, 15);
INSERT INTO public.player VALUES (297, 'Asher Agbinone', 'FWD', 15, 41);
INSERT INTO public.player VALUES (298, 'Wout Faes', 'DEF', 19, 31);
INSERT INTO public.player VALUES (299, 'Olabade Aluko', 'DEF', 19, 41);
INSERT INTO public.player VALUES (300, 'Son Heung-Min', 'MID', 10, 39);
INSERT INTO public.player VALUES (301, 'Nathan Aké', 'DEF', 3, 25);
INSERT INTO public.player VALUES (302, 'Mikel Merino', 'MID', 16, 30);
INSERT INTO public.player VALUES (303, 'Harry Amass', 'DEF', 11, 41);
INSERT INTO public.player VALUES (304, 'Harvey Barnes', 'MID', 5, 41);
INSERT INTO public.player VALUES (305, 'Wataru Endo', 'MID', 20, 47);
INSERT INTO public.player VALUES (306, 'Marcus Harness', 'MID', 9, 5);
INSERT INTO public.player VALUES (307, 'Emiliano Martínez', 'GKP', 13, 40);
INSERT INTO public.player VALUES (308, 'Luis Guilherme', 'MID', 4, 57);
INSERT INTO public.player VALUES (309, 'Ibrahim Sangaré', 'MID', 12, 34);
INSERT INTO public.player VALUES (310, 'Virgil van Dijk', 'DEF', 20, 25);
INSERT INTO public.player VALUES (311, 'Igor Thiago', 'FWD', 8, 57);
INSERT INTO public.player VALUES (312, 'James McAtee', 'MID', 3, 41);
INSERT INTO public.player VALUES (313, 'Bruno Fernandes', 'MID', 11, 7);
INSERT INTO public.player VALUES (314, 'Alex Scott', 'MID', 1, 41);
INSERT INTO public.player VALUES (315, 'Mason Holgate', 'DEF', 17, 49);
INSERT INTO public.player VALUES (316, 'Takehiro Tomiyasu', 'DEF', 16, 47);
INSERT INTO public.player VALUES (317, 'Crysencio Summerville', 'FWD', 4, 25);
INSERT INTO public.player VALUES (318, 'Jan Bednarek', 'DEF', 17, 64);
INSERT INTO public.player VALUES (319, 'Joe Lumley', 'GKP', 17, 41);
INSERT INTO public.player VALUES (320, 'Ryan Trevitt', 'MID', 8, 41);
INSERT INTO public.player VALUES (321, 'Christian Eriksen', 'MID', 11, 48);
INSERT INTO public.player VALUES (322, 'Claudio Echeverri', 'FWD', 3, 40);
INSERT INTO public.player VALUES (323, 'Ben Winterburn', 'MID', 1, 41);
INSERT INTO public.player VALUES (324, 'Rico Henry', 'DEF', 8, 41);
INSERT INTO public.player VALUES (325, 'Matty Cash', 'DEF', 13, 64);
INSERT INTO public.player VALUES (326, 'Oscar Bobb', 'MID', 3, 55);
INSERT INTO public.player VALUES (327, 'Niclas Füllkrug', 'FWD', 4, 37);
INSERT INTO public.player VALUES (328, 'Aaron Ramsdale', 'GKP', 17, 41);
INSERT INTO public.player VALUES (329, 'Alexis Mac Allister', 'MID', 20, 40);
INSERT INTO public.player VALUES (330, 'Emmanuel Agbadou', 'DEF', 2, 34);
INSERT INTO public.player VALUES (331, 'Joe Willock', 'MID', 5, 41);
INSERT INTO public.player VALUES (332, 'Mark Flekken', 'GKP', 8, 25);
INSERT INTO public.player VALUES (333, 'Alex McCarthy', 'GKP', 17, 41);
INSERT INTO public.player VALUES (334, 'Sven Botman', 'DEF', 5, 25);
INSERT INTO public.player VALUES (335, 'Diego Carlos', 'DEF', 13, 57);
INSERT INTO public.player VALUES (336, 'Jack Clarke', 'FWD', 9, 41);
INSERT INTO public.player VALUES (337, 'Micky van de Ven', 'DEF', 10, 25);
INSERT INTO public.player VALUES (338, 'Omari Hutchinson', 'MID', 9, 41);
INSERT INTO public.player VALUES (339, 'Vítezslav Jaros', 'GKP', 20, 3);
INSERT INTO public.player VALUES (340, 'Eric da Silva Moreira', 'MID', 12, 37);
INSERT INTO public.player VALUES (341, 'Idrissa Gueye', 'MID', 6, 17);
INSERT INTO public.player VALUES (342, 'Tariq Lamptey', 'DEF', 14, 18);
INSERT INTO public.player VALUES (343, 'Marshall Munetsi', 'MID', 2, 23);
INSERT INTO public.player VALUES (344, 'Matheus Nunes', 'MID', 3, 7);
INSERT INTO public.player VALUES (345, 'Illia Zabarnyi', 'DEF', 1, 11);
INSERT INTO public.player VALUES (346, 'Bernd Leno', 'GKP', 7, 37);
INSERT INTO public.player VALUES (347, 'Philip Billing', 'MID', 1, 48);
INSERT INTO public.player VALUES (348, 'Trevoh Chalobah', 'DEF', 18, 41);
INSERT INTO public.player VALUES (349, 'Harry Howell', 'MID', 14, 41);
INSERT INTO public.player VALUES (350, 'Filip Jørgensen', 'GKP', 18, 48);
INSERT INTO public.player VALUES (351, 'Altay Bayindir', 'GKP', 11, 12);
INSERT INTO public.player VALUES (352, 'Carlos Alcaraz', 'MID', 6, 40);
INSERT INTO public.player VALUES (353, 'Jake O''Brien', 'MID', 6, 5);
INSERT INTO public.player VALUES (354, 'Harrison Armstrong', 'MID', 6, 41);
INSERT INTO public.player VALUES (355, 'Michail Antonio', 'FWD', 4, 49);
INSERT INTO public.player VALUES (356, 'Neco Williams', 'DEF', 12, 10);
INSERT INTO public.player VALUES (357, 'Wilson Odobert', 'FWD', 10, 15);
INSERT INTO public.player VALUES (358, 'Ricardo Pereira', 'DEF', 19, 7);
INSERT INTO public.player VALUES (359, 'Lisandro Martínez', 'DEF', 11, 40);
INSERT INTO public.player VALUES (360, 'Joe Gomez', 'DEF', 20, 41);
INSERT INTO public.player VALUES (361, 'Konstantinos Mavropanos', 'DEF', 4, 42);
INSERT INTO public.player VALUES (362, 'Dean Huijsen', 'DEF', 1, 30);
INSERT INTO public.player VALUES (363, 'Cristian Romero', 'DEF', 10, 40);
INSERT INTO public.player VALUES (364, 'Jarell Quansah', 'DEF', 20, 41);
INSERT INTO public.player VALUES (365, 'Adama Traoré', 'MID', 7, 30);
INSERT INTO public.player VALUES (366, 'Mathias Jensen', 'MID', 8, 48);
INSERT INTO public.player VALUES (367, 'Timo Werner', 'MID', 10, 37);
INSERT INTO public.player VALUES (368, 'Armando Broja', 'FWD', 6, 9);
INSERT INTO public.player VALUES (369, 'Hákon Valdimarsson', 'GKP', 8, 20);
INSERT INTO public.player VALUES (370, 'Joe Aribo', 'MID', 17, 22);
INSERT INTO public.player VALUES (371, 'Jamie Vardy', 'FWD', 19, 41);
INSERT INTO public.player VALUES (372, 'Josh King', 'GKP', 7, 41);
INSERT INTO public.player VALUES (373, 'John McGinn', 'MID', 13, 24);
INSERT INTO public.player VALUES (374, 'Adam Lallana', 'MID', 17, 41);
INSERT INTO public.player VALUES (375, 'Stephy Mavididi', 'MID', 19, 41);
INSERT INTO public.player VALUES (376, 'Mads Hermansen', 'GKP', 19, 48);
INSERT INTO public.player VALUES (377, 'Justin Devenny', 'MID', 15, 13);
INSERT INTO public.player VALUES (378, 'Jorge Cuenca', 'DEF', 7, 30);
INSERT INTO public.player VALUES (379, 'Lloyd Kelly', 'DEF', 1, 41);
INSERT INTO public.player VALUES (380, 'Willian', 'FWD', 7, 57);
INSERT INTO public.player VALUES (381, 'Matt Doherty', 'DEF', 2, 5);
INSERT INTO public.player VALUES (382, 'Nikola Milenkovic', 'DEF', 12, 29);
INSERT INTO public.player VALUES (383, 'Lucas Paquetá', 'MID', 4, 57);
INSERT INTO public.player VALUES (384, 'Federico Chiesa', 'FWD', 20, 35);
INSERT INTO public.player VALUES (385, 'Ferdi Kadioglu', 'DEF', 14, 12);
INSERT INTO public.player VALUES (386, 'Matz Sels', 'GKP', 12, 31);
INSERT INTO public.player VALUES (387, 'Kepa', 'GKP', 1, 30);
INSERT INTO public.player VALUES (388, 'Rayan Aït-Nouri', 'DEF', 2, 14);
INSERT INTO public.player VALUES (389, 'Paris Maghoma', 'MID', 8, 41);
INSERT INTO public.player VALUES (390, 'Neto', 'GKP', 16, 57);
INSERT INTO public.player VALUES (391, 'Paul Onuachu', 'FWD', 17, 22);
INSERT INTO public.player VALUES (392, 'Amad Diallo', 'MID', 11, 34);
INSERT INTO public.player VALUES (393, 'Kieran Tierney', 'DEF', 16, 24);
INSERT INTO public.player VALUES (394, 'Diogo Dalot', 'DEF', 11, 7);
INSERT INTO public.player VALUES (395, 'Lesley Ugochukwu', 'MID', 17, 15);
INSERT INTO public.player VALUES (396, 'Curtis Jones', 'MID', 20, 41);
INSERT INTO public.player VALUES (397, 'Sander Berge', 'MID', 7, 55);
INSERT INTO public.player VALUES (398, 'Yasin Ayari', 'MID', 14, 4);
INSERT INTO public.player VALUES (399, 'Ibrahima Konaté', 'DEF', 20, 15);
INSERT INTO public.player VALUES (400, 'Carlos Vinícius', 'MID', 7, 57);
INSERT INTO public.player VALUES (401, 'Rúben Dias', 'DEF', 3, 7);
INSERT INTO public.player VALUES (402, 'Diogo Jota', 'FWD', 20, 7);
INSERT INTO public.player VALUES (403, 'Mats Wieffer', 'MID', 14, 25);
INSERT INTO public.player VALUES (404, 'Matthijs de Ligt', 'DEF', 11, 25);
INSERT INTO public.player VALUES (405, 'Dominic Calvert-Lewin', 'FWD', 6, 41);
INSERT INTO public.player VALUES (406, 'Scott McTominay', 'MID', 11, 24);
INSERT INTO public.player VALUES (407, 'Calvin Bassey', 'DEF', 7, 22);
INSERT INTO public.player VALUES (408, 'Kobbie Mainoo', 'MID', 11, 41);
INSERT INTO public.player VALUES (409, 'Beto', 'FWD', 6, 59);
INSERT INTO public.player VALUES (410, 'Jayden Danns', 'MID', 20, 41);
INSERT INTO public.player VALUES (411, 'Danny Welbeck', 'FWD', 14, 41);
INSERT INTO public.player VALUES (412, 'Jacob Ramsey', 'MID', 13, 41);
INSERT INTO public.player VALUES (413, 'Wes Burns', 'MID', 3, 10);
INSERT INTO public.player VALUES (414, 'Adam Smith', 'DEF', 1, 41);
INSERT INTO public.player VALUES (415, 'Toby Collyer', 'MID', 11, 41);
INSERT INTO public.player VALUES (416, 'Kevin Danso', 'DEF', 10, 58);
INSERT INTO public.player VALUES (417, 'Amadou Onana', 'MID', 13, 31);
INSERT INTO public.player VALUES (418, 'Pedro Neto', 'MID', 18, 7);
INSERT INTO public.player VALUES (419, 'Flynn Downes', 'MID', 17, 41);
INSERT INTO public.player VALUES (420, 'Cameron Archer', 'FWD', 17, 41);
INSERT INTO public.player VALUES (421, 'Iliman Ndiaye', 'FWD', 6, 17);
INSERT INTO public.player VALUES (422, 'Ben White', 'DEF', 16, 41);
INSERT INTO public.player VALUES (423, 'Stefan Ortega', 'GKP', 3, 37);
INSERT INTO public.player VALUES (424, 'Jaden Philogene', 'MID', 9, 41);
INSERT INTO public.player VALUES (425, 'Alex Iwobi', 'MID', 7, 22);
INSERT INTO public.player VALUES (426, 'Sam Morsy', 'MID', 9, 43);
INSERT INTO public.player VALUES (427, 'Jack Stephens', 'DEF', 17, 41);
INSERT INTO public.player VALUES (428, 'Patrick Dorgu', 'DEF', 11, 48);
INSERT INTO public.player VALUES (429, 'Tosin Adarabioyo', 'DEF', 18, 41);
INSERT INTO public.player VALUES (430, 'Rico Lewis', 'DEF', 3, 41);
INSERT INTO public.player VALUES (431, 'Morgan Rogers', 'MID', 13, 41);
INSERT INTO public.player VALUES (432, 'Kamaldeen Sulemana', 'MID', 17, 18);
INSERT INTO public.player VALUES (433, 'Alisson Becker', 'GKP', 20, 57);
INSERT INTO public.player VALUES (434, 'Dara O''Shea', 'DEF', 9, 5);
INSERT INTO public.player VALUES (435, 'Jefferson Lerma', 'MID', 15, 8);
INSERT INTO public.player VALUES (436, 'Ben Brereton', 'FWD', 17, 44);
INSERT INTO public.player VALUES (437, 'Robin Olsen', 'GKP', 13, 4);
INSERT INTO public.player VALUES (438, 'Ayden Heaven', 'DEF', 11, 41);
INSERT INTO public.player VALUES (439, 'Fábio Carvalho', 'FWD', 8, 7);
INSERT INTO public.player VALUES (440, 'Liam Delap', 'FWD', 9, 41);
INSERT INTO public.player VALUES (441, 'Julio Enciso', 'MID', 9, 27);
INSERT INTO public.player VALUES (442, 'Sandro Tonali', 'MID', 5, 35);
INSERT INTO public.player VALUES (443, 'Anthony Gordon', 'MID', 5, 41);
INSERT INTO public.player VALUES (444, 'Harry Wilson', 'MID', 7, 10);
INSERT INTO public.player VALUES (445, 'Rodrigo Muniz', 'FWD', 7, 57);
INSERT INTO public.player VALUES (446, 'John Stones', 'DEF', 3, 41);
INSERT INTO public.player VALUES (447, 'Antonín Kinsky', 'GKP', 10, 3);
INSERT INTO public.player VALUES (448, 'Emile Smith Rowe', 'MID', 7, 41);
INSERT INTO public.player VALUES (449, 'Callum Wilson', 'FWD', 5, 41);
INSERT INTO public.player VALUES (450, 'Jake Evans', 'FWD', 19, 41);
INSERT INTO public.player VALUES (451, 'Harrison Reed', 'MID', 7, 41);
INSERT INTO public.player VALUES (452, 'Pau Torres', 'DEF', 13, 30);
INSERT INTO public.player VALUES (453, 'Victor Lindelöf', 'DEF', 11, 4);
INSERT INTO public.player VALUES (454, 'Sean Longstaff', 'MID', 5, 41);
INSERT INTO public.player VALUES (455, 'Kai Havertz', 'FWD', 16, 37);
INSERT INTO public.player VALUES (456, 'Ashley Young', 'DEF', 6, 41);
INSERT INTO public.player VALUES (457, 'Joel Ward', 'DEF', 15, 41);
INSERT INTO public.player VALUES (458, 'Nathan Wood', 'DEF', 12, 41);
INSERT INTO public.player VALUES (459, 'Bryan Mbeumo', 'MID', 8, 2);
INSERT INTO public.player VALUES (460, 'Chiedozie Ogbene', 'FWD', 17, 5);
INSERT INTO public.player VALUES (461, 'Chris Richards', 'DEF', 15, 21);
INSERT INTO public.player VALUES (462, 'James Maddison', 'MID', 10, 41);
INSERT INTO public.player VALUES (463, 'Jean-Philippe Mateta', 'FWD', 15, 15);
INSERT INTO public.player VALUES (464, 'Christian Walton', 'GKP', 9, 41);
INSERT INTO public.player VALUES (465, 'Alejandro Garnacho', 'MID', 11, 40);
INSERT INTO public.player VALUES (466, 'Ali Al-Hamadi', 'FWD', 9, 50);
INSERT INTO public.player VALUES (467, 'Nathan Butler-Oyedeji', 'FWD', 16, 41);
INSERT INTO public.player VALUES (468, 'Sergio Reguilón', 'DEF', 10, 30);
INSERT INTO public.player VALUES (469, 'Leon Bailey', 'MID', 13, 49);
INSERT INTO public.player VALUES (470, 'Martial Godo', 'FWD', 7, 41);
INSERT INTO public.player VALUES (471, 'Callum Hudson-Odoi', 'MID', 12, 41);
INSERT INTO public.player VALUES (472, 'Oliver Skipp', 'MID', 19, 41);
INSERT INTO public.player VALUES (473, 'Solly March', 'MID', 14, 41);
INSERT INTO public.player VALUES (474, 'Trent Alexander-Arnold', 'DEF', 20, 41);
INSERT INTO public.player VALUES (475, 'Marcus Tavernier', 'MID', 1, 41);
INSERT INTO public.player VALUES (476, 'Julio Soler', 'DEF', 1, 40);
INSERT INTO public.player VALUES (477, 'Eiran Cashin', 'DEF', 14, 5);
INSERT INTO public.player VALUES (478, 'Ben Johnson', 'DEF', 9, 41);
INSERT INTO public.player VALUES (479, 'Jeffrey Schlupp', 'MID', 15, 18);
INSERT INTO public.player VALUES (480, 'Simon Adingra', 'MID', 14, 34);
INSERT INTO public.player VALUES (481, 'Marcos Senesi', 'DEF', 1, 40);
INSERT INTO public.player VALUES (482, 'Abdoulaye Doucouré', 'MID', 6, 61);
INSERT INTO public.player VALUES (483, 'Alfie Dorrington', 'DEF', 10, 41);
INSERT INTO public.player VALUES (484, 'Yukinari Sugawara', 'DEF', 17, 47);
INSERT INTO public.player VALUES (485, 'Jean-Clair Todibo', 'DEF', 4, 15);
INSERT INTO public.player VALUES (486, 'Maxence Lacroix', 'DEF', 15, 15);
INSERT INTO public.player VALUES (487, 'Lamare Bogarde', 'DEF', 13, 25);
INSERT INTO public.player VALUES (488, 'Roméo Lavia', 'MID', 18, 31);
INSERT INTO public.player VALUES (489, 'Harry Winks', 'MID', 19, 41);
INSERT INTO public.player VALUES (490, 'Séamus Coleman', 'DEF', 6, 5);
INSERT INTO public.player VALUES (491, 'Yves Bissouma', 'MID', 10, 61);
INSERT INTO public.player VALUES (492, 'Roman Dixon', 'DEF', 6, 41);
INSERT INTO public.player VALUES (493, 'Diego Gómez', 'MID', 14, 27);
INSERT INTO public.player VALUES (494, 'Conor Townsend', 'DEF', 9, 41);
INSERT INTO public.player VALUES (495, 'Dean Henderson', 'GKP', 15, 41);
INSERT INTO public.player VALUES (496, 'Oleksandr Zinchenko', 'DEF', 16, 11);
INSERT INTO public.player VALUES (497, 'Nathan Collins', 'DEF', 8, 5);
INSERT INTO public.player VALUES (498, 'Marco Asensio', 'DEF', 13, 30);
INSERT INTO public.player VALUES (499, 'Carlos Baleba', 'MID', 14, 2);
INSERT INTO public.player VALUES (500, 'Malo Gusto', 'DEF', 18, 15);
INSERT INTO public.player VALUES (501, 'Jayden Meghoma', 'DEF', 8, 41);
INSERT INTO public.player VALUES (502, 'Jordan Ayew', 'MID', 15, 18);
INSERT INTO public.player VALUES (503, 'Jorginho', 'MID', 16, 35);
INSERT INTO public.player VALUES (504, 'Dane Scarlett', 'FWD', 10, 41);
INSERT INTO public.player VALUES (505, 'Bobby De Cordova-Reid', 'MID', 19, 49);
INSERT INTO public.player VALUES (506, 'Nathan Patterson', 'DEF', 6, 24);
INSERT INTO public.player VALUES (507, 'James Garner', 'MID', 6, 41);
INSERT INTO public.player VALUES (508, 'Maxwel Cornet', 'MID', 4, 34);
INSERT INTO public.player VALUES (509, 'Carlos Soler', 'MID', 4, 30);
INSERT INTO public.player VALUES (510, 'Tomás Soucek', 'MID', 4, 3);
INSERT INTO public.player VALUES (511, 'Conor Bradley', 'DEF', 20, 13);
INSERT INTO public.player VALUES (512, 'Alexander Isak', 'FWD', 5, 4);
INSERT INTO public.player VALUES (513, 'Jannik Vestergaard', 'DEF', 19, 48);
INSERT INTO public.player VALUES (514, 'Riccardo Calafiori', 'DEF', 16, 35);
INSERT INTO public.player VALUES (515, 'Tom Cairney', 'MID', 7, 24);
INSERT INTO public.player VALUES (516, 'Dan Burn', 'DEF', 5, 41);
INSERT INTO public.player VALUES (517, 'Chido Obi', 'FWD', 11, 48);
INSERT INTO public.player VALUES (518, 'Rodri', 'MID', 3, 30);
INSERT INTO public.player VALUES (519, 'Nicolás Domínguez', 'MID', 12, 40);
INSERT INTO public.player VALUES (520, 'Nathaniel Clyne', 'DEF', 15, 41);
INSERT INTO public.player VALUES (521, 'Albert Grønbæk', 'FWD', 17, 48);
INSERT INTO public.player VALUES (522, 'Chiquinho', 'MID', 2, 7);
INSERT INTO public.player VALUES (523, 'Luis Díaz', 'MID', 20, 8);
INSERT INTO public.player VALUES (524, 'Murillo', 'DEF', 12, 57);
INSERT INTO public.player VALUES (525, 'Bukayo Saka', 'MID', 16, 41);
INSERT INTO public.player VALUES (526, 'Reece James', 'DEF', 18, 41);
INSERT INTO public.player VALUES (527, 'Enes Ünal', 'FWD', 1, 12);
INSERT INTO public.player VALUES (528, 'Marc Guéhi', 'DEF', 15, 41);
INSERT INTO public.player VALUES (529, 'Jean-Ricner Bellegarde', 'MID', 2, 15);
INSERT INTO public.player VALUES (530, 'Samuel Edozie', 'MID', 17, 41);
INSERT INTO public.player VALUES (531, 'Myles Lewis-Skelly', 'DEF', 16, 41);
INSERT INTO public.player VALUES (532, 'Danny Ings', 'FWD', 4, 41);
INSERT INTO public.player VALUES (533, 'Evanilson', 'FWD', 1, 57);
INSERT INTO public.player VALUES (534, 'Jarrod Bowen', 'MID', 4, 41);
INSERT INTO public.player VALUES (535, 'Vitalii Mykolenko', 'DEF', 6, 11);
INSERT INTO public.player VALUES (536, 'Mateo Kovacic', 'MID', 3, 60);
INSERT INTO public.player VALUES (537, 'Zain Silcott-Duberry', 'FWD', 1, 41);
INSERT INTO public.player VALUES (538, 'Daniel Podence', 'MID', 2, 7);
INSERT INTO public.player VALUES (539, 'Ramón Sosa', 'FWD', 12, 27);
INSERT INTO public.player VALUES (540, 'Josh Acheampong', 'DEF', 18, 41);
INSERT INTO public.player VALUES (541, 'Igor Julio', 'DEF', 14, 57);
INSERT INTO public.player VALUES (542, 'Dominic Solanke', 'FWD', 10, 41);
INSERT INTO public.player VALUES (543, 'Renato Veiga', 'MID', 18, 7);
INSERT INTO public.player VALUES (544, 'Lucas Digne', 'DEF', 13, 15);
INSERT INTO public.player VALUES (545, 'Jeremy Monga', 'FWD', 19, 41);
INSERT INTO public.player VALUES (546, 'Jakub Moder', 'MID', 14, 64);
INSERT INTO public.player VALUES (547, 'Richarlison', 'FWD', 10, 57);
INSERT INTO public.player VALUES (548, 'Jurriën Timber', 'DEF', 16, 25);
INSERT INTO public.player VALUES (549, 'Danilo', 'MID', 12, 57);
INSERT INTO public.player VALUES (550, 'Boubacar Kamara', 'MID', 13, 15);
INSERT INTO public.player VALUES (551, 'David Raya', 'GKP', 16, 30);
INSERT INTO public.player VALUES (552, 'Martin Ødegaard', 'MID', 16, 55);
INSERT INTO public.player VALUES (553, 'Willy-Arnaud Boly', 'DEF', 12, 34);
INSERT INTO public.player VALUES (554, 'James Tarkowski', 'DEF', 6, 41);
INSERT INTO public.player VALUES (555, 'Hamza Choudhury', 'MID', 19, 1);
INSERT INTO public.player VALUES (556, 'Joelinton', 'MID', 5, 57);
INSERT INTO public.player VALUES (557, 'Ben Davies', 'DEF', 10, 10);
INSERT INTO public.player VALUES (558, 'Massimo Luongo', 'MID', 9, 28);
INSERT INTO public.player VALUES (559, 'Andreas Pereira', 'MID', 7, 57);
INSERT INTO public.player VALUES (560, 'Remy Rees-Dottin', 'FWD', 1, 41);
INSERT INTO public.player VALUES (561, 'Ezri Konsa', 'DEF', 13, 41);
INSERT INTO public.player VALUES (562, 'Tyrell Malacia', 'DEF', 11, 25);


--
-- Data for Name: player_stats; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.player_stats VALUES (422, 17, 1198, 0, 2, 9, 12, 0, 0, 1, 833, 1678, 1493, 51, 10, 714, 592, 4, 583, 296, 0, 0, 5, 17, 107, 6, 5, 38, 23, 6, 20, 231, 116, 16, 5, 0, 0, 10, 2, 0);
INSERT INTO public.player_stats VALUES (551, 38, 3420, 0, 0, 0, 0, 0, 0, 0, 1599, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13, 29, 0, 0, 0, 0, 0, 0, 0, 34, 0, 1, 3, 0);
INSERT INTO public.player_stats VALUES (187, 35, 2833, 4, 7, 48, 18, 2, 0, 2, 2016, 789, 641, 63, 7, 480, 364, 11, 411, 260, 3, 2, 18, 22, 121, 32, 7, 50, 13, 5, 53, 342, 121, 26, 10, 0, 0, 21, 5, 1);
INSERT INTO public.player_stats VALUES (247, 26, 889, 4, 0, 24, 0, 0, 3, 6, 601, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 17, 1, 4, 0, 0, 11, 0, 0, 0, 0, 0, 0, 9, 1, 0);
INSERT INTO public.player_stats VALUES (13, 17, 603, 3, 0, 20, 0, 3, 1, 9, 328, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13, 1, 7, 0, 0, 10, 0, 0, 0, 0, 0, 0, 14, 4, 0);
INSERT INTO public.player_stats VALUES (202, 28, 2365, 3, 1, 22, 25, 4, 1, 0, 1911, 590, 466, 89, 21, 339, 254, 5, 337, 216, 0, 3, 18, 22, 78, 2, 10, 89, 5, 0, 25, 206, 77, 56, 17, 0, 0, 19, 4, 0);
INSERT INTO public.player_stats VALUES (249, 33, 2300, 8, 4, 55, 12, 8, 0, 8, 1083, 344, 236, 9, 1, 210, 132, 12, 182, 110, 1, 2, 15, 6, 66, 38, 3, 16, 10, 3, 23, 237, 111, 72, 25, 0, 0, 16, 1, 0);
INSERT INTO public.player_stats VALUES (135, 17, 1117, 1, 0, 3, 1, 0, 0, 0, 861, 533, 461, 26, 6, 132, 93, 0, 101, 52, 0, 0, 1, 0, 65, 0, 3, 57, 9, 3, 22, 53, 27, 20, 13, 0, 0, 10, 1, 0);
INSERT INTO public.player_stats VALUES (503, 15, 702, 0, 0, 2, 0, 0, 0, 0, 550, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 1, 2, 0, 0, 12, 0, 0, 0, 0, 0, 0, 15, 5, 0);
INSERT INTO public.player_stats VALUES (548, 30, 2422, 1, 3, 14, 34, 1, 0, 6, 1752, 451, 294, 6, 1, 163, 99, 1, 78, 38, 2, 2, 8, 4, 42, 24, 7, 41, 6, 4, 58, 148, 37, 167, 67, 0, 0, 0, 7, 0);
INSERT INTO public.player_stats VALUES (455, 23, 1874, 9, 3, 53, 2, 15, 0, 14, 837, 528, 428, 6, 2, 150, 105, 1, 116, 34, 0, 0, 0, 0, 68, 23, 7, 32, 19, 6, 16, 127, 59, 30, 8, 0, 0, 38, 5, 0);
INSERT INTO public.player_stats VALUES (393, 13, 252, 1, 0, 2, 0, 1, 0, 2, 203, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 0, 0, 7, 0, 0, 0, 0, 0, 0, 1, 0, 0);
INSERT INTO public.player_stats VALUES (67, 38, 2550, 8, 7, 72, 2, 9, 1, 6, 1410, 950, 765, 68, 14, 295, 222, 3, 216, 135, 0, 2, 2, 11, 113, 52, 5, 14, 25, 8, 31, 167, 89, 59, 35, 0, 0, 27, 2, 1);
INSERT INTO public.player_stats VALUES (552, 30, 2328, 3, 8, 49, 12, 4, 2, 1, 1791, 1878, 1742, 0, 0, 721, 639, 15, 575, 259, 1, 1, 6, 12, 114, 40, 5, 5, 24, 0, 19, 214, 117, 19, 10, 0, 0, 12, 4, 0);
INSERT INTO public.player_stats VALUES (302, 28, 1581, 7, 2, 38, 7, 8, 2, 7, 846, 1368, 1062, 76, 19, 636, 446, 27, 419, 239, 0, 3, 5, 15, 179, 27, 3, 23, 27, 3, 46, 310, 160, 40, 12, 0, 0, 41, 2, 1);
INSERT INTO public.player_stats VALUES (531, 23, 1370, 1, 0, 3, 6, 0, 0, 0, 964, 1961, 1693, 8, 2, 288, 170, 3, 459, 267, 0, 0, 1, 2, 162, 9, 3, 24, 34, 57, 22, 129, 75, 189, 119, 0, 0, 11, 3, 2);
INSERT INTO public.player_stats VALUES (467, 1, 6, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (390, 2, 180, 0, 0, 0, 0, 0, 0, 0, 80, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (496, 15, 522, 0, 0, 10, 0, 0, 0, 1, 511, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 1, 9, 0, 0, 6, 0, 0, 0, 0, 0, 0, 8, 1, 0);
INSERT INTO public.player_stats VALUES (79, 17, 496, 0, 2, 11, 0, 1, 0, 4, 300, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 14, 0, 3, 0, 0, 9, 0, 0, 0, 0, 0, 0, 12, 1, 0);
INSERT INTO public.player_stats VALUES (514, 19, 984, 2, 1, 10, 2, 1, 1, 3, 683, 1204, 1101, 6, 0, 416, 365, 3, 286, 142, 0, 1, 1, 1, 95, 5, 0, 24, 13, 7, 0, 123, 73, 20, 6, 0, 0, 16, 4, 0);
INSERT INTO public.player_stats VALUES (316, 1, 6, 0, 0, 1, 0, 0, 1, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (157, 35, 2799, 4, 0, 26, 3, 3, 0, 1, 2289, 786, 652, 37, 4, 184, 145, 0, 132, 75, 0, 0, 0, 2, 57, 17, 7, 44, 22, 6, 89, 99, 56, 71, 35, 0, 0, 45, 4, 0);
INSERT INTO public.player_stats VALUES (24, 35, 3041, 2, 0, 6, 1, 2, 0, 1, 2883, 1550, 1370, 5, 0, 176, 101, 2, 331, 186, 0, 0, 0, 0, 90, 8, 12, 118, 26, 34, 62, 108, 56, 84, 47, 0, 0, 28, 2, 1);
INSERT INTO public.player_stats VALUES (417, 26, 1624, 3, 0, 17, 9, 2, 2, 0, 1057, 786, 611, 48, 5, 344, 241, 5, 173, 82, 0, 0, 7, 4, 100, 9, 2, 40, 8, 2, 55, 151, 61, 37, 14, 0, 0, 32, 4, 0);
INSERT INTO public.player_stats VALUES (197, 7, 317, 0, 0, 2, 0, 0, 0, 0, 268, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 8, 0, 0, 9, 0, 0, 0, 0, 0, 0, 1, 0, 0);
INSERT INTO public.player_stats VALUES (265, 13, 853, 1, 0, 4, 0, 0, 0, 2, 678, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 2, 28, 0, 0, 15, 0, 0, 0, 0, 0, 0, 5, 3, 0);
INSERT INTO public.player_stats VALUES (550, 26, 1725, 1, 0, 10, 0, 1, 0, 0, 1184, 1218, 1066, 10, 4, 230, 180, 3, 273, 129, 0, 0, 3, 2, 140, 17, 6, 47, 27, 10, 50, 158, 86, 33, 22, 0, 0, 0, 2, 0);
INSERT INTO public.player_stats VALUES (335, 10, 828, 0, 0, 4, 0, 2, 0, 1, 680, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 35, 0, 0, 8, 0, 0, 0, 0, 0, 0, 11, 1, 0);
INSERT INTO public.player_stats VALUES (279, 14, 298, 3, 0, 15, 0, 4, 1, 2, 145, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 0, 1, 0, 0, 7, 0, 0, 0, 0, 0, 0, 1, 0, 0);
INSERT INTO public.player_stats VALUES (155, 12, 89, 0, 0, 5, 0, 1, 0, 0, 94, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 4, 1, 0);
INSERT INTO public.player_stats VALUES (307, 37, 3195, 0, 0, 0, 0, 0, 0, 0, 1583, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 20, 0, 0, 3, 0, 0, 0, 0, 45, 0, 2, 5, 1);
INSERT INTO public.player_stats VALUES (561, 34, 2937, 2, 0, 11, 11, 0, 1, 0, 1987, 1942, 1641, 13, 1, 373, 226, 4, 421, 232, 0, 0, 7, 2, 134, 10, 8, 107, 45, 25, 34, 117, 56, 134, 59, 0, 0, 9, 1, 0);
INSERT INTO public.player_stats VALUES (27, 29, 1128, 1, 2, 19, 4, 0, 0, 3, 976, 1897, 1713, 0, 0, 287, 219, 1, 391, 227, 0, 1, 0, 3, 98, 25, 2, 27, 17, 14, 29, 101, 62, 106, 75, 0, 0, 11, 2, 0);
INSERT INTO public.player_stats VALUES (412, 29, 1628, 1, 3, 19, 8, 2, 1, 5, 830, 768, 654, 23, 0, 401, 322, 7, 329, 182, 1, 0, 14, 19, 99, 23, 0, 8, 2, 0, 30, 143, 69, 17, 6, 0, 0, 13, 2, 1);
INSERT INTO public.player_stats VALUES (175, 20, 626, 7, 0, 31, 0, 7, 0, 5, 295, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 15, 0, 12, 0, 0, 8, 0, 0, 0, 0, 0, 0, 14, 3, 1);
INSERT INTO public.player_stats VALUES (373, 34, 2230, 1, 4, 31, 20, 4, 0, 3, 1187, 626, 467, 21, 5, 332, 230, 10, 273, 138, 0, 1, 9, 11, 59, 29, 2, 14, 9, 0, 33, 204, 90, 89, 42, 0, 0, 43, 7, 0);
INSERT INTO public.player_stats VALUES (99, 5, 121, 0, 0, 0, 0, 0, 0, 0, 70, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (487, 8, 475, 0, 0, 1, 0, 0, 0, 0, 348, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 0, 12, 0, 0, 14, 0, 0, 0, 0, 0, 0, 8, 2, 0);
INSERT INTO public.player_stats VALUES (469, 24, 1143, 1, 2, 28, 1, 1, 3, 3, 600, 700, 599, 6, 1, 192, 149, 2, 183, 90, 0, 0, 1, 6, 67, 25, 0, 8, 14, 10, 7, 153, 84, 39, 21, 0, 0, 12, 3, 0);
INSERT INTO public.player_stats VALUES (544, 32, 2358, 0, 4, 13, 6, 1, 0, 7, 1586, 1407, 1109, 23, 5, 508, 327, 18, 235, 100, 0, 0, 2, 8, 149, 16, 4, 84, 18, 4, 65, 301, 149, 106, 48, 0, 0, 21, 4, 0);
INSERT INTO public.player_stats VALUES (498, 13, 745, 3, 1, 24, 0, 4, 1, 2, 413, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 2, 3, 0, 0, 7, 0, 0, 0, 0, 0, 0, 11, 2, 0);
INSERT INTO public.player_stats VALUES (57, 25, 1426, 6, 3, 35, 17, 5, 4, 8, 706, 792, 636, 52, 16, 410, 323, 5, 323, 177, 1, 1, 16, 13, 119, 7, 2, 9, 5, 3, 17, 227, 99, 59, 26, 0, 0, 9, 2, 0);
INSERT INTO public.player_stats VALUES (325, 27, 2077, 1, 1, 13, 6, 0, 0, 1, 1251, 1468, 1203, 7, 2, 183, 95, 3, 363, 149, 0, 0, 2, 2, 130, 10, 5, 58, 54, 21, 56, 152, 94, 111, 61, 0, 0, 27, 7, 0);
INSERT INTO public.player_stats VALUES (431, 37, 3129, 8, 10, 55, 6, 11, 1, 2, 1528, 1420, 1129, 8, 2, 352, 216, 8, 307, 187, 0, 0, 6, 3, 142, 74, 5, 18, 36, 42, 43, 151, 86, 67, 44, 0, 0, 50, 10, 0);
INSERT INTO public.player_stats VALUES (257, 38, 2610, 16, 8, 84, 17, 27, 2, 16, 784, 286, 241, 13, 4, 162, 131, 2, 144, 83, 2, 0, 12, 4, 37, 50, 4, 14, 6, 1, 10, 116, 53, 16, 5, 0, 0, 29, 2, 0);
INSERT INTO public.player_stats VALUES (452, 24, 2020, 0, 0, 8, 15, 0, 1, 0, 1561, 261, 160, 0, 0, 97, 47, 0, 62, 19, 0, 0, 1, 2, 19, 5, 5, 74, 1, 2, 21, 111, 31, 154, 93, 0, 0, 8, 2, 0);
INSERT INTO public.player_stats VALUES (437, 4, 225, 0, 0, 0, 0, 0, 0, 0, 116, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (31, 20, 569, 3, 1, 16, 0, 1, 0, 0, 493, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 1, 5, 0, 0, 14, 0, 0, 0, 0, 0, 0, 8, 3, 0);
INSERT INTO public.player_stats VALUES (92, 14, 1121, 0, 0, 9, 0, 1, 0, 0, 809, 1027, 840, 68, 22, 241, 171, 1, 266, 134, 0, 0, 2, 6, 99, 0, 3, 59, 42, 15, 7, 195, 112, 65, 23, 0, 0, 4, 1, 0);
INSERT INTO public.player_stats VALUES (294, 36, 3032, 3, 7, 41, 6, 3, 1, 0, 2517, 722, 611, 55, 9, 219, 175, 1, 154, 98, 0, 1, 2, 5, 44, 29, 4, 46, 11, 9, 84, 89, 50, 14, 5, 0, 0, 41, 4, 0);
INSERT INTO public.player_stats VALUES (414, 25, 1596, 0, 0, 3, 0, 1, 0, 0, 855, 526, 414, 33, 7, 169, 110, 1, 96, 52, 0, 0, 1, 2, 50, 7, 3, 38, 15, 5, 24, 88, 42, 29, 14, 0, 0, 19, 7, 0);
INSERT INTO public.player_stats VALUES (314, 20, 751, 0, 0, 15, 0, 0, 0, 0, 523, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 0, 11, 0, 0, 27, 0, 0, 0, 0, 0, 0, 17, 3, 0);
INSERT INTO public.player_stats VALUES (240, 37, 3209, 0, 5, 125, 2, 12, 5, 15, 1849, 1628, 1318, 170, 42, 539, 394, 1, 445, 294, 0, 3, 3, 17, 157, 77, 6, 34, 62, 8, 55, 286, 151, 78, 52, 0, 0, 73, 9, 0);
INSERT INTO public.player_stats VALUES (323, 4, 22, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (149, 32, 2006, 7, 0, 62, 18, 12, 3, 14, 1052, 1137, 854, 74, 19, 381, 250, 2, 256, 130, 1, 2, 6, 12, 171, 32, 2, 48, 44, 6, 35, 310, 163, 137, 58, 0, 0, 16, 3, 0);
INSERT INTO public.player_stats VALUES (104, 16, 105, 1, 0, 5, 0, 2, 0, 0, 92, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 1, 0, 0, 5, 0, 0, 0, 0, 0, 0, 2, 1, 0);
INSERT INTO public.player_stats VALUES (36, 29, 949, 2, 0, 25, 4, 3, 0, 0, 591, 1601, 1348, 12, 2, 372, 256, 2, 466, 276, 0, 0, 2, 3, 105, 14, 0, 9, 51, 28, 14, 94, 48, 112, 68, 0, 0, 11, 3, 0);
INSERT INTO public.player_stats VALUES (362, 32, 2422, 3, 2, 18, 15, 2, 1, 2, 2044, 1476, 1326, 34, 6, 590, 502, 5, 422, 226, 0, 1, 9, 8, 156, 1, 7, 194, 25, 13, 36, 172, 82, 64, 38, 0, 0, 31, 10, 0);
INSERT INTO public.player_stats VALUES (527, 17, 331, 2, 0, 20, 0, 3, 0, 1, 193, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13, 0, 6, 0, 0, 1, 0, 0, 0, 0, 0, 0, 6, 2, 0);
INSERT INTO public.player_stats VALUES (533, 31, 2335, 0, 1, 73, 5, 14, 2, 20, 630, 1633, 1523, 5, 0, 194, 158, 6, 389, 200, 0, 0, 0, 2, 97, 24, 2, 21, 24, 8, 16, 119, 89, 55, 31, 0, 0, 37, 1, 1);
INSERT INTO public.player_stats VALUES (345, 36, 3113, 0, 0, 12, 29, 1, 2, 0, 2092, 680, 476, 55, 13, 318, 215, 13, 243, 146, 4, 1, 15, 9, 113, 3, 8, 179, 9, 6, 52, 203, 95, 89, 37, 0, 0, 20, 4, 1);
INSERT INTO public.player_stats VALUES (3, 10, 448, 0, 0, 6, 0, 0, 0, 0, 330, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 31, 0, 0, 15, 0, 0, 0, 0, 0, 0, 7, 1, 0);
INSERT INTO public.player_stats VALUES (208, 12, 497, 0, 0, 0, 0, 0, 0, 1, 283, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 16, 0, 0, 10, 0, 0, 0, 0, 0, 0, 7, 2, 0);
INSERT INTO public.player_stats VALUES (476, 3, 9, 0, 0, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (231, 34, 2356, 0, 0, 63, 21, 6, 2, 5, 1177, 501, 400, 11, 2, 264, 205, 1, 125, 72, 2, 1, 9, 6, 41, 27, 1, 23, 6, 4, 23, 138, 46, 145, 65, 0, 0, 47, 8, 0);
INSERT INTO public.player_stats VALUES (387, 31, 2790, 0, 0, 1, 0, 0, 0, 0, 1197, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 36, 0, 0, 1, 0, 0, 0, 0, 39, 0, 2, 3, 0);
INSERT INTO public.player_stats VALUES (22, 36, 2978, 1, 3, 14, 3, 0, 0, 3, 1965, 1934, 1768, 5, 0, 304, 217, 2, 391, 201, 0, 0, 0, 1, 104, 18, 5, 66, 13, 18, 81, 46, 27, 83, 52, 0, 0, 49, 8, 1);
INSERT INTO public.player_stats VALUES (379, 10, 301, 0, 1, 3, 0, 0, 0, 0, 229, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 15, 0, 0, 5, 0, 0, 0, 0, 0, 0, 5, 2, 0);
INSERT INTO public.player_stats VALUES (94, 12, 230, 1, 0, 13, 0, 2, 1, 1, 167, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 7, 0, 0, 7, 0, 0, 0, 0, 0, 0, 4, 0, 0);
INSERT INTO public.player_stats VALUES (481, 17, 1108, 0, 0, 3, 16, 2, 0, 0, 918, 446, 350, 34, 10, 223, 161, 9, 159, 104, 1, 0, 17, 7, 38, 6, 1, 58, 5, 0, 39, 108, 45, 21, 6, 0, 0, 22, 5, 0);
INSERT INTO public.player_stats VALUES (475, 29, 1938, 3, 5, 57, 5, 6, 4, 4, 1303, 589, 479, 10, 5, 119, 78, 6, 147, 74, 0, 0, 3, 2, 73, 47, 0, 9, 27, 7, 44, 110, 69, 41, 25, 0, 0, 34, 6, 0);
INSERT INTO public.player_stats VALUES (268, 5, 450, 0, 0, 0, 0, 0, 0, 0, 175, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (18, 3, 85, 0, 0, 0, 0, 0, 0, 0, 75, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (46, 38, 3342, 2, 5, 19, 61, 0, 1, 3, 2264, 1155, 853, 78, 17, 695, 471, 19, 482, 264, 4, 9, 35, 35, 101, 22, 9, 99, 9, 0, 52, 289, 118, 23, 9, 0, 0, 0, 4, 0);
INSERT INTO public.player_stats VALUES (347, 10, 176, 0, 0, 5, 0, 0, 0, 0, 155, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 2, 0, 0, 14, 0, 0, 0, 0, 0, 0, 3, 1, 0);
INSERT INTO public.player_stats VALUES (560, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (68, 29, 2131, 2, 3, 33, 1, 0, 2, 1, 1471, 620, 519, 41, 8, 194, 139, 1, 138, 75, 0, 0, 0, 4, 65, 25, 4, 49, 17, 10, 54, 120, 71, 22, 15, 0, 0, 43, 9, 0);
INSERT INTO public.player_stats VALUES (203, 28, 1965, 0, 3, 9, 9, 2, 0, 0, 1393, 586, 494, 19, 3, 227, 173, 8, 313, 177, 1, 0, 16, 11, 80, 12, 4, 37, 8, 5, 83, 267, 129, 35, 10, 0, 0, 45, 7, 0);
INSERT INTO public.player_stats VALUES (537, 1, 1, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (183, 7, 181, 0, 0, 0, 0, 0, 0, 0, 139, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 0, 0, 2, 0, 0, 0, 0, 0, 0, 5, 2, 0);
INSERT INTO public.player_stats VALUES (459, 38, 3415, 20, 7, 85, 23, 9, 1, 11, 1915, 598, 504, 56, 13, 391, 325, 4, 320, 192, 2, 4, 25, 12, 70, 47, 8, 51, 3, 0, 49, 212, 109, 30, 10, 0, 0, 25, 3, 0);
INSERT INTO public.player_stats VALUES (220, 34, 2829, 5, 0, 39, 12, 6, 1, 1, 1883, 330, 299, 4, 0, 165, 146, 2, 92, 45, 1, 1, 4, 7, 29, 20, 4, 64, 7, 2, 79, 81, 33, 38, 16, 0, 0, 44, 8, 1);
INSERT INTO public.player_stats VALUES (108, 22, 1913, 2, 0, 10, 32, 1, 2, 0, 1370, 341, 244, 0, 0, 166, 112, 4, 126, 62, 1, 0, 15, 4, 67, 4, 2, 139, 1, 2, 35, 146, 76, 105, 42, 0, 1, 8, 2, 0);
INSERT INTO public.player_stats VALUES (439, 19, 446, 2, 1, 12, 0, 2, 1, 1, 267, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 0, 2, 0, 0, 13, 0, 0, 0, 0, 0, 0, 5, 1, 0);
INSERT INTO public.player_stats VALUES (107, 2, 23, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0);
INSERT INTO public.player_stats VALUES (97, 3, 11, 0, 0, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (369, 2, 144, 0, 0, 0, 0, 0, 0, 0, 78, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (311, 8, 168, 0, 0, 2, 0, 0, 0, 1, 93, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 5, 0, 0, 0, 0, 0, 0, 3, 0, 0);
INSERT INTO public.player_stats VALUES (501, 1, 4, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (260, 38, 3101, 1, 3, 28, 2, 4, 1, 4, 1713, 767, 636, 38, 10, 240, 191, 1, 179, 91, 0, 0, 4, 2, 74, 20, 7, 66, 32, 12, 49, 143, 79, 48, 26, 0, 0, 18, 7, 0);
INSERT INTO public.player_stats VALUES (39, 38, 2301, 0, 2, 55, 0, 9, 3, 13, 979, 1038, 886, 25, 3, 363, 284, 3, 130, 78, 0, 0, 0, 1, 68, 36, 2, 0, 12, 3, 39, 94, 53, 38, 22, 0, 0, 21, 3, 0);
INSERT INTO public.player_stats VALUES (267, 3, 28, 0, 0, 0, 0, 0, 0, 0, 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0);
INSERT INTO public.player_stats VALUES (69, 24, 1441, 0, 0, 9, 2, 2, 0, 2, 830, 731, 648, 14, 4, 244, 205, 2, 142, 63, 0, 0, 2, 1, 46, 12, 1, 47, 3, 4, 26, 47, 25, 16, 9, 0, 0, 13, 5, 0);
INSERT INTO public.player_stats VALUES (280, 19, 1096, 0, 0, 5, 5, 0, 0, 0, 670, 1214, 1081, 53, 10, 380, 314, 2, 293, 137, 0, 1, 4, 8, 119, 6, 2, 31, 24, 8, 18, 140, 69, 24, 9, 0, 0, 6, 2, 0);
INSERT INTO public.player_stats VALUES (332, 37, 3276, 0, 2, 0, 0, 0, 0, 0, 1986, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 46, 0, 0, 4, 0, 0, 0, 0, 55, 0, 0, 1, 0);
INSERT INTO public.player_stats VALUES (366, 24, 852, 0, 2, 6, 0, 0, 0, 0, 601, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 1, 13, 0, 0, 14, 0, 0, 0, 0, 0, 0, 7, 2, 0);
INSERT INTO public.player_stats VALUES (109, 12, 528, 0, 0, 2, 0, 0, 0, 0, 337, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 1, 17, 0, 0, 17, 0, 0, 0, 0, 0, 0, 8, 2, 0);
INSERT INTO public.player_stats VALUES (8, 38, 2926, 2, 10, 35, 5, 4, 0, 6, 2034, 1350, 1086, 132, 35, 476, 345, 2, 426, 272, 1, 3, 6, 13, 169, 47, 2, 0, 45, 10, 83, 207, 124, 77, 28, 0, 0, 18, 2, 0);
INSERT INTO public.player_stats VALUES (497, 38, 3420, 2, 3, 17, 7, 4, 0, 6, 2496, 850, 692, 53, 12, 299, 230, 1, 263, 156, 0, 2, 12, 8, 110, 8, 8, 220, 31, 10, 40, 246, 151, 70, 40, 0, 0, 29, 5, 0);
INSERT INTO public.player_stats VALUES (389, 8, 112, 0, 0, 1, 0, 0, 0, 0, 107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 0);
INSERT INTO public.player_stats VALUES (324, 5, 94, 0, 0, 0, 0, 0, 0, 0, 68, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 0);
INSERT INTO public.player_stats VALUES (320, 1, 3, 0, 0, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (241, 31, 2588, 0, 0, 20, 8, 3, 0, 1, 1628, 332, 272, 41, 10, 163, 124, 2, 182, 89, 1, 0, 11, 7, 47, 7, 5, 131, 8, 0, 39, 115, 48, 11, 7, 0, 0, 23, 3, 0);
INSERT INTO public.player_stats VALUES (133, 32, 2266, 1, 3, 14, 2, 0, 0, 0, 1323, 473, 389, 28, 9, 125, 94, 0, 113, 63, 0, 0, 1, 3, 39, 10, 1, 48, 8, 11, 38, 91, 43, 40, 23, 0, 2, 24, 3, 0);
INSERT INTO public.player_stats VALUES (237, 31, 1442, 0, 0, 9, 43, 0, 0, 2, 1016, 563, 447, 20, 1, 272, 199, 5, 244, 119, 3, 1, 24, 8, 81, 21, 2, 31, 8, 8, 49, 197, 88, 66, 30, 0, 0, 19, 6, 0);
INSERT INTO public.player_stats VALUES (20, 35, 2927, 19, 0, 90, 13, 17, 1, 14, 1020, 1933, 1662, 28, 4, 637, 472, 24, 380, 180, 0, 2, 6, 10, 145, 35, 5, 19, 23, 16, 22, 290, 169, 42, 24, 0, 0, 34, 5, 0);
INSERT INTO public.player_stats VALUES (153, 10, 36, 0, 0, 1, 0, 0, 0, 0, 57, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 3, 0, 0);
INSERT INTO public.player_stats VALUES (93, 14, 888, 0, 0, 5, 0, 1, 0, 1, 840, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 3, 40, 0, 0, 10, 0, 0, 0, 0, 0, 0, 7, 1, 0);
INSERT INTO public.player_stats VALUES (226, 36, 3240, 0, 0, 0, 0, 0, 0, 0, 1489, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 46, 0, 0, 0, 0, 0, 0, 0, 58, 0, 0, 6, 0);
INSERT INTO public.player_stats VALUES (185, 2, 97, 0, 0, 1, 0, 0, 0, 0, 79, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 3, 0, 0, 0, 0, 0, 0, 2, 0, 0);
INSERT INTO public.player_stats VALUES (122, 21, 681, 1, 4, 11, 0, 0, 0, 1, 394, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 21, 0, 5, 0, 0, 16, 0, 0, 0, 0, 0, 0, 7, 0, 0);
INSERT INTO public.player_stats VALUES (499, 34, 2670, 3, 1, 44, 9, 3, 1, 0, 1837, 629, 558, 12, 1, 168, 132, 4, 125, 56, 0, 0, 6, 3, 64, 42, 4, 43, 8, 6, 79, 107, 42, 23, 11, 0, 0, 40, 6, 1);
INSERT INTO public.player_stats VALUES (411, 30, 2122, 10, 0, 60, 2, 9, 2, 4, 791, 1502, 1190, 8, 1, 277, 133, 0, 277, 133, 0, 0, 1, 0, 110, 28, 2, 14, 33, 47, 26, 110, 73, 203, 117, 0, 0, 11, 5, 0);
INSERT INTO public.player_stats VALUES (493, 16, 512, 1, 0, 9, 0, 3, 0, 1, 422, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 0, 10, 0, 0, 21, 0, 0, 0, 0, 0, 0, 8, 0, 0);
INSERT INTO public.player_stats VALUES (477, 2, 19, 0, 0, 0, 0, 0, 0, 0, 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (385, 6, 388, 1, 0, 4, 0, 1, 0, 0, 242, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 17, 0, 0, 10, 0, 0, 0, 0, 0, 0, 5, 1, 0);
INSERT INTO public.player_stats VALUES (137, 28, 1666, 5, 3, 50, 8, 5, 1, 7, 739, 310, 240, 21, 6, 148, 112, 1, 128, 73, 1, 3, 7, 8, 36, 37, 0, 12, 5, 0, 39, 100, 41, 19, 6, 0, 0, 34, 2, 0);
INSERT INTO public.player_stats VALUES (349, 1, 6, 0, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (541, 13, 960, 0, 0, 1, 18, 0, 0, 0, 831, 691, 587, 31, 9, 277, 219, 2, 363, 212, 2, 0, 14, 6, 172, 0, 1, 38, 20, 2, 5, 328, 171, 27, 8, 0, 0, 9, 4, 0);
INSERT INTO public.player_stats VALUES (50, 26, 1846, 5, 2, 18, 2, 2, 0, 0, 1222, 938, 867, 1, 0, 125, 105, 0, 208, 98, 0, 0, 0, 1, 44, 3, 2, 37, 13, 12, 27, 71, 38, 16, 6, 0, 0, 18, 5, 0);
INSERT INTO public.player_stats VALUES (192, 34, 2959, 1, 0, 17, 2, 1, 1, 0, 2645, 958, 870, 0, 0, 77, 45, 0, 208, 107, 0, 0, 0, 1, 46, 7, 7, 139, 16, 13, 45, 47, 29, 46, 27, 0, 0, 25, 6, 1);
INSERT INTO public.player_stats VALUES (125, 2, 180, 0, 0, 0, 0, 0, 0, 0, 121, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (106, 1, 8, 0, 0, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (215, 27, 1953, 10, 0, 47, 5, 7, 1, 2, 1057, 789, 683, 38, 10, 289, 232, 9, 201, 100, 0, 2, 3, 5, 100, 38, 2, 12, 14, 2, 16, 224, 122, 29, 17, 0, 0, 26, 4, 1);
INSERT INTO public.player_stats VALUES (5, 21, 1699, 0, 0, 6, 12, 1, 1, 0, 1192, 2528, 2310, 22, 3, 822, 717, 6, 732, 405, 0, 0, 4, 9, 137, 7, 5, 62, 44, 19, 43, 173, 110, 96, 54, 0, 0, 27, 5, 0);
INSERT INTO public.player_stats VALUES (138, 36, 2608, 10, 4, 57, 14, 12, 1, 5, 1479, 1048, 844, 76, 25, 378, 266, 5, 396, 229, 0, 1, 9, 11, 146, 23, 3, 7, 21, 9, 45, 227, 121, 62, 27, 0, 0, 40, 1, 0);
INSERT INTO public.player_stats VALUES (252, 25, 2083, 0, 0, 12, 1, 3, 0, 2, 2151, 1313, 1121, 43, 9, 363, 285, 4, 281, 169, 0, 1, 6, 7, 119, 3, 3, 78, 18, 15, 17, 160, 90, 61, 30, 0, 1, 7, 5, 0);
INSERT INTO public.player_stats VALUES (403, 25, 1008, 1, 0, 9, 3, 2, 0, 1, 907, 1210, 1031, 22, 1, 255, 174, 2, 241, 140, 0, 0, 1, 2, 106, 9, 2, 25, 22, 14, 58, 96, 60, 78, 56, 0, 0, 23, 6, 0);
INSERT INTO public.player_stats VALUES (26, 21, 937, 2, 0, 22, 10, 2, 1, 2, 554, 1370, 1238, 6, 2, 118, 79, 0, 330, 143, 0, 0, 0, 2, 68, 4, 0, 9, 33, 20, 16, 72, 44, 88, 58, 0, 1, 16, 1, 0);
INSERT INTO public.player_stats VALUES (186, 30, 2403, 1, 1, 28, 16, 1, 0, 3, 2001, 852, 755, 26, 10, 437, 363, 7, 270, 114, 2, 0, 21, 11, 61, 27, 3, 57, 9, 1, 65, 131, 61, 12, 3, 0, 0, 36, 5, 0);
INSERT INTO public.player_stats VALUES (480, 29, 1091, 2, 2, 33, 26, 4, 1, 4, 592, 833, 700, 40, 9, 433, 354, 4, 342, 174, 2, 7, 29, 19, 85, 12, 0, 6, 5, 0, 23, 175, 74, 18, 6, 0, 0, 13, 0, 0);
INSERT INTO public.player_stats VALUES (473, 8, 162, 0, 0, 2, 0, 0, 0, 3, 126, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 2, 2, 0);
INSERT INTO public.player_stats VALUES (342, 15, 860, 2, 2, 6, 0, 0, 0, 0, 556, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 1, 21, 0, 0, 17, 0, 0, 0, 0, 0, 0, 15, 0, 0);
INSERT INTO public.player_stats VALUES (59, 32, 1841, 6, 4, 34, 8, 8, 1, 6, 932, 900, 769, 22, 6, 256, 178, 10, 236, 111, 1, 0, 3, 3, 118, 28, 1, 28, 20, 6, 48, 206, 103, 37, 16, 0, 0, 21, 6, 0);
INSERT INTO public.player_stats VALUES (398, 34, 1966, 2, 1, 28, 2, 2, 1, 3, 1310, 739, 652, 16, 5, 192, 155, 4, 213, 74, 0, 0, 2, 3, 113, 22, 1, 25, 13, 9, 59, 152, 75, 18, 8, 0, 0, 37, 4, 0);
INSERT INTO public.player_stats VALUES (66, 5, 333, 0, 0, 0, 0, 0, 0, 0, 342, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 12, 0, 0, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (296, 27, 911, 3, 0, 25, 23, 6, 0, 3, 486, 547, 458, 74, 11, 315, 250, 3, 320, 124, 2, 1, 18, 20, 77, 17, 0, 9, 12, 3, 12, 167, 90, 43, 17, 0, 0, 16, 2, 0);
INSERT INTO public.player_stats VALUES (144, 37, 3195, 15, 8, 126, 2, 14, 6, 7, 2005, 1067, 976, 0, 0, 89, 44, 2, 225, 116, 0, 0, 0, 1, 62, 37, 5, 19, 13, 23, 34, 30, 16, 35, 13, 0, 0, 15, 7, 0);
INSERT INTO public.player_stats VALUES (101, 36, 2946, 6, 7, 53, 60, 4, 0, 2, 2327, 375, 253, 3, 1, 196, 125, 1, 101, 45, 6, 1, 13, 4, 34, 28, 7, 20, 5, 1, 65, 111, 37, 108, 57, 0, 0, 52, 8, 0);
INSERT INTO public.player_stats VALUES (350, 6, 540, 0, 0, 0, 0, 0, 0, 0, 212, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0);
INSERT INTO public.player_stats VALUES (87, 31, 1764, 3, 0, 24, 3, 3, 0, 6, 1052, 605, 492, 18, 6, 135, 84, 0, 106, 63, 0, 0, 0, 3, 52, 21, 3, 7, 4, 3, 13, 64, 34, 73, 42, 0, 0, 6, 2, 0);
INSERT INTO public.player_stats VALUES (173, 12, 364, 1, 1, 20, 0, 4, 0, 1, 296, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 2, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0, 2, 0);
INSERT INTO public.player_stats VALUES (540, 4, 169, 0, 0, 2, 0, 1, 0, 0, 139, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 1, 0);
INSERT INTO public.player_stats VALUES (159, 13, 259, 0, 1, 1, 0, 0, 0, 0, 193, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 7, 0, 0, 8, 0, 0, 0, 0, 0, 0, 4, 0, 0);
INSERT INTO public.player_stats VALUES (116, 35, 3149, 2, 1, 17, 4, 5, 0, 5, 2965, 1378, 1129, 48, 14, 450, 333, 3, 255, 135, 0, 1, 0, 8, 187, 8, 10, 116, 41, 11, 47, 206, 104, 75, 41, 0, 0, 45, 9, 0);
INSERT INTO public.player_stats VALUES (500, 32, 1858, 0, 0, 22, 2, 2, 0, 2, 1656, 1722, 1620, 11, 3, 522, 476, 4, 460, 271, 0, 0, 0, 2, 103, 17, 4, 40, 9, 7, 45, 55, 29, 66, 31, 0, 0, 20, 4, 0);
INSERT INTO public.player_stats VALUES (30, 36, 2989, 5, 1, 24, 7, 2, 0, 3, 2321, 1741, 1465, 13, 3, 310, 202, 7, 388, 185, 0, 1, 0, 2, 146, 7, 9, 80, 28, 23, 67, 156, 99, 128, 69, 0, 0, 37, 8, 1);
INSERT INTO public.player_stats VALUES (124, 3, 71, 0, 0, 0, 0, 0, 0, 0, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (56, 1, 7, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (82, 38, 3356, 1, 2, 20, 22, 0, 1, 0, 2721, 1213, 979, 45, 13, 550, 413, 19, 341, 197, 0, 5, 6, 15, 127, 25, 10, 53, 23, 5, 114, 246, 113, 96, 41, 0, 0, 70, 11, 0);
INSERT INTO public.player_stats VALUES (194, 7, 145, 0, 0, 1, 0, 0, 0, 1, 73, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 0, 1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 0);
INSERT INTO public.player_stats VALUES (266, 30, 2238, 10, 5, 76, 32, 19, 6, 23, 769, 599, 501, 63, 11, 292, 226, 1, 362, 242, 3, 1, 37, 17, 84, 41, 0, 15, 10, 0, 22, 208, 95, 30, 11, 0, 0, 35, 7, 1);
INSERT INTO public.player_stats VALUES (176, 32, 2046, 7, 3, 80, 7, 14, 4, 5, 1077, 1091, 897, 63, 16, 304, 235, 1, 346, 196, 0, 1, 11, 7, 139, 25, 2, 10, 23, 10, 25, 247, 124, 70, 28, 0, 0, 22, 3, 0);
INSERT INTO public.player_stats VALUES (418, 35, 2268, 4, 0, 59, 8, 3, 1, 3, 1244, 1440, 1095, 133, 34, 560, 372, 4, 355, 201, 0, 0, 10, 8, 152, 30, 4, 4, 36, 17, 23, 213, 113, 35, 12, 0, 0, 21, 8, 0);
INSERT INTO public.player_stats VALUES (526, 19, 1064, 1, 0, 11, 6, 1, 1, 0, 985, 479, 421, 11, 2, 181, 159, 0, 118, 62, 0, 0, 0, 1, 35, 9, 2, 21, 9, 6, 10, 76, 42, 37, 22, 0, 0, 8, 1, 0);
INSERT INTO public.player_stats VALUES (543, 7, 177, 0, 0, 3, 0, 1, 0, 1, 172, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 0, 0, 9, 0, 0, 0, 0, 0, 0, 6, 2, 0);
INSERT INTO public.player_stats VALUES (168, 32, 2880, 0, 0, 0, 0, 0, 0, 0, 1443, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 36, 0, 0, 0, 0, 0, 0, 0, 34, 0, 2, 5, 0);
INSERT INTO public.player_stats VALUES (488, 16, 801, 0, 1, 2, 0, 0, 0, 0, 526, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 0, 10, 0, 0, 22, 0, 0, 0, 0, 0, 0, 16, 4, 0);
INSERT INTO public.player_stats VALUES (213, 1, 1, 0, 0, 1, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (429, 22, 1404, 1, 1, 13, 3, 2, 2, 1, 1348, 1665, 1441, 13, 3, 196, 133, 0, 387, 215, 0, 0, 1, 3, 116, 0, 7, 79, 25, 15, 17, 153, 96, 80, 53, 0, 0, 8, 4, 0);
INSERT INTO public.player_stats VALUES (348, 25, 1974, 3, 1, 18, 2, 2, 0, 1, 1419, 1056, 897, 3, 1, 237, 173, 2, 228, 93, 0, 0, 2, 3, 114, 9, 5, 104, 32, 10, 31, 205, 108, 49, 31, 0, 0, 19, 3, 0);
INSERT INTO public.player_stats VALUES (287, 8, 178, 1, 0, 3, 0, 1, 0, 2, 73, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 3, 1, 0);
INSERT INTO public.player_stats VALUES (53, 14, 1176, 0, 0, 3, 8, 0, 0, 0, 966, 1003, 826, 30, 5, 225, 151, 4, 201, 95, 0, 1, 1, 5, 127, 5, 1, 52, 31, 17, 13, 235, 116, 121, 61, 0, 0, 24, 7, 0);
INSERT INTO public.player_stats VALUES (171, 20, 1326, 0, 2, 13, 5, 0, 0, 0, 913, 679, 534, 18, 5, 245, 168, 5, 145, 75, 0, 0, 1, 4, 102, 13, 0, 27, 20, 2, 34, 116, 57, 23, 7, 0, 0, 12, 2, 0);
INSERT INTO public.player_stats VALUES (297, 2, 4, 0, 0, 1, 0, 0, 0, 0, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (286, 8, 254, 1, 0, 5, 0, 0, 0, 2, 187, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 11, 0, 0, 7, 0, 0, 0, 0, 0, 0, 2, 1, 0);
INSERT INTO public.player_stats VALUES (248, 2, 11, 0, 0, 0, 0, 0, 0, 0, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (71, 1, 90, 0, 0, 0, 0, 0, 0, 0, 91, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 1, 0, 0);
INSERT INTO public.player_stats VALUES (40, 13, 445, 0, 0, 7, 0, 0, 0, 0, 286, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 0, 10, 0, 0, 16, 0, 0, 0, 0, 0, 0, 7, 1, 0);
INSERT INTO public.player_stats VALUES (461, 24, 1924, 1, 0, 12, 35, 2, 0, 1, 1148, 484, 314, 1, 1, 204, 107, 2, 73, 32, 0, 0, 7, 2, 50, 5, 7, 113, 5, 6, 47, 100, 34, 240, 94, 0, 0, 11, 2, 1);
INSERT INTO public.player_stats VALUES (254, 34, 1553, 0, 0, 20, 7, 0, 0, 2, 986, 1994, 1767, 3, 0, 164, 97, 0, 429, 163, 0, 0, 0, 0, 103, 20, 2, 14, 27, 24, 47, 104, 52, 224, 148, 0, 0, 28, 4, 1);
INSERT INTO public.player_stats VALUES (103, 37, 3233, 4, 5, 37, 24, 8, 1, 15, 2107, 485, 415, 3, 0, 198, 162, 0, 151, 61, 3, 0, 9, 4, 46, 20, 11, 94, 5, 4, 123, 132, 62, 49, 17, 0, 0, 56, 10, 0);
INSERT INTO public.player_stats VALUES (495, 38, 3420, 0, 0, 1, 0, 0, 0, 0, 1407, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 40, 0, 0, 2, 0, 0, 0, 0, 51, 0, 0, 3, 0);
INSERT INTO public.player_stats VALUES (114, 34, 2600, 8, 8, 102, 16, 8, 5, 9, 1586, 235, 178, 5, 0, 100, 69, 2, 114, 73, 0, 0, 12, 7, 26, 45, 2, 8, 3, 0, 39, 119, 55, 59, 21, 0, 0, 13, 1, 0);
INSERT INTO public.player_stats VALUES (63, 29, 1026, 3, 0, 43, 1, 10, 1, 5, 465, 987, 854, 6, 4, 248, 191, 3, 261, 111, 0, 1, 0, 2, 88, 17, 0, 10, 18, 8, 15, 169, 82, 54, 30, 0, 0, 0, 4, 1);
INSERT INTO public.player_stats VALUES (148, 38, 2714, 8, 6, 59, 2, 17, 2, 11, 1198, 755, 661, 1, 0, 86, 54, 0, 161, 78, 0, 0, 0, 0, 45, 43, 3, 38, 9, 7, 22, 48, 31, 33, 20, 0, 0, 14, 4, 0);
INSERT INTO public.player_stats VALUES (463, 37, 2654, 14, 2, 70, 5, 18, 2, 21, 835, 551, 459, 38, 11, 183, 132, 5, 207, 115, 0, 2, 3, 5, 62, 45, 4, 22, 10, 3, 18, 196, 100, 29, 10, 0, 0, 27, 2, 0);
INSERT INTO public.player_stats VALUES (435, 33, 2277, 0, 1, 26, 1, 0, 0, 0, 1475, 732, 629, 10, 2, 163, 123, 1, 188, 96, 0, 1, 4, 8, 107, 18, 3, 78, 28, 10, 35, 181, 94, 35, 13, 0, 0, 35, 9, 0);
INSERT INTO public.player_stats VALUES (479, 12, 95, 0, 0, 4, 0, 0, 1, 0, 80, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 1, 0, 0);
INSERT INTO public.player_stats VALUES (457, 2, 72, 0, 0, 0, 0, 0, 0, 0, 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 2, 0, 0, 0, 0, 0, 0, 4, 1, 0);
INSERT INTO public.player_stats VALUES (502, 31, 1664, 5, 0, 33, 1, 4, 0, 7, 937, 774, 638, 24, 8, 221, 164, 2, 203, 102, 0, 0, 1, 3, 68, 41, 0, 18, 19, 7, 0, 144, 90, 41, 22, 0, 0, 31, 6, 0);
INSERT INTO public.player_stats VALUES (377, 23, 496, 1, 1, 10, 0, 1, 0, 1, 288, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 11, 0, 0, 17, 0, 0, 0, 0, 0, 0, 8, 1, 0);
INSERT INTO public.player_stats VALUES (528, 34, 3059, 3, 2, 15, 0, 2, 0, 1, 2206, 713, 552, 11, 3, 220, 117, 0, 200, 103, 0, 0, 0, 1, 71, 18, 11, 156, 14, 7, 61, 100, 52, 62, 33, 0, 3, 24, 7, 1);
INSERT INTO public.player_stats VALUES (2, 4, 52, 1, 0, 6, 0, 0, 0, 0, 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (486, 35, 3118, 1, 1, 30, 3, 3, 1, 1, 1991, 1948, 1696, 4, 0, 235, 163, 0, 378, 212, 0, 0, 0, 3, 146, 6, 11, 203, 38, 40, 68, 100, 68, 169, 113, 0, 0, 34, 5, 0);
INSERT INTO public.player_stats VALUES (520, 13, 481, 0, 0, 2, 0, 0, 0, 0, 276, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 13, 0, 0, 12, 0, 0, 0, 0, 0, 0, 2, 1, 0);
INSERT INTO public.player_stats VALUES (196, 7, 135, 1, 1, 1, 0, 0, 0, 0, 80, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 1, 0, 0, 9, 0, 0, 0, 0, 0, 0, 2, 0, 0);
INSERT INTO public.player_stats VALUES (152, 37, 3102, 0, 5, 12, 1, 2, 0, 2, 1838, 675, 596, 1, 0, 87, 67, 0, 185, 93, 0, 0, 0, 0, 38, 30, 7, 95, 7, 11, 91, 23, 19, 51, 28, 0, 0, 23, 2, 0);
INSERT INTO public.player_stats VALUES (233, 33, 2118, 0, 3, 22, 3, 0, 0, 0, 1278, 2547, 2409, 3, 0, 318, 268, 1, 480, 260, 0, 0, 0, 2, 154, 30, 2, 26, 21, 15, 66, 137, 90, 100, 62, 0, 0, 65, 11, 0);
INSERT INTO public.player_stats VALUES (482, 33, 2577, 3, 2, 31, 10, 4, 0, 10, 1231, 875, 724, 23, 1, 305, 233, 0, 200, 108, 1, 0, 4, 8, 150, 38, 6, 19, 10, 6, 48, 210, 77, 75, 30, 0, 0, 49, 3, 1);
INSERT INTO public.player_stats VALUES (227, 20, 1252, 2, 2, 26, 9, 5, 1, 9, 405, 269, 225, 14, 3, 111, 85, 0, 95, 42, 0, 1, 5, 3, 23, 18, 1, 8, 3, 1, 12, 72, 23, 14, 5, 0, 0, 12, 4, 0);
INSERT INTO public.player_stats VALUES (368, 10, 331, 0, 0, 4, 0, 0, 0, 3, 152, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13, 0, 4, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 1, 0);
INSERT INTO public.player_stats VALUES (456, 32, 1869, 1, 3, 6, 0, 0, 0, 0, 1238, 671, 578, 10, 2, 175, 140, 0, 130, 63, 0, 0, 0, 0, 49, 1, 7, 56, 23, 10, 58, 79, 46, 41, 23, 0, 0, 30, 7, 1);
INSERT INTO public.player_stats VALUES (409, 30, 1528, 8, 0, 49, 7, 12, 2, 16, 601, 955, 767, 48, 9, 345, 251, 11, 313, 156, 1, 1, 11, 10, 92, 37, 1, 24, 6, 4, 14, 203, 97, 43, 19, 0, 0, 33, 2, 0);
INSERT INTO public.player_stats VALUES (352, 16, 770, 2, 3, 27, 0, 1, 0, 1, 429, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13, 0, 10, 0, 0, 11, 0, 0, 0, 0, 0, 0, 14, 4, 0);
INSERT INTO public.player_stats VALUES (405, 26, 1613, 3, 1, 50, 26, 16, 1, 27, 596, 353, 252, 4, 1, 150, 100, 3, 157, 74, 0, 1, 12, 5, 38, 33, 3, 23, 1, 9, 9, 198, 71, 107, 46, 0, 0, 27, 2, 0);
INSERT INTO public.player_stats VALUES (118, 21, 1371, 4, 0, 25, 29, 1, 0, 1, 827, 914, 745, 29, 7, 352, 239, 11, 398, 176, 1, 2, 25, 15, 146, 33, 3, 2, 11, 0, 13, 296, 157, 44, 7, 0, 0, 6, 1, 0);
INSERT INTO public.player_stats VALUES (354, 3, 47, 0, 0, 1, 0, 1, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 1, 0);
INSERT INTO public.player_stats VALUES (341, 37, 3067, 0, 3, 27, 0, 1, 1, 0, 1930, 713, 661, 4, 1, 82, 67, 3, 220, 142, 0, 0, 0, 1, 42, 38, 11, 34, 4, 14, 133, 32, 16, 14, 8, 0, 0, 55, 9, 0);
INSERT INTO public.player_stats VALUES (421, 33, 2440, 9, 0, 37, 7, 3, 0, 5, 1246, 1634, 1509, 17, 2, 580, 514, 7, 436, 194, 0, 2, 7, 10, 116, 44, 7, 15, 13, 0, 53, 139, 69, 25, 14, 0, 0, 24, 3, 0);
INSERT INTO public.player_stats VALUES (271, 34, 2083, 1, 0, 29, 10, 4, 0, 4, 1041, 943, 803, 15, 3, 256, 188, 0, 152, 74, 0, 0, 1, 1, 63, 41, 2, 31, 16, 3, 32, 82, 38, 36, 20, 0, 0, 13, 0, 0);
INSERT INTO public.player_stats VALUES (353, 20, 1569, 2, 0, 6, 1, 1, 0, 3, 916, 729, 670, 2, 0, 141, 114, 3, 136, 66, 0, 0, 1, 0, 31, 5, 5, 89, 6, 8, 26, 47, 29, 24, 11, 0, 0, 13, 5, 0);
INSERT INTO public.player_stats VALUES (507, 21, 1594, 0, 1, 12, 7, 0, 1, 0, 1024, 1233, 963, 56, 11, 292, 187, 1, 212, 113, 0, 1, 5, 2, 88, 9, 4, 34, 46, 17, 47, 189, 111, 125, 69, 0, 0, 20, 5, 0);
INSERT INTO public.player_stats VALUES (554, 33, 2924, 1, 0, 15, 6, 2, 2, 2, 1771, 875, 802, 9, 2, 220, 183, 0, 156, 62, 0, 0, 0, 0, 71, 7, 10, 209, 13, 5, 64, 71, 32, 23, 13, 0, 0, 35, 6, 0);
INSERT INTO public.player_stats VALUES (214, 30, 2510, 0, 1, 10, 37, 2, 0, 1, 1558, 700, 554, 60, 10, 334, 234, 7, 370, 214, 5, 4, 40, 20, 129, 4, 8, 188, 16, 4, 36, 329, 136, 60, 12, 0, 0, 12, 4, 0);
INSERT INTO public.player_stats VALUES (259, 25, 1240, 0, 1, 28, 7, 4, 0, 1, 679, 1031, 923, 10, 2, 261, 209, 2, 283, 141, 0, 0, 2, 4, 112, 24, 1, 14, 20, 11, 45, 174, 95, 50, 26, 0, 0, 15, 2, 0);
INSERT INTO public.player_stats VALUES (52, 38, 3420, 0, 0, 0, 0, 0, 1, 0, 1822, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 12, 52, 0, 0, 1, 0, 0, 0, 0, 44, 0, 0, 7, 0);
INSERT INTO public.player_stats VALUES (243, 14, 1046, 3, 0, 10, 2, 1, 1, 0, 518, 797, 725, 0, 0, 86, 69, 0, 188, 77, 0, 2, 0, 2, 63, 0, 3, 65, 10, 8, 12, 48, 23, 39, 19, 0, 0, 9, 5, 0);
INSERT INTO public.player_stats VALUES (506, 10, 345, 0, 0, 1, 0, 0, 0, 0, 226, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 11, 0, 0, 0, 0, 0, 0, 6, 1, 0);
INSERT INTO public.player_stats VALUES (111, 19, 1255, 1, 0, 16, 13, 0, 1, 2, 663, 999, 875, 14, 2, 283, 238, 1, 333, 134, 2, 0, 6, 3, 115, 12, 3, 21, 30, 10, 16, 179, 95, 79, 34, 0, 0, 24, 2, 0);
INSERT INTO public.player_stats VALUES (492, 1, 90, 0, 0, 0, 0, 0, 0, 0, 38, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (490, 5, 215, 0, 0, 1, 0, 1, 0, 0, 127, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 7, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 1, 0);
INSERT INTO public.player_stats VALUES (28, 18, 564, 0, 0, 5, 0, 0, 0, 0, 311, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 18, 0, 11, 0, 0, 29, 0, 0, 0, 0, 0, 0, 15, 4, 0);
INSERT INTO public.player_stats VALUES (535, 35, 3084, 1, 0, 14, 4, 0, 0, 3, 1744, 1015, 857, 29, 8, 316, 236, 3, 211, 84, 0, 0, 0, 2, 107, 11, 10, 135, 27, 9, 63, 110, 56, 32, 19, 0, 0, 22, 4, 0);
INSERT INTO public.player_stats VALUES (212, 4, 42, 0, 0, 3, 0, 0, 0, 2, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0);
INSERT INTO public.player_stats VALUES (365, 36, 1769, 2, 7, 39, 12, 7, 0, 1, 888, 484, 393, 100, 30, 238, 190, 6, 315, 187, 0, 4, 10, 23, 87, 25, 0, 4, 1, 0, 20, 192, 100, 52, 25, 0, 0, 24, 3, 0);
INSERT INTO public.player_stats VALUES (425, 38, 2994, 9, 0, 68, 29, 3, 2, 5, 1983, 1376, 1101, 124, 25, 678, 508, 15, 521, 281, 5, 2, 26, 19, 140, 40, 2, 28, 14, 1, 44, 222, 110, 38, 7, 0, 0, 19, 1, 0);
INSERT INTO public.player_stats VALUES (559, 33, 2022, 2, 4, 39, 3, 4, 0, 0, 1205, 1541, 1356, 85, 21, 496, 400, 4, 272, 168, 0, 0, 2, 7, 105, 22, 1, 16, 21, 4, 24, 107, 54, 21, 7, 0, 0, 28, 8, 0);
INSERT INTO public.player_stats VALUES (219, 36, 3167, 0, 10, 16, 1, 1, 0, 7, 2647, 1079, 964, 13, 0, 121, 82, 1, 289, 111, 0, 0, 0, 0, 69, 20, 5, 123, 19, 10, 95, 77, 34, 22, 11, 0, 0, 0, 8, 0);
INSERT INTO public.player_stats VALUES (346, 38, 3420, 0, 1, 0, 0, 0, 0, 0, 1586, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 32, 0, 0, 2, 0, 0, 0, 0, 54, 0, 0, 5, 0);
INSERT INTO public.player_stats VALUES (407, 35, 3074, 1, 0, 14, 11, 1, 0, 2, 2536, 247, 205, 3, 0, 82, 65, 2, 84, 45, 1, 0, 8, 3, 35, 8, 5, 113, 2, 1, 54, 109, 41, 39, 9, 0, 0, 26, 7, 0);
INSERT INTO public.player_stats VALUES (400, 3, 13, 0, 0, 1, 0, 0, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (448, 34, 2061, 6, 3, 37, 2, 2, 1, 4, 1279, 996, 855, 2, 0, 114, 61, 1, 267, 107, 0, 0, 2, 1, 83, 18, 0, 16, 12, 13, 31, 64, 44, 46, 26, 0, 0, 19, 3, 0);
INSERT INTO public.player_stats VALUES (451, 12, 92, 0, 0, 3, 0, 0, 0, 0, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 6, 0, 0, 0, 0, 0, 0, 6, 2, 0);
INSERT INTO public.player_stats VALUES (444, 25, 1157, 6, 0, 43, 4, 2, 2, 1, 635, 1003, 892, 13, 6, 218, 178, 4, 217, 95, 0, 0, 0, 1, 106, 6, 0, 9, 9, 7, 20, 82, 40, 14, 8, 0, 0, 12, 2, 0);
INSERT INTO public.player_stats VALUES (123, 21, 1335, 0, 0, 5, 2, 1, 0, 0, 911, 370, 292, 8, 1, 160, 122, 1, 173, 84, 0, 1, 6, 16, 75, 2, 1, 70, 7, 0, 26, 150, 80, 25, 7, 0, 1, 10, 2, 0);
INSERT INTO public.player_stats VALUES (292, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0);
INSERT INTO public.player_stats VALUES (160, 30, 2663, 0, 0, 20, 3, 0, 0, 0, 2466, 338, 294, 18, 1, 152, 128, 0, 150, 87, 0, 2, 7, 7, 40, 4, 4, 193, 6, 6, 0, 127, 55, 20, 5, 0, 1, 20, 7, 1);
INSERT INTO public.player_stats VALUES (378, 8, 350, 0, 0, 1, 0, 0, 0, 0, 218, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 26, 0, 0, 6, 0, 0, 0, 0, 0, 0, 2, 0, 0);
INSERT INTO public.player_stats VALUES (372, 8, 126, 0, 0, 3, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 1, 0, 0, 7, 0, 0, 0, 0, 0, 0, 3, 0, 0);
INSERT INTO public.player_stats VALUES (169, 22, 1779, 0, 2, 24, 18, 1, 0, 1, 1260, 1028, 853, 79, 14, 610, 473, 15, 267, 133, 0, 2, 13, 13, 64, 10, 2, 62, 7, 0, 56, 127, 48, 21, 5, 0, 0, 35, 5, 0);
INSERT INTO public.player_stats VALUES (470, 2, 21, 0, 0, 0, 0, 0, 0, 0, 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0);
INSERT INTO public.player_stats VALUES (277, 38, 2505, 0, 3, 96, 33, 14, 2, 15, 1111, 615, 449, 23, 5, 260, 177, 3, 183, 85, 2, 0, 16, 1, 80, 45, 0, 23, 10, 5, 35, 218, 96, 193, 92, 0, 0, 39, 4, 0);
INSERT INTO public.player_stats VALUES (228, 12, 488, 1, 1, 12, 0, 1, 0, 1, 376, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 0, 2, 0, 0, 9, 0, 0, 0, 0, 0, 0, 7, 1, 0);
INSERT INTO public.player_stats VALUES (445, 31, 951, 8, 1, 39, 12, 5, 0, 3, 371, 999, 820, 23, 6, 363, 272, 8, 260, 126, 0, 1, 8, 13, 182, 24, 0, 14, 30, 11, 10, 231, 106, 51, 22, 0, 0, 11, 1, 0);
INSERT INTO public.player_stats VALUES (224, 16, 580, 4, 2, 14, 0, 2, 0, 1, 389, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 0, 13, 0, 0, 27, 0, 0, 0, 0, 0, 0, 20, 1, 0);
INSERT INTO public.player_stats VALUES (397, 31, 2227, 0, 0, 3, 12, 1, 0, 0, 1436, 1463, 1257, 30, 6, 435, 338, 7, 376, 158, 1, 1, 6, 5, 177, 16, 3, 37, 34, 11, 50, 219, 120, 25, 12, 0, 0, 31, 6, 0);
INSERT INTO public.player_stats VALUES (229, 30, 2355, 0, 2, 18, 21, 2, 0, 0, 1546, 763, 666, 70, 16, 485, 411, 5, 471, 256, 0, 5, 28, 25, 79, 8, 0, 32, 6, 2, 68, 206, 103, 3, 1, 0, 0, 66, 12, 0);
INSERT INTO public.player_stats VALUES (77, 24, 1643, 0, 1, 8, 2, 1, 0, 1, 1194, 1353, 1182, 52, 11, 410, 338, 1, 384, 225, 0, 1, 1, 7, 189, 5, 3, 75, 23, 11, 46, 209, 114, 62, 27, 0, 0, 15, 1, 0);
INSERT INTO public.player_stats VALUES (515, 25, 615, 2, 0, 11, 0, 0, 0, 0, 713, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 3, 0, 0, 13, 0, 0, 0, 0, 0, 0, 8, 3, 1);
INSERT INTO public.player_stats VALUES (380, 10, 253, 0, 0, 7, 0, 0, 1, 0, 233, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 4, 0, 0, 0, 0, 0, 0, 1, 0, 0);
INSERT INTO public.player_stats VALUES (81, 13, 1170, 0, 0, 0, 0, 0, 0, 0, 524, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 21, 0, 0, 0, 0, 0, 0, 0, 30, 0, 1, 2, 0);
INSERT INTO public.player_stats VALUES (466, 11, 125, 0, 0, 4, 0, 0, 0, 1, 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 2, 0, 0, 1, 0, 0, 0, 0, 0, 0, 8, 3, 0);
INSERT INTO public.player_stats VALUES (178, 18, 1620, 0, 0, 0, 0, 0, 0, 0, 773, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 20, 0, 0, 0, 0, 0, 0, 0, 33, 0, 0, 1, 0);
INSERT INTO public.player_stats VALUES (182, 22, 1717, 0, 0, 4, 1, 1, 0, 0, 1011, 1011, 890, 4, 1, 105, 59, 1, 207, 103, 0, 0, 0, 0, 41, 1, 1, 54, 12, 18, 31, 48, 24, 98, 53, 0, 1, 17, 3, 1);
INSERT INTO public.player_stats VALUES (195, 3, 159, 0, 0, 0, 0, 0, 0, 0, 69, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0);
INSERT INTO public.player_stats VALUES (478, 23, 1348, 1, 2, 7, 2, 3, 1, 0, 660, 590, 510, 17, 3, 220, 174, 1, 92, 60, 0, 1, 3, 1, 37, 17, 0, 53, 16, 8, 38, 67, 25, 27, 18, 0, 0, 27, 3, 1);
INSERT INTO public.player_stats VALUES (4, 18, 1540, 0, 2, 10, 11, 2, 1, 1, 994, 1300, 1143, 9, 3, 322, 248, 7, 415, 200, 1, 0, 11, 6, 197, 0, 0, 125, 46, 11, 17, 293, 160, 66, 39, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (464, 7, 630, 0, 0, 0, 0, 0, 0, 0, 296, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (190, 22, 854, 1, 1, 16, 0, 1, 0, 0, 411, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 3, 0, 0, 15, 0, 0, 0, 0, 0, 0, 11, 2, 0);
INSERT INTO public.player_stats VALUES (494, 6, 335, 0, 0, 1, 0, 0, 0, 0, 180, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 14, 0, 0, 11, 0, 0, 0, 0, 0, 0, 2, 1, 0);
INSERT INTO public.player_stats VALUES (434, 35, 3123, 0, 0, 22, 13, 2, 0, 3, 2063, 224, 160, 3, 1, 119, 73, 1, 64, 41, 1, 0, 9, 1, 41, 4, 2, 218, 4, 0, 49, 113, 43, 54, 20, 0, 0, 21, 6, 0);
INSERT INTO public.player_stats VALUES (276, 1, 1, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (188, 26, 649, 3, 0, 14, 0, 4, 0, 3, 217, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 0, 10, 0, 0, 3, 0, 0, 0, 0, 0, 0, 13, 3, 0);
INSERT INTO public.player_stats VALUES (38, 7, 378, 0, 0, 1, 0, 0, 0, 0, 278, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 12, 0, 0, 5, 0, 0, 0, 0, 0, 0, 5, 1, 1);
INSERT INTO public.player_stats VALUES (336, 32, 1170, 0, 4, 17, 7, 2, 1, 3, 625, 513, 376, 89, 16, 234, 149, 4, 219, 131, 1, 0, 9, 11, 73, 22, 0, 23, 10, 2, 32, 212, 84, 32, 4, 0, 0, 15, 2, 0);
INSERT INTO public.player_stats VALUES (262, 32, 838, 1, 0, 19, 0, 1, 0, 0, 553, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 21, 0, 0, 20, 0, 0, 0, 0, 0, 0, 16, 4, 0);
INSERT INTO public.player_stats VALUES (223, 25, 2205, 1, 0, 10, 15, 2, 1, 1, 1447, 844, 637, 119, 22, 419, 307, 5, 315, 172, 1, 3, 13, 9, 98, 0, 2, 144, 13, 0, 40, 181, 78, 21, 5, 0, 0, 16, 5, 0);
INSERT INTO public.player_stats VALUES (424, 21, 800, 2, 0, 19, 0, 4, 0, 2, 406, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13, 1, 8, 0, 0, 25, 0, 0, 0, 0, 0, 0, 20, 3, 1);
INSERT INTO public.player_stats VALUES (282, 30, 1976, 1, 1, 12, 10, 0, 0, 0, 1090, 348, 274, 38, 9, 151, 110, 1, 109, 60, 0, 0, 4, 0, 70, 17, 0, 33, 12, 3, 44, 169, 63, 18, 6, 0, 0, 24, 2, 0);
INSERT INTO public.player_stats VALUES (441, 25, 1164, 2, 3, 52, 9, 1, 1, 0, 707, 700, 591, 59, 11, 474, 382, 8, 546, 366, 3, 4, 17, 16, 63, 39, 0, 7, 4, 1, 12, 304, 171, 13, 0, 0, 0, 12, 3, 0);
INSERT INTO public.player_stats VALUES (145, 19, 1239, 0, 0, 11, 8, 0, 0, 0, 787, 328, 275, 26, 8, 147, 112, 0, 218, 139, 0, 1, 13, 5, 63, 10, 1, 35, 6, 4, 35, 179, 72, 40, 13, 0, 0, 28, 4, 1);
INSERT INTO public.player_stats VALUES (235, 33, 2746, 1, 2, 16, 1, 0, 1, 5, 1641, 757, 700, 1, 1, 93, 81, 2, 207, 111, 0, 0, 0, 1, 46, 16, 2, 71, 18, 3, 46, 54, 33, 32, 16, 0, 0, 27, 5, 1);
INSERT INTO public.player_stats VALUES (440, 37, 2612, 0, 2, 68, 6, 10, 3, 14, 821, 1314, 1183, 9, 3, 211, 157, 5, 349, 224, 0, 1, 2, 2, 81, 60, 0, 28, 32, 8, 11, 94, 53, 29, 16, 0, 0, 72, 12, 0);
INSERT INTO public.player_stats VALUES (134, 15, 1186, 0, 0, 1, 2, 0, 0, 1, 702, 442, 363, 31, 4, 130, 104, 0, 108, 61, 0, 1, 0, 5, 39, 0, 1, 76, 4, 5, 9, 72, 35, 24, 10, 0, 0, 5, 2, 0);
INSERT INTO public.player_stats VALUES (306, 2, 43, 0, 0, 0, 0, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (558, 11, 197, 0, 0, 0, 0, 0, 0, 0, 93, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 2, 0, 0, 9, 0, 0, 0, 0, 0, 0, 1, 0, 0);
INSERT INTO public.player_stats VALUES (6, 18, 696, 2, 0, 13, 0, 2, 0, 2, 363, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 15, 0, 5, 0, 0, 9, 0, 0, 0, 0, 0, 0, 4, 1, 0);
INSERT INTO public.player_stats VALUES (338, 31, 2590, 3, 2, 45, 6, 2, 1, 6, 1399, 483, 436, 6, 1, 147, 126, 0, 114, 39, 0, 0, 5, 2, 49, 58, 0, 7, 21, 2, 32, 95, 47, 14, 6, 0, 0, 0, 5, 0);
INSERT INTO public.player_stats VALUES (426, 33, 2753, 1, 1, 13, 12, 0, 0, 0, 1764, 187, 144, 8, 2, 61, 43, 0, 61, 29, 0, 0, 2, 0, 42, 13, 1, 44, 6, 2, 68, 78, 28, 17, 6, 0, 1, 48, 10, 0);
INSERT INTO public.player_stats VALUES (154, 20, 1001, 4, 0, 21, 1, 5, 0, 8, 347, 1189, 1090, 3, 0, 283, 255, 3, 326, 150, 0, 0, 0, 7, 126, 17, 0, 12, 21, 8, 16, 135, 71, 50, 28, 0, 0, 9, 2, 0);
INSERT INTO public.player_stats VALUES (48, 11, 577, 0, 2, 13, 0, 1, 1, 2, 382, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 12, 0, 12, 0, 0, 21, 0, 0, 0, 0, 0, 0, 11, 0, 0);
INSERT INTO public.player_stats VALUES (85, 32, 2193, 2, 3, 30, 3, 0, 3, 1, 1359, 930, 825, 1, 0, 224, 170, 5, 223, 82, 1, 0, 2, 2, 87, 38, 1, 9, 19, 6, 50, 176, 94, 47, 21, 0, 0, 0, 4, 0);
INSERT INTO public.player_stats VALUES (505, 23, 742, 1, 2, 7, 0, 0, 0, 4, 289, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 10, 0, 0, 9, 0, 0, 0, 0, 0, 0, 9, 2, 0);
INSERT INTO public.player_stats VALUES (47, 31, 2170, 0, 0, 7, 20, 0, 1, 0, 1523, 571, 433, 53, 6, 287, 207, 0, 196, 120, 1, 1, 9, 8, 63, 22, 1, 33, 4, 3, 37, 165, 84, 27, 7, 0, 0, 24, 8, 0);
INSERT INTO public.player_stats VALUES (143, 19, 1122, 1, 0, 4, 17, 1, 0, 0, 828, 755, 669, 73, 15, 416, 363, 5, 370, 226, 3, 2, 22, 23, 92, 0, 1, 76, 13, 0, 25, 142, 84, 13, 3, 0, 0, 16, 4, 0);
INSERT INTO public.player_stats VALUES (218, 22, 1713, 1, 0, 2, 1, 0, 0, 1, 1226, 558, 484, 0, 0, 69, 36, 1, 121, 56, 0, 0, 0, 2, 35, 3, 2, 71, 9, 11, 13, 32, 21, 32, 21, 0, 0, 8, 3, 0);
INSERT INTO public.player_stats VALUES (295, 2, 135, 0, 0, 0, 0, 0, 0, 0, 59, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (181, 31, 1513, 5, 2, 36, 3, 2, 1, 3, 988, 1104, 1003, 4, 0, 215, 179, 7, 223, 108, 0, 0, 1, 3, 83, 39, 0, 12, 32, 9, 53, 190, 96, 34, 17, 0, 0, 37, 8, 0);
INSERT INTO public.player_stats VALUES (555, 4, 130, 0, 0, 0, 0, 0, 0, 0, 103, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0);
INSERT INTO public.player_stats VALUES (489, 22, 1540, 0, 2, 10, 21, 0, 0, 0, 1194, 548, 450, 47, 14, 290, 227, 5, 278, 157, 5, 0, 29, 10, 55, 8, 0, 18, 6, 2, 24, 140, 61, 22, 7, 0, 0, 9, 4, 0);
INSERT INTO public.player_stats VALUES (450, 4, 21, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (156, 10, 900, 0, 0, 0, 0, 0, 0, 0, 444, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 16, 0, 0, 2, 0, 0, 0, 0, 16, 0, 0, 1, 0);
INSERT INTO public.player_stats VALUES (76, 36, 2920, 2, 2, 25, 17, 2, 1, 2, 2033, 1147, 995, 36, 9, 500, 398, 12, 342, 147, 1, 3, 14, 12, 76, 15, 2, 115, 12, 4, 58, 238, 128, 13, 5, 0, 0, 29, 6, 0);
INSERT INTO public.player_stats VALUES (371, 35, 2839, 9, 0, 58, 3, 14, 1, 27, 631, 1683, 1563, 1, 0, 124, 94, 0, 250, 96, 0, 0, 0, 0, 106, 14, 0, 24, 56, 34, 19, 99, 51, 109, 72, 0, 0, 25, 5, 0);
INSERT INTO public.player_stats VALUES (513, 18, 1395, 0, 0, 3, 3, 0, 0, 0, 1114, 1184, 981, 5, 0, 217, 120, 1, 261, 167, 0, 0, 0, 0, 93, 0, 0, 74, 27, 23, 22, 81, 56, 105, 62, 0, 1, 12, 5, 0);
INSERT INTO public.player_stats VALUES (545, 7, 105, 0, 0, 3, 0, 0, 0, 0, 57, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (225, 18, 852, 1, 1, 13, 0, 3, 1, 3, 421, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 0, 13, 0, 0, 23, 0, 0, 0, 0, 0, 0, 18, 3, 0);
INSERT INTO public.player_stats VALUES (141, 14, 1112, 0, 0, 5, 0, 0, 0, 0, 799, 559, 495, 0, 0, 64, 36, 0, 150, 81, 0, 0, 0, 0, 38, 4, 2, 45, 19, 13, 31, 19, 11, 30, 15, 0, 0, 16, 3, 0);
INSERT INTO public.player_stats VALUES (376, 27, 2385, 0, 0, 0, 0, 0, 0, 0, 1252, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 33, 0, 0, 1, 0, 0, 0, 0, 58, 0, 0, 1, 0);
INSERT INTO public.player_stats VALUES (210, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (95, 6, 142, 0, 0, 5, 0, 0, 0, 2, 69, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 2, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (299, 1, 1, 0, 0, 0, 0, 0, 0, 0, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (472, 24, 1120, 0, 0, 5, 40, 0, 0, 0, 643, 414, 307, 7, 0, 211, 144, 1, 162, 105, 2, 0, 18, 5, 43, 7, 1, 10, 8, 3, 21, 164, 53, 126, 52, 0, 0, 21, 8, 0);
INSERT INTO public.player_stats VALUES (129, 23, 721, 1, 0, 15, 0, 1, 0, 3, 283, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 12, 0, 11, 0, 0, 19, 0, 0, 0, 0, 0, 0, 15, 0, 0);
INSERT INTO public.player_stats VALUES (358, 10, 385, 0, 0, 2, 0, 0, 0, 0, 317, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 11, 0, 0, 13, 0, 0, 0, 0, 0, 0, 0, 1, 0);
INSERT INTO public.player_stats VALUES (375, 30, 1613, 4, 1, 26, 8, 3, 0, 3, 957, 2124, 1872, 10, 1, 346, 252, 3, 446, 248, 0, 0, 0, 0, 123, 35, 0, 13, 30, 40, 34, 100, 45, 113, 63, 0, 0, 18, 2, 0);
INSERT INTO public.player_stats VALUES (251, 30, 2489, 0, 1, 3, 8, 1, 0, 3, 1682, 2923, 2680, 1, 0, 506, 395, 1, 587, 325, 0, 0, 1, 2, 115, 13, 1, 66, 56, 16, 87, 87, 54, 165, 119, 0, 1, 19, 1, 0);
INSERT INTO public.player_stats VALUES (19, 28, 2336, 0, 5, 22, 1, 3, 1, 3, 1489, 890, 721, 23, 3, 284, 197, 1, 191, 95, 0, 0, 3, 2, 121, 33, 2, 74, 22, 14, 85, 237, 102, 37, 19, 0, 1, 39, 8, 0);
INSERT INTO public.player_stats VALUES (115, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (298, 34, 2812, 1, 0, 12, 16, 1, 0, 1, 1948, 444, 305, 69, 14, 236, 143, 4, 283, 170, 0, 1, 14, 11, 85, 6, 3, 184, 11, 0, 42, 224, 104, 53, 18, 0, 0, 23, 4, 0);
INSERT INTO public.player_stats VALUES (204, 4, 107, 0, 0, 2, 0, 0, 0, 0, 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 6, 0, 0, 0, 0, 0, 0, 2, 1, 0);
INSERT INTO public.player_stats VALUES (329, 35, 2607, 5, 5, 38, 17, 2, 2, 2, 1954, 854, 734, 15, 9, 363, 295, 3, 377, 209, 2, 3, 17, 22, 109, 22, 9, 0, 11, 2, 95, 218, 107, 25, 10, 0, 0, 62, 6, 0);
INSERT INTO public.player_stats VALUES (433, 28, 2509, 0, 0, 0, 0, 0, 0, 0, 1095, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 31, 0, 0, 1, 0, 0, 0, 0, 29, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (244, 33, 2492, 0, 0, 15, 24, 2, 1, 3, 2129, 632, 491, 76, 13, 350, 250, 3, 283, 206, 3, 4, 17, 10, 89, 13, 6, 42, 6, 1, 39, 194, 91, 61, 24, 0, 1, 11, 3, 1);
INSERT INTO public.player_stats VALUES (73, 10, 900, 0, 0, 0, 0, 0, 0, 0, 425, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 3, 0, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (236, 35, 1938, 10, 4, 57, 51, 6, 1, 5, 971, 1310, 1089, 77, 20, 655, 505, 22, 555, 274, 3, 3, 44, 27, 106, 24, 1, 16, 11, 1, 0, 258, 145, 9, 2, 0, 0, 20, 5, 0);
INSERT INTO public.player_stats VALUES (511, 19, 748, 0, 2, 10, 0, 1, 0, 1, 696, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 25, 0, 0, 14, 0, 0, 0, 0, 0, 0, 12, 4, 0);
INSERT INTO public.player_stats VALUES (396, 33, 1710, 3, 3, 34, 4, 5, 0, 0, 1367, 718, 592, 16, 3, 213, 165, 4, 161, 76, 0, 0, 6, 3, 89, 36, 1, 8, 18, 5, 39, 158, 75, 17, 4, 0, 0, 18, 1, 1);
INSERT INTO public.player_stats VALUES (12, 30, 1118, 5, 0, 34, 12, 8, 0, 12, 412, 348, 286, 33, 6, 180, 137, 3, 151, 69, 1, 0, 9, 6, 50, 21, 0, 11, 5, 2, 21, 102, 43, 17, 7, 0, 0, 27, 8, 0);
INSERT INTO public.player_stats VALUES (402, 26, 1194, 6, 3, 51, 3, 14, 3, 1, 536, 979, 850, 25, 9, 266, 206, 2, 291, 170, 0, 1, 3, 4, 109, 22, 1, 6, 21, 8, 14, 198, 108, 35, 21, 0, 0, 23, 2, 0);
INSERT INTO public.player_stats VALUES (281, 36, 2496, 6, 6, 67, 10, 8, 1, 4, 1661, 505, 417, 46, 11, 226, 168, 8, 205, 98, 2, 1, 9, 10, 76, 23, 8, 14, 6, 0, 38, 126, 55, 20, 3, 0, 0, 44, 6, 0);
INSERT INTO public.player_stats VALUES (384, 6, 104, 0, 0, 5, 0, 1, 1, 0, 52, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 3, 0, 0);
INSERT INTO public.player_stats VALUES (177, 18, 360, 1, 2, 17, 0, 0, 1, 1, 350, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 3, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 1, 0);
INSERT INTO public.player_stats VALUES (399, 31, 2565, 1, 2, 19, 5, 2, 0, 0, 2221, 1401, 1220, 7, 4, 400, 306, 2, 280, 124, 0, 1, 5, 5, 194, 0, 11, 125, 48, 9, 40, 349, 196, 40, 25, 0, 0, 27, 5, 0);
INSERT INTO public.player_stats VALUES (364, 13, 488, 0, 0, 1, 0, 0, 0, 0, 470, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 27, 0, 0, 12, 0, 0, 0, 0, 0, 1, 9, 2, 0);
INSERT INTO public.player_stats VALUES (410, 1, 10, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (360, 9, 519, 0, 0, 3, 0, 1, 0, 0, 491, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 1, 19, 0, 0, 13, 0, 0, 0, 0, 0, 0, 2, 1, 0);
INSERT INTO public.player_stats VALUES (74, 18, 833, 0, 0, 4, 0, 1, 0, 1, 765, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 2, 17, 0, 0, 31, 0, 0, 0, 0, 0, 0, 9, 2, 0);
INSERT INTO public.player_stats VALUES (523, 36, 2410, 0, 5, 71, 0, 11, 2, 10, 1315, 517, 435, 15, 3, 102, 67, 0, 90, 43, 0, 0, 1, 1, 42, 49, 4, 7, 21, 6, 39, 87, 44, 24, 13, 0, 0, 48, 2, 0);
INSERT INTO public.player_stats VALUES (128, 38, 3377, 29, 18, 130, 22, 24, 6, 18, 1864, 769, 691, 81, 21, 274, 232, 2, 435, 231, 0, 0, 26, 14, 138, 67, 8, 5, 4, 1, 21, 435, 194, 51, 11, 0, 0, 25, 1, 0);
INSERT INTO public.player_stats VALUES (253, 37, 3168, 0, 4, 20, 9, 1, 0, 0, 2462, 747, 618, 8, 0, 231, 175, 0, 130, 62, 0, 0, 3, 1, 104, 26, 11, 57, 26, 10, 69, 191, 97, 78, 48, 0, 0, 47, 6, 1);
INSERT INTO public.player_stats VALUES (474, 33, 2377, 3, 6, 45, 7, 2, 3, 1, 2321, 1094, 944, 10, 1, 170, 122, 2, 184, 93, 0, 0, 0, 2, 85, 15, 4, 48, 29, 12, 72, 104, 61, 76, 45, 0, 0, 11, 5, 0);
INSERT INTO public.player_stats VALUES (310, 37, 3330, 3, 0, 27, 1, 3, 1, 0, 3347, 972, 764, 97, 28, 327, 229, 2, 171, 105, 0, 0, 1, 5, 88, 5, 14, 190, 44, 9, 38, 171, 103, 87, 49, 0, 0, 17, 5, 0);
INSERT INTO public.player_stats VALUES (339, 1, 11, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (305, 20, 261, 0, 0, 0, 0, 0, 0, 0, 253, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 8, 0, 0, 12, 0, 0, 0, 0, 0, 0, 15, 0, 0);
INSERT INTO public.player_stats VALUES (246, 6, 504, 0, 0, 1, 0, 0, 0, 0, 450, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 28, 0, 0, 5, 0, 0, 0, 0, 0, 1, 3, 1, 0);
INSERT INTO public.player_stats VALUES (43, 33, 2667, 4, 0, 32, 23, 3, 0, 3, 2163, 264, 155, 4, 1, 115, 53, 1, 94, 46, 0, 0, 7, 4, 40, 34, 9, 0, 4, 2, 56, 146, 56, 204, 99, 0, 0, 27, 7, 0);
INSERT INTO public.player_stats VALUES (322, 1, 5, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (256, 1, 27, 0, 0, 1, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (14, 26, 2321, 0, 0, 0, 0, 0, 0, 0, 1017, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 16, 0, 0, 0, 0, 0, 0, 0, 26, 0, 1, 4, 0);
INSERT INTO public.player_stats VALUES (289, 31, 2741, 22, 3, 108, 6, 21, 4, 4, 696, 1032, 904, 9, 1, 119, 78, 0, 226, 108, 0, 0, 0, 0, 50, 27, 6, 22, 24, 18, 11, 70, 41, 107, 64, 0, 0, 24, 2, 0);
INSERT INTO public.player_stats VALUES (96, 33, 2227, 1, 0, 27, 1, 6, 2, 1, 1963, 1701, 1403, 6, 0, 321, 195, 6, 590, 321, 0, 0, 0, 7, 157, 25, 3, 22, 41, 20, 25, 105, 65, 121, 77, 0, 0, 15, 1, 0);
INSERT INTO public.player_stats VALUES (191, 20, 715, 1, 0, 15, 0, 0, 0, 0, 570, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 1, 5, 0, 0, 9, 0, 0, 0, 0, 0, 0, 5, 3, 0);
INSERT INTO public.player_stats VALUES (132, 2, 95, 0, 0, 0, 0, 0, 0, 0, 125, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0);
INSERT INTO public.player_stats VALUES (312, 15, 342, 3, 0, 12, 0, 3, 0, 0, 174, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 5, 0, 0, 0, 0, 0, 0, 6, 1, 0);
INSERT INTO public.player_stats VALUES (110, 29, 1513, 3, 6, 29, 6, 0, 0, 5, 1209, 2054, 1704, 13, 3, 429, 263, 0, 435, 225, 0, 0, 1, 1, 129, 59, 3, 2, 34, 26, 31, 80, 47, 116, 76, 0, 0, 10, 1, 0);
INSERT INTO public.player_stats VALUES (446, 11, 545, 2, 0, 2, 0, 0, 0, 0, 448, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 18, 0, 0, 6, 0, 0, 0, 0, 0, 0, 2, 1, 0);
INSERT INTO public.player_stats VALUES (180, 37, 3279, 5, 0, 40, 4, 8, 2, 3, 3194, 1182, 1039, 28, 4, 421, 350, 2, 275, 164, 0, 1, 2, 4, 94, 16, 11, 111, 22, 4, 58, 198, 111, 42, 22, 0, 0, 16, 2, 0);
INSERT INTO public.player_stats VALUES (41, 28, 1704, 4, 7, 57, 27, 5, 4, 5, 1425, 448, 288, 38, 5, 261, 163, 1, 207, 121, 3, 1, 14, 7, 83, 28, 4, 8, 5, 4, 17, 226, 107, 170, 90, 0, 0, 17, 2, 0);
INSERT INTO public.player_stats VALUES (105, 15, 967, 0, 0, 5, 6, 0, 0, 1, 909, 1495, 1353, 51, 8, 432, 362, 5, 524, 315, 0, 1, 11, 9, 135, 2, 0, 11, 19, 14, 17, 259, 134, 32, 11, 0, 0, 6, 3, 0);
INSERT INTO public.player_stats VALUES (102, 26, 2014, 0, 0, 15, 4, 2, 0, 0, 1900, 897, 795, 7, 3, 213, 171, 2, 211, 96, 0, 0, 4, 3, 122, 5, 5, 62, 27, 4, 19, 241, 128, 36, 18, 0, 0, 17, 3, 0);
INSERT INTO public.player_stats VALUES (536, 31, 2202, 6, 2, 45, 14, 0, 0, 0, 2206, 1236, 1045, 40, 7, 404, 322, 9, 399, 219, 0, 1, 8, 10, 179, 29, 4, 21, 28, 8, 69, 362, 193, 24, 15, 0, 0, 24, 5, 1);
INSERT INTO public.player_stats VALUES (344, 26, 1673, 1, 0, 9, 9, 2, 0, 6, 1479, 223, 171, 24, 5, 102, 78, 2, 121, 67, 0, 0, 3, 6, 38, 13, 7, 0, 2, 1, 35, 115, 47, 11, 4, 0, 0, 30, 4, 0);
INSERT INTO public.player_stats VALUES (301, 10, 682, 0, 0, 3, 0, 0, 0, 0, 602, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 22, 0, 0, 9, 0, 0, 0, 0, 0, 0, 2, 0, 0);
INSERT INTO public.player_stats VALUES (167, 11, 763, 1, 0, 9, 0, 2, 2, 0, 733, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 3, 21, 0, 0, 16, 0, 0, 0, 0, 0, 0, 13, 3, 0);
INSERT INTO public.player_stats VALUES (184, 9, 527, 2, 0, 8, 0, 0, 0, 1, 447, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 15, 2, 10, 0, 0, 9, 0, 0, 0, 0, 0, 0, 6, 0, 0);
INSERT INTO public.player_stats VALUES (98, 16, 1182, 7, 0, 49, 19, 3, 1, 10, 561, 788, 665, 76, 16, 296, 228, 4, 405, 223, 0, 1, 18, 13, 110, 19, 3, 3, 11, 2, 13, 315, 128, 33, 7, 0, 0, 15, 0, 0);
INSERT INTO public.player_stats VALUES (326, 3, 14, 0, 0, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (136, 28, 1779, 7, 2, 54, 1, 3, 1, 3, 1217, 836, 712, 1, 1, 106, 60, 1, 250, 105, 0, 0, 0, 0, 48, 31, 1, 7, 15, 16, 13, 32, 19, 57, 34, 0, 0, 5, 2, 0);
INSERT INTO public.player_stats VALUES (430, 28, 1891, 1, 2, 10, 6, 2, 1, 0, 1559, 1068, 942, 4, 2, 273, 228, 4, 254, 100, 0, 0, 2, 2, 121, 19, 3, 40, 40, 8, 30, 140, 59, 68, 36, 0, 0, 12, 3, 1);
INSERT INTO public.player_stats VALUES (518, 3, 73, 0, 0, 0, 0, 0, 0, 0, 77, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 1, 0, 0);
INSERT INTO public.player_stats VALUES (401, 27, 2269, 0, 0, 21, 5, 1, 0, 0, 2514, 1904, 1704, 7, 4, 540, 444, 8, 507, 242, 0, 1, 9, 9, 193, 1, 11, 70, 60, 10, 17, 284, 158, 40, 26, 0, 1, 12, 4, 0);
INSERT INTO public.player_stats VALUES (121, 29, 1770, 1, 8, 55, 6, 6, 1, 3, 1208, 1209, 1036, 7, 3, 191, 118, 0, 237, 127, 0, 0, 1, 1, 97, 38, 3, 9, 21, 37, 23, 90, 48, 172, 94, 0, 0, 17, 3, 0);
INSERT INTO public.player_stats VALUES (423, 13, 1099, 0, 0, 0, 0, 0, 0, 0, 516, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 14, 0, 0, 0, 0, 0, 0, 0, 18, 0, 1, 1, 0);
INSERT INTO public.player_stats VALUES (91, 1, 1, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (413, 18, 933, 0, 1, 7, 0, 0, 0, 0, 394, 781, 709, 1, 0, 98, 82, 0, 205, 99, 0, 0, 0, 3, 54, 13, 0, 12, 14, 9, 13, 76, 37, 40, 27, 0, 0, 4, 1, 0);
INSERT INTO public.player_stats VALUES (465, 36, 2195, 6, 2, 84, 30, 14, 3, 10, 1276, 750, 625, 55, 8, 366, 284, 2, 443, 241, 1, 0, 32, 19, 108, 48, 3, 10, 13, 0, 30, 238, 99, 27, 3, 0, 0, 12, 3, 0);
INSERT INTO public.player_stats VALUES (351, 4, 360, 0, 0, 0, 0, 0, 0, 0, 179, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (392, 26, 1901, 8, 6, 47, 6, 1, 0, 9, 1319, 799, 701, 2, 2, 178, 143, 3, 188, 87, 0, 0, 4, 4, 72, 35, 5, 16, 26, 7, 38, 155, 98, 54, 33, 0, 0, 21, 5, 0);
INSERT INTO public.player_stats VALUES (140, 34, 3060, 0, 0, 0, 0, 0, 0, 0, 1455, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 24, 0, 0, 2, 0, 0, 0, 0, 44, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (49, 8, 135, 0, 0, 6, 0, 1, 0, 0, 109, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 6, 0, 0, 0, 0, 0, 0, 2, 0, 0);
INSERT INTO public.player_stats VALUES (438, 4, 171, 0, 0, 2, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 8, 0, 0, 4, 0, 0, 0, 0, 0, 0, 4, 1, 0);
INSERT INTO public.player_stats VALUES (313, 36, 3024, 8, 10, 96, 15, 10, 3, 2, 2781, 1758, 1471, 18, 6, 705, 532, 22, 589, 254, 1, 2, 9, 15, 188, 43, 9, 30, 29, 10, 84, 426, 224, 38, 19, 0, 0, 32, 3, 2);
INSERT INTO public.player_stats VALUES (80, 24, 1497, 1, 0, 32, 6, 1, 1, 4, 1298, 833, 677, 5, 1, 93, 43, 2, 159, 64, 0, 0, 0, 0, 51, 10, 3, 48, 19, 13, 83, 90, 52, 90, 49, 0, 0, 20, 5, 0);
INSERT INTO public.player_stats VALUES (517, 7, 160, 0, 0, 5, 0, 0, 0, 0, 49, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 3, 1, 0);
INSERT INTO public.player_stats VALUES (321, 23, 1059, 1, 2, 15, 16, 0, 1, 0, 865, 1394, 1153, 17, 5, 397, 285, 4, 203, 85, 0, 0, 1, 0, 193, 5, 1, 8, 49, 20, 19, 211, 111, 84, 52, 0, 0, 8, 4, 0);
INSERT INTO public.player_stats VALUES (394, 33, 2813, 0, 3, 25, 13, 2, 2, 4, 2063, 299, 213, 8, 2, 165, 108, 1, 103, 71, 2, 3, 9, 6, 41, 21, 8, 64, 8, 0, 68, 116, 39, 54, 22, 0, 0, 40, 5, 0);
INSERT INTO public.player_stats VALUES (303, 5, 346, 0, 0, 3, 0, 0, 0, 1, 263, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 9, 0, 0, 6, 0, 0, 0, 0, 0, 0, 2, 0, 0);
INSERT INTO public.player_stats VALUES (35, 27, 1757, 1, 0, 15, 17, 4, 1, 2, 1356, 399, 311, 12, 2, 207, 149, 1, 128, 56, 1, 0, 11, 3, 55, 0, 2, 77, 7, 1, 30, 84, 51, 25, 5, 0, 0, 18, 7, 0);
INSERT INTO public.player_stats VALUES (209, 7, 314, 0, 0, 2, 0, 0, 0, 0, 260, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 15, 0, 0, 8, 0, 0, 0, 0, 0, 0, 5, 1, 0);
INSERT INTO public.player_stats VALUES (216, 32, 1392, 3, 0, 28, 22, 7, 0, 3, 644, 354, 261, 15, 2, 152, 103, 4, 178, 105, 0, 1, 16, 7, 58, 30, 2, 8, 1, 1, 14, 175, 80, 36, 14, 0, 0, 9, 2, 0);
INSERT INTO public.player_stats VALUES (408, 25, 1656, 0, 0, 15, 5, 0, 1, 3, 1150, 1244, 1081, 2, 1, 151, 84, 1, 296, 143, 0, 0, 2, 3, 77, 36, 2, 12, 40, 18, 46, 89, 58, 85, 59, 0, 0, 27, 5, 0);
INSERT INTO public.player_stats VALUES (127, 21, 1162, 0, 0, 5, 6, 2, 0, 1, 905, 352, 273, 25, 2, 192, 138, 5, 185, 109, 0, 0, 17, 6, 59, 4, 1, 43, 3, 0, 0, 116, 47, 15, 6, 0, 0, 9, 5, 0);
INSERT INTO public.player_stats VALUES (359, 20, 1754, 2, 1, 17, 2, 2, 0, 0, 1555, 688, 610, 11, 3, 186, 152, 0, 224, 104, 0, 1, 4, 3, 73, 3, 5, 54, 24, 8, 40, 150, 77, 17, 9, 0, 0, 22, 7, 0);
INSERT INTO public.player_stats VALUES (166, 7, 348, 0, 0, 1, 0, 0, 0, 0, 321, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 0, 0, 4, 0, 0, 0, 0, 0, 1, 3, 1, 0);
INSERT INTO public.player_stats VALUES (170, 29, 1789, 1, 2, 19, 12, 0, 0, 0, 1252, 1633, 1449, 31, 5, 421, 346, 2, 248, 143, 1, 1, 4, 3, 130, 25, 1, 15, 28, 16, 77, 190, 109, 89, 32, 0, 1, 41, 11, 0);
INSERT INTO public.player_stats VALUES (163, 17, 621, 1, 0, 20, 0, 3, 0, 1, 360, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 0, 4, 0, 0, 15, 0, 0, 0, 0, 0, 0, 16, 3, 0);
INSERT INTO public.player_stats VALUES (404, 29, 2128, 2, 0, 18, 6, 2, 1, 2, 1638, 764, 646, 40, 5, 196, 147, 0, 235, 120, 0, 0, 3, 3, 81, 3, 3, 91, 23, 8, 30, 159, 95, 40, 20, 0, 0, 16, 3, 0);
INSERT INTO public.player_stats VALUES (273, 37, 2848, 0, 1, 13, 2, 1, 0, 4, 2236, 1027, 822, 59, 13, 317, 244, 0, 331, 199, 1, 0, 3, 8, 190, 17, 4, 83, 33, 9, 115, 222, 123, 32, 13, 0, 0, 38, 3, 0);
INSERT INTO public.player_stats VALUES (428, 12, 842, 0, 0, 10, 0, 0, 0, 3, 648, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 2, 19, 0, 0, 31, 0, 0, 0, 0, 0, 0, 17, 3, 1);
INSERT INTO public.player_stats VALUES (86, 32, 2013, 4, 0, 32, 13, 6, 0, 13, 586, 1377, 1194, 63, 14, 405, 330, 3, 420, 225, 1, 3, 7, 12, 145, 33, 0, 6, 26, 6, 3, 356, 198, 52, 22, 0, 0, 17, 2, 0);
INSERT INTO public.player_stats VALUES (406, 2, 17, 0, 0, 1, 0, 0, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (415, 6, 175, 0, 0, 1, 0, 0, 0, 0, 136, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 3, 0, 0, 12, 0, 0, 0, 0, 0, 0, 2, 0, 0);
INSERT INTO public.player_stats VALUES (37, 2, 166, 0, 0, 0, 0, 0, 0, 0, 149, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (562, 3, 99, 0, 0, 0, 0, 0, 0, 0, 67, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 3, 1, 0);
INSERT INTO public.player_stats VALUES (453, 16, 697, 0, 0, 0, 0, 0, 0, 0, 454, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 36, 0, 0, 7, 0, 0, 0, 0, 0, 0, 8, 1, 0);
INSERT INTO public.player_stats VALUES (512, 34, 2769, 23, 0, 99, 14, 18, 3, 20, 1131, 1424, 1242, 20, 2, 517, 435, 6, 237, 132, 1, 1, 9, 2, 148, 55, 3, 17, 22, 6, 12, 303, 151, 54, 19, 0, 0, 27, 1, 0);
INSERT INTO public.player_stats VALUES (443, 34, 2444, 6, 5, 59, 41, 10, 1, 8, 1401, 997, 780, 58, 8, 506, 383, 9, 540, 305, 3, 2, 40, 26, 158, 38, 2, 5, 11, 9, 32, 392, 160, 144, 67, 0, 0, 20, 2, 0);
INSERT INTO public.player_stats VALUES (113, 38, 3282, 5, 0, 45, 41, 2, 1, 2, 2433, 1092, 807, 100, 23, 593, 421, 13, 501, 267, 9, 2, 30, 24, 156, 76, 5, 40, 14, 3, 83, 276, 144, 110, 35, 0, 0, 65, 7, 0);
INSERT INTO public.player_stats VALUES (449, 18, 357, 0, 0, 6, 0, 1, 0, 3, 109, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 12, 0, 1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 4, 1, 0);
INSERT INTO public.player_stats VALUES (516, 37, 3330, 1, 1, 23, 20, 4, 0, 5, 2421, 495, 326, 87, 17, 244, 152, 5, 251, 155, 0, 1, 13, 13, 92, 3, 13, 194, 11, 10, 39, 196, 92, 110, 46, 0, 2, 34, 11, 0);
INSERT INTO public.player_stats VALUES (42, 12, 334, 0, 0, 1, 0, 0, 0, 0, 205, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 4, 0, 0, 0, 0, 0, 0, 5, 2, 0);
INSERT INTO public.player_stats VALUES (45, 34, 2937, 4, 0, 40, 12, 4, 2, 4, 2360, 515, 410, 12, 3, 174, 121, 7, 226, 119, 1, 0, 11, 7, 79, 6, 10, 133, 12, 6, 36, 286, 116, 55, 18, 0, 0, 35, 9, 1);
INSERT INTO public.player_stats VALUES (304, 33, 1755, 9, 4, 63, 5, 6, 0, 5, 880, 616, 535, 47, 8, 193, 154, 1, 178, 91, 0, 1, 3, 6, 67, 23, 3, 11, 15, 0, 16, 110, 51, 16, 10, 0, 0, 15, 0, 0);
INSERT INTO public.player_stats VALUES (58, 35, 2379, 8, 12, 43, 4, 5, 3, 3, 1364, 569, 493, 12, 2, 273, 224, 3, 223, 134, 1, 1, 9, 5, 83, 37, 2, 29, 8, 4, 0, 141, 83, 20, 7, 0, 0, 11, 4, 0);
INSERT INTO public.player_stats VALUES (331, 32, 1074, 0, 2, 18, 11, 5, 0, 3, 582, 405, 292, 4, 0, 153, 101, 6, 91, 52, 0, 0, 3, 3, 57, 23, 0, 5, 6, 4, 30, 104, 36, 77, 23, 0, 0, 23, 4, 0);
INSERT INTO public.player_stats VALUES (556, 29, 2404, 4, 3, 45, 7, 4, 0, 7, 1478, 1574, 1357, 28, 6, 449, 342, 5, 444, 203, 0, 0, 5, 6, 200, 53, 7, 46, 25, 4, 57, 402, 193, 38, 11, 0, 0, 58, 10, 0);
INSERT INTO public.player_stats VALUES (217, 25, 1308, 0, 3, 4, 2, 0, 0, 2, 1427, 818, 715, 7, 2, 229, 189, 2, 232, 110, 0, 0, 4, 7, 88, 8, 2, 42, 19, 2, 38, 192, 90, 50, 19, 0, 0, 16, 1, 0);
INSERT INTO public.player_stats VALUES (238, 27, 2192, 0, 4, 11, 32, 0, 0, 0, 1907, 348, 216, 5, 1, 171, 93, 8, 215, 134, 2, 0, 26, 6, 68, 20, 7, 51, 2, 0, 58, 279, 99, 134, 58, 0, 0, 9, 3, 0);
INSERT INTO public.player_stats VALUES (60, 14, 304, 1, 0, 3, 0, 0, 0, 0, 241, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 14, 0, 0, 0, 0, 0, 0, 3, 0, 0);
INSERT INTO public.player_stats VALUES (164, 10, 900, 0, 0, 0, 0, 0, 0, 0, 380, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 5, 0, 0, 0, 0, 0, 0, 0, 12, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (198, 2, 20, 0, 0, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (232, 9, 151, 0, 0, 6, 0, 0, 0, 2, 88, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 1, 0, 0);
INSERT INTO public.player_stats VALUES (275, 28, 2520, 0, 0, 0, 0, 0, 0, 0, 975, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 8, 53, 0, 0, 0, 0, 0, 0, 0, 35, 0, 2, 2, 0);
INSERT INTO public.player_stats VALUES (442, 36, 2631, 4, 2, 35, 3, 3, 3, 2, 1923, 837, 737, 0, 0, 61, 33, 1, 195, 97, 0, 0, 0, 0, 43, 23, 10, 0, 15, 21, 51, 81, 46, 67, 35, 0, 0, 37, 5, 0);
INSERT INTO public.player_stats VALUES (454, 25, 786, 0, 0, 6, 0, 0, 1, 0, 455, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 2, 8, 0, 0, 27, 0, 0, 0, 0, 0, 0, 9, 2, 0);
INSERT INTO public.player_stats VALUES (334, 8, 414, 0, 0, 5, 0, 1, 0, 0, 315, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 25, 0, 0, 12, 0, 0, 0, 0, 0, 0, 5, 1, 0);
INSERT INTO public.player_stats VALUES (55, 37, 2842, 0, 1, 6, 18, 0, 0, 2, 2081, 949, 710, 14, 2, 284, 172, 0, 97, 36, 0, 1, 1, 1, 63, 39, 7, 94, 20, 21, 54, 158, 75, 176, 101, 0, 0, 6, 1, 0);
INSERT INTO public.player_stats VALUES (211, 14, 124, 1, 0, 4, 0, 0, 0, 1, 68, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 1, 0, 0, 2, 0, 0, 0, 0, 0, 0, 4, 0, 0);
INSERT INTO public.player_stats VALUES (120, 15, 959, 0, 1, 6, 46, 0, 0, 0, 587, 658, 507, 16, 3, 362, 256, 6, 268, 145, 2, 2, 24, 16, 55, 6, 1, 38, 3, 2, 25, 202, 67, 83, 27, 0, 0, 12, 2, 0);
INSERT INTO public.player_stats VALUES (139, 38, 2507, 6, 11, 44, 19, 6, 1, 18, 1216, 809, 655, 76, 21, 429, 331, 9, 413, 209, 2, 3, 20, 15, 97, 43, 3, 20, 7, 2, 19, 271, 141, 16, 8, 0, 0, 9, 1, 0);
INSERT INTO public.player_stats VALUES (471, 31, 2201, 5, 2, 37, 4, 1, 2, 8, 1116, 2137, 1926, 8, 1, 277, 232, 0, 560, 332, 0, 0, 4, 2, 168, 23, 3, 12, 20, 17, 22, 154, 100, 77, 44, 0, 0, 12, 2, 0);
INSERT INTO public.player_stats VALUES (258, 36, 2976, 20, 3, 68, 2, 15, 1, 28, 827, 657, 562, 26, 8, 239, 189, 8, 119, 55, 0, 0, 2, 1, 62, 28, 1, 28, 7, 5, 6, 55, 22, 8, 2, 0, 0, 25, 1, 0);
INSERT INTO public.player_stats VALUES (549, 8, 275, 0, 0, 0, 0, 0, 0, 0, 156, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 8, 0, 0, 0, 0, 0, 0, 2, 0, 0);
INSERT INTO public.player_stats VALUES (290, 37, 2742, 2, 6, 40, 7, 0, 0, 4, 2006, 868, 715, 33, 6, 238, 176, 1, 194, 128, 0, 0, 3, 3, 84, 49, 2, 68, 21, 8, 92, 153, 83, 38, 18, 0, 0, 49, 10, 0);
INSERT INTO public.player_stats VALUES (340, 2, 28, 0, 0, 0, 0, 0, 0, 0, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (126, 4, 135, 0, 0, 1, 0, 0, 0, 0, 90, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 5, 0, 0, 0, 0, 0, 0, 1, 1, 0);
INSERT INTO public.player_stats VALUES (309, 13, 590, 0, 0, 1, 0, 0, 0, 0, 421, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 15, 3, 0);
INSERT INTO public.player_stats VALUES (84, 31, 840, 3, 1, 23, 0, 2, 1, 8, 399, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 12, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 24, 5, 0);
INSERT INTO public.player_stats VALUES (386, 38, 3420, 0, 0, 0, 0, 0, 0, 0, 1209, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13, 54, 0, 0, 1, 0, 0, 0, 0, 46, 0, 1, 4, 0);
INSERT INTO public.player_stats VALUES (62, 26, 893, 0, 0, 2, 0, 0, 0, 0, 467, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 3, 75, 0, 0, 22, 0, 0, 0, 0, 0, 0, 11, 5, 0);
INSERT INTO public.player_stats VALUES (272, 34, 2822, 7, 8, 61, 20, 3, 0, 7, 1739, 864, 651, 27, 4, 422, 296, 22, 381, 234, 4, 4, 22, 20, 119, 44, 3, 0, 6, 7, 43, 380, 160, 65, 13, 0, 0, 38, 9, 1);
INSERT INTO public.player_stats VALUES (524, 36, 3191, 2, 0, 25, 1, 2, 2, 0, 1995, 667, 624, 10, 4, 209, 191, 3, 178, 102, 1, 0, 2, 3, 53, 10, 11, 242, 7, 1, 53, 111, 81, 21, 11, 0, 0, 27, 6, 0);
INSERT INTO public.player_stats VALUES (458, 11, 772, 0, 0, 2, 0, 1, 0, 0, 574, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 38, 0, 0, 14, 0, 0, 0, 0, 0, 0, 9, 2, 0);
INSERT INTO public.player_stats VALUES (356, 35, 2590, 1, 3, 37, 35, 3, 1, 2, 1667, 390, 299, 3, 1, 183, 136, 1, 178, 102, 3, 4, 18, 12, 48, 21, 7, 120, 3, 2, 90, 178, 68, 58, 22, 0, 0, 24, 7, 0);
INSERT INTO public.player_stats VALUES (519, 34, 1970, 0, 1, 21, 8, 3, 0, 1, 1276, 1026, 850, 0, 0, 150, 79, 0, 159, 71, 0, 1, 0, 1, 85, 12, 3, 52, 27, 22, 86, 84, 57, 141, 101, 0, 0, 33, 9, 0);
INSERT INTO public.player_stats VALUES (382, 37, 3330, 5, 2, 29, 3, 4, 0, 2, 1434, 1589, 1368, 23, 6, 363, 290, 7, 381, 202, 0, 0, 0, 3, 149, 0, 13, 208, 34, 9, 51, 268, 165, 82, 51, 0, 0, 20, 4, 0);
INSERT INTO public.player_stats VALUES (242, 35, 3003, 2, 1, 11, 1, 1, 0, 2, 1812, 495, 418, 5, 0, 102, 70, 2, 81, 33, 0, 0, 0, 1, 46, 22, 11, 106, 11, 7, 55, 80, 41, 18, 12, 0, 0, 23, 5, 0);
INSERT INTO public.player_stats VALUES (539, 19, 281, 1, 0, 11, 0, 1, 0, 3, 175, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 4, 0, 0, 5, 0, 0, 0, 0, 0, 0, 6, 1, 0);
INSERT INTO public.player_stats VALUES (270, 35, 1904, 2, 0, 33, 3, 3, 1, 7, 1115, 1423, 1243, 11, 4, 381, 290, 2, 348, 144, 0, 0, 1, 5, 157, 18, 6, 60, 29, 13, 42, 214, 112, 42, 18, 0, 0, 53, 10, 0);
INSERT INTO public.player_stats VALUES (165, 26, 400, 1, 0, 10, 0, 4, 0, 1, 198, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 19, 0, 7, 0, 0, 6, 0, 0, 0, 0, 0, 0, 8, 0, 0);
INSERT INTO public.player_stats VALUES (553, 6, 146, 0, 0, 1, 0, 0, 0, 0, 98, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 12, 0, 0, 6, 0, 0, 0, 0, 0, 0, 1, 1, 0);
INSERT INTO public.player_stats VALUES (328, 30, 2700, 0, 0, 0, 0, 0, 0, 0, 1421, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 28, 0, 0, 0, 0, 0, 0, 0, 66, 0, 1, 2, 0);
INSERT INTO public.player_stats VALUES (374, 14, 356, 0, 2, 3, 0, 0, 0, 0, 333, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 5, 0, 0, 8, 0, 0, 0, 0, 0, 0, 8, 4, 0);
INSERT INTO public.player_stats VALUES (521, 4, 143, 0, 0, 2, 0, 0, 0, 0, 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 1, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (333, 5, 450, 0, 0, 0, 0, 0, 0, 0, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (245, 4, 329, 0, 0, 1, 0, 1, 0, 0, 270, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 21, 0, 0, 7, 0, 0, 0, 0, 0, 0, 3, 0, 0);
INSERT INTO public.player_stats VALUES (436, 10, 448, 0, 0, 11, 0, 2, 0, 1, 215, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 4, 0, 0, 3, 0, 0, 0, 0, 0, 0, 4, 1, 0);
INSERT INTO public.player_stats VALUES (420, 35, 1432, 2, 0, 29, 3, 10, 3, 8, 451, 770, 626, 0, 0, 137, 68, 1, 131, 61, 0, 0, 0, 0, 44, 26, 0, 9, 14, 14, 13, 29, 21, 66, 44, 0, 0, 16, 0, 0);
INSERT INTO public.player_stats VALUES (162, 8, 353, 0, 0, 0, 0, 0, 0, 0, 285, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 2, 1, 0);
INSERT INTO public.player_stats VALUES (460, 5, 240, 0, 0, 0, 0, 0, 0, 1, 79, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 7, 0, 0, 0, 0, 0, 0, 2, 0, 0);
INSERT INTO public.player_stats VALUES (419, 27, 2154, 1, 0, 10, 5, 1, 0, 0, 1414, 1628, 1477, 9, 0, 352, 281, 1, 307, 191, 0, 0, 0, 2, 63, 17, 3, 50, 16, 29, 49, 71, 46, 93, 55, 0, 0, 50, 12, 0);
INSERT INTO public.player_stats VALUES (427, 19, 1394, 1, 0, 4, 4, 0, 1, 1, 1115, 1095, 948, 1, 0, 174, 121, 0, 183, 69, 0, 0, 0, 1, 61, 3, 1, 49, 21, 26, 34, 94, 63, 126, 85, 0, 0, 13, 2, 2);
INSERT INTO public.player_stats VALUES (222, 17, 1073, 0, 1, 4, 4, 0, 0, 0, 715, 698, 573, 28, 5, 202, 150, 2, 144, 48, 0, 0, 0, 0, 73, 5, 1, 27, 23, 4, 19, 126, 69, 24, 11, 0, 0, 4, 0, 0);
INSERT INTO public.player_stats VALUES (318, 30, 2535, 2, 0, 5, 5, 1, 0, 0, 2087, 2265, 2004, 11, 5, 458, 332, 4, 770, 494, 0, 0, 1, 6, 131, 3, 3, 189, 24, 22, 36, 126, 73, 134, 83, 0, 0, 31, 7, 0);
INSERT INTO public.player_stats VALUES (151, 4, 135, 0, 0, 1, 0, 0, 0, 0, 67, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 1, 0, 0, 4, 0, 0, 0, 0, 0, 0, 3, 0, 0);
INSERT INTO public.player_stats VALUES (100, 2, 12, 0, 0, 0, 0, 0, 0, 0, 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (370, 32, 2018, 3, 0, 17, 10, 2, 2, 1, 1357, 483, 388, 32, 7, 171, 123, 3, 233, 115, 0, 0, 5, 3, 94, 18, 0, 28, 12, 2, 47, 230, 111, 122, 40, 0, 0, 20, 1, 0);
INSERT INTO public.player_stats VALUES (319, 3, 270, 0, 0, 0, 0, 0, 0, 0, 175, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (432, 26, 1406, 1, 0, 29, 27, 2, 2, 3, 661, 890, 719, 75, 11, 453, 345, 9, 447, 276, 2, 2, 15, 18, 99, 25, 0, 7, 14, 3, 22, 284, 120, 54, 27, 0, 0, 22, 2, 0);
INSERT INTO public.player_stats VALUES (15, 33, 2922, 0, 2, 20, 22, 0, 0, 2, 2149, 853, 687, 75, 15, 457, 333, 7, 360, 172, 2, 4, 13, 13, 104, 39, 2, 75, 9, 0, 44, 251, 115, 30, 6, 0, 0, 28, 5, 0);
INSERT INTO public.player_stats VALUES (395, 26, 1664, 1, 0, 10, 4, 2, 0, 0, 931, 2595, 2328, 13, 3, 306, 211, 3, 486, 266, 0, 0, 0, 5, 121, 13, 0, 23, 33, 24, 50, 137, 73, 139, 83, 0, 0, 0, 7, 0);
INSERT INTO public.player_stats VALUES (315, 1, 5, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (10, 36, 2919, 2, 4, 42, 44, 6, 0, 4, 1918, 949, 753, 59, 10, 432, 301, 14, 441, 277, 4, 4, 34, 23, 125, 36, 1, 0, 17, 1, 89, 352, 170, 42, 13, 0, 0, 46, 8, 0);
INSERT INTO public.player_stats VALUES (391, 25, 1044, 4, 0, 34, 17, 5, 1, 10, 494, 731, 648, 108, 34, 366, 315, 0, 406, 219, 0, 4, 23, 22, 81, 36, 0, 16, 9, 2, 7, 197, 89, 43, 12, 0, 0, 28, 4, 0);
INSERT INTO public.player_stats VALUES (261, 1, 12, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (7, 12, 385, 1, 0, 9, 0, 1, 0, 1, 161, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 0, 6, 0, 0, 6, 0, 0, 0, 0, 0, 0, 7, 1, 0);
INSERT INTO public.player_stats VALUES (147, 8, 306, 0, 0, 1, 0, 0, 0, 1, 138, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 8, 0, 0, 6, 0, 0, 0, 0, 0, 0, 1, 0, 1);
INSERT INTO public.player_stats VALUES (201, 24, 1468, 0, 1, 8, 7, 0, 0, 0, 1027, 2309, 2165, 3, 0, 522, 459, 0, 714, 397, 0, 0, 4, 0, 78, 5, 0, 40, 20, 20, 0, 47, 27, 71, 37, 0, 0, 19, 2, 0);
INSERT INTO public.player_stats VALUES (278, 2, 26, 0, 0, 1, 0, 0, 0, 0, 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0);
INSERT INTO public.player_stats VALUES (530, 2, 64, 0, 0, 0, 0, 0, 0, 0, 46, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 2, 1, 0);
INSERT INTO public.player_stats VALUES (112, 34, 2828, 1, 0, 20, 9, 2, 0, 0, 2522, 1840, 1631, 12, 2, 589, 472, 6, 455, 244, 1, 0, 3, 4, 138, 5, 3, 140, 35, 9, 0, 244, 144, 56, 28, 0, 0, 35, 9, 0);
INSERT INTO public.player_stats VALUES (131, 33, 1874, 2, 0, 28, 3, 2, 2, 2, 1004, 1025, 754, 105, 19, 306, 204, 0, 260, 158, 0, 2, 5, 8, 168, 55, 0, 16, 19, 12, 34, 222, 132, 41, 20, 0, 0, 0, 6, 0);
INSERT INTO public.player_stats VALUES (146, 10, 480, 0, 0, 3, 0, 0, 0, 1, 293, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 33, 0, 0, 21, 0, 0, 0, 0, 0, 0, 6, 1, 0);
INSERT INTO public.player_stats VALUES (263, 18, 682, 1, 0, 7, 0, 0, 1, 0, 447, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 14, 0, 0, 20, 0, 0, 0, 0, 0, 0, 11, 1, 0);
INSERT INTO public.player_stats VALUES (484, 30, 1555, 1, 0, 14, 4, 0, 0, 4, 1095, 846, 753, 2, 1, 203, 162, 2, 260, 110, 0, 0, 1, 2, 85, 5, 0, 46, 18, 6, 31, 146, 74, 14, 7, 0, 0, 15, 4, 0);
INSERT INTO public.player_stats VALUES (483, 1, 13, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (447, 6, 540, 0, 0, 0, 0, 0, 0, 0, 273, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 15, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (193, 28, 1743, 0, 0, 1, 3, 0, 0, 0, 1329, 737, 542, 56, 15, 276, 167, 3, 144, 94, 0, 1, 1, 5, 75, 11, 2, 47, 25, 4, 16, 147, 86, 22, 11, 0, 1, 17, 1, 0);
INSERT INTO public.player_stats VALUES (557, 17, 1330, 0, 0, 5, 3, 0, 0, 0, 1194, 320, 249, 22, 2, 93, 65, 2, 90, 50, 0, 0, 1, 1, 57, 0, 3, 79, 13, 5, 17, 130, 52, 37, 19, 0, 0, 17, 5, 0);
INSERT INTO public.player_stats VALUES (221, 1, 90, 0, 0, 0, 0, 0, 0, 0, 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (174, 33, 2179, 0, 3, 54, 29, 9, 4, 12, 916, 2020, 1647, 85, 11, 864, 647, 31, 479, 245, 0, 3, 17, 16, 213, 17, 1, 10, 26, 6, 39, 307, 151, 52, 23, 0, 0, 27, 5, 0);
INSERT INTO public.player_stats VALUES (363, 18, 1420, 1, 0, 16, 13, 3, 1, 2, 1418, 1059, 992, 8, 1, 344, 310, 2, 281, 124, 1, 2, 10, 6, 97, 5, 2, 52, 7, 9, 35, 146, 76, 28, 14, 0, 0, 14, 3, 0);
INSERT INTO public.player_stats VALUES (504, 3, 31, 0, 0, 1, 0, 0, 0, 1, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (75, 32, 2391, 7, 4, 47, 1, 5, 0, 5, 1424, 953, 841, 19, 4, 307, 261, 0, 278, 162, 0, 0, 0, 5, 111, 74, 5, 9, 22, 5, 45, 204, 126, 26, 13, 0, 0, 48, 3, 0);
INSERT INTO public.player_stats VALUES (172, 25, 1931, 0, 0, 5, 5, 0, 0, 3, 1468, 1373, 1151, 66, 12, 366, 295, 4, 316, 195, 0, 2, 8, 8, 167, 19, 0, 28, 37, 8, 75, 205, 104, 59, 38, 0, 1, 29, 2, 0);
INSERT INTO public.player_stats VALUES (89, 25, 1790, 1, 2, 10, 20, 0, 0, 2, 1525, 282, 179, 6, 1, 155, 86, 0, 100, 52, 0, 0, 8, 1, 35, 32, 2, 56, 7, 2, 47, 113, 41, 170, 86, 0, 1, 21, 2, 1);
INSERT INTO public.player_stats VALUES (542, 27, 2206, 9, 3, 60, 23, 12, 0, 5, 750, 1243, 1066, 24, 6, 475, 385, 5, 274, 163, 2, 2, 11, 19, 133, 51, 2, 23, 9, 5, 18, 194, 83, 42, 19, 0, 1, 36, 0, 0);
INSERT INTO public.player_stats VALUES (78, 7, 630, 0, 0, 0, 0, 0, 0, 0, 241, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (65, 24, 2160, 0, 0, 0, 0, 0, 0, 0, 1016, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 33, 0, 0, 0, 0, 0, 0, 0, 37, 0, 0, 1, 0);
INSERT INTO public.player_stats VALUES (462, 31, 1816, 9, 7, 39, 4, 5, 1, 4, 1583, 1277, 1042, 1, 0, 263, 133, 2, 235, 128, 0, 1, 0, 4, 98, 25, 0, 17, 41, 41, 31, 153, 96, 138, 103, 0, 0, 32, 6, 0);
INSERT INTO public.player_stats VALUES (416, 10, 843, 0, 0, 7, 0, 0, 0, 0, 699, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 70, 0, 0, 7, 0, 0, 0, 0, 0, 0, 9, 0, 0);
INSERT INTO public.player_stats VALUES (16, 27, 1206, 0, 1, 12, 3, 0, 1, 0, 959, 980, 811, 82, 23, 286, 219, 2, 189, 107, 0, 2, 2, 7, 104, 19, 1, 21, 25, 4, 39, 155, 88, 67, 39, 0, 0, 20, 3, 0);
INSERT INTO public.player_stats VALUES (72, 13, 913, 2, 0, 23, 4, 1, 0, 1, 453, 647, 559, 13, 3, 179, 144, 0, 149, 67, 0, 0, 0, 3, 68, 15, 1, 8, 17, 2, 16, 127, 73, 59, 34, 0, 0, 14, 2, 0);
INSERT INTO public.player_stats VALUES (337, 13, 1018, 0, 2, 6, 15, 1, 0, 0, 916, 558, 446, 13, 4, 241, 181, 5, 101, 55, 1, 0, 2, 1, 86, 5, 1, 38, 15, 5, 10, 169, 77, 117, 60, 0, 0, 10, 4, 0);
INSERT INTO public.player_stats VALUES (150, 10, 361, 0, 1, 3, 0, 0, 0, 3, 156, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 5, 0, 0, 2, 0, 0, 0, 0, 0, 0, 3, 0, 0);
INSERT INTO public.player_stats VALUES (61, 36, 1913, 3, 0, 34, 3, 5, 1, 2, 1341, 1359, 1214, 3, 0, 226, 167, 4, 447, 281, 0, 0, 0, 0, 62, 22, 1, 24, 10, 11, 49, 64, 42, 48, 19, 0, 0, 34, 6, 0);
INSERT INTO public.player_stats VALUES (158, 33, 2608, 2, 0, 39, 9, 0, 3, 1, 2333, 1308, 1155, 80, 22, 359, 292, 0, 316, 179, 0, 1, 5, 5, 147, 18, 5, 73, 37, 5, 66, 196, 104, 73, 46, 0, 0, 25, 5, 0);
INSERT INTO public.player_stats VALUES (51, 16, 1251, 0, 0, 5, 13, 0, 0, 0, 984, 325, 248, 8, 3, 125, 91, 2, 114, 67, 2, 0, 9, 7, 35, 2, 2, 46, 2, 0, 10, 115, 40, 126, 31, 0, 0, 0, 1, 0);
INSERT INTO public.player_stats VALUES (547, 15, 500, 4, 1, 17, 0, 6, 0, 3, 194, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 0, 8, 0, 0, 5, 0, 0, 0, 0, 0, 0, 7, 2, 0);
INSERT INTO public.player_stats VALUES (288, 26, 1653, 2, 0, 22, 19, 0, 0, 1, 1362, 140, 92, 1, 0, 68, 40, 3, 46, 17, 1, 0, 3, 2, 14, 20, 2, 37, 5, 2, 40, 91, 47, 130, 67, 0, 0, 34, 9, 0);
INSERT INTO public.player_stats VALUES (468, 4, 195, 0, 0, 2, 0, 0, 0, 0, 177, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 6, 0, 0, 4, 0, 0, 0, 0, 0, 0, 2, 2, 0);
INSERT INTO public.player_stats VALUES (300, 30, 2116, 7, 9, 57, 7, 7, 4, 12, 1217, 528, 437, 62, 10, 235, 178, 6, 279, 177, 0, 1, 10, 11, 83, 32, 2, 16, 11, 2, 17, 214, 87, 24, 9, 0, 0, 6, 1, 0);
INSERT INTO public.player_stats VALUES (367, 18, 508, 0, 3, 8, 0, 2, 0, 5, 326, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 6, 0, 0, 6, 0, 0, 0, 0, 0, 0, 3, 0, 0);
INSERT INTO public.player_stats VALUES (200, 3, 10, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0);
INSERT INTO public.player_stats VALUES (357, 16, 849, 1, 0, 13, 0, 3, 0, 1, 412, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 17, 0, 5, 0, 0, 14, 0, 0, 0, 0, 0, 0, 2, 0, 0);
INSERT INTO public.player_stats VALUES (491, 28, 1405, 2, 0, 11, 0, 0, 0, 0, 1087, 320, 249, 18, 4, 121, 88, 3, 88, 54, 0, 1, 0, 3, 50, 15, 1, 35, 15, 5, 49, 89, 39, 14, 3, 0, 0, 28, 7, 0);
INSERT INTO public.player_stats VALUES (291, 18, 823, 0, 0, 5, 0, 0, 0, 0, 698, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 36, 0, 0, 11, 0, 0, 0, 0, 0, 0, 4, 3, 0);
INSERT INTO public.player_stats VALUES (90, 36, 3154, 2, 5, 16, 5, 1, 0, 5, 2388, 1503, 1244, 76, 16, 499, 382, 5, 413, 251, 1, 1, 4, 12, 174, 22, 5, 111, 66, 11, 70, 259, 160, 56, 23, 0, 1, 25, 1, 0);
INSERT INTO public.player_stats VALUES (161, 26, 2259, 0, 0, 0, 0, 0, 0, 0, 1116, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 25, 0, 0, 2, 0, 0, 0, 0, 41, 1, 0, 0, 0);
INSERT INTO public.player_stats VALUES (64, 10, 162, 0, 0, 4, 0, 0, 0, 0, 158, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 5, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 2, 0);
INSERT INTO public.player_stats VALUES (509, 31, 1404, 1, 0, 25, 10, 4, 1, 0, 842, 960, 770, 20, 8, 286, 193, 9, 133, 59, 0, 0, 3, 2, 103, 14, 0, 19, 14, 10, 16, 164, 102, 58, 39, 0, 0, 26, 6, 0);
INSERT INTO public.player_stats VALUES (317, 19, 780, 1, 0, 14, 0, 2, 2, 4, 417, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 0, 6, 0, 0, 13, 0, 0, 0, 0, 0, 0, 9, 2, 0);
INSERT INTO public.player_stats VALUES (532, 15, 270, 1, 2, 14, 0, 2, 1, 0, 151, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 4, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (130, 28, 1781, 0, 1, 12, 7, 0, 0, 4, 1287, 1289, 1061, 35, 2, 450, 344, 7, 387, 189, 1, 2, 10, 9, 207, 15, 0, 41, 31, 9, 50, 375, 185, 87, 57, 0, 0, 42, 7, 1);
INSERT INTO public.player_stats VALUES (34, 31, 2126, 2, 0, 16, 11, 3, 1, 0, 1376, 1001, 914, 16, 5, 385, 341, 2, 244, 129, 3, 2, 7, 5, 75, 7, 1, 56, 11, 2, 60, 130, 61, 26, 6, 0, 0, 25, 5, 0);
INSERT INTO public.player_stats VALUES (117, 21, 387, 1, 0, 12, 0, 3, 0, 0, 174, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 11, 0, 5, 0, 0, 7, 0, 0, 0, 0, 0, 0, 4, 0, 0);
INSERT INTO public.player_stats VALUES (142, 23, 1155, 0, 0, 8, 7, 0, 0, 2, 735, 1118, 963, 3, 0, 130, 73, 0, 345, 132, 0, 0, 0, 3, 68, 7, 1, 0, 40, 12, 36, 70, 43, 90, 64, 0, 0, 18, 6, 0);
INSERT INTO public.player_stats VALUES (9, 24, 1440, 1, 2, 15, 26, 2, 0, 0, 1088, 371, 257, 11, 1, 137, 80, 1, 105, 57, 1, 0, 14, 6, 39, 9, 4, 19, 5, 4, 24, 108, 52, 107, 51, 0, 0, 17, 2, 1);
INSERT INTO public.player_stats VALUES (534, 34, 2979, 0, 8, 87, 0, 8, 1, 10, 1411, 1071, 946, 3, 0, 101, 60, 0, 232, 112, 0, 0, 0, 1, 79, 77, 5, 21, 26, 13, 41, 106, 62, 54, 28, 0, 0, 20, 1, 0);
INSERT INTO public.player_stats VALUES (485, 27, 1831, 0, 0, 5, 33, 0, 0, 0, 1347, 420, 286, 26, 5, 199, 121, 7, 152, 93, 3, 1, 16, 9, 68, 11, 1, 82, 2, 4, 47, 172, 65, 171, 64, 0, 0, 16, 3, 0);
INSERT INTO public.player_stats VALUES (33, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (361, 33, 2037, 0, 0, 18, 3, 3, 0, 3, 1575, 558, 434, 14, 4, 179, 110, 0, 134, 82, 0, 0, 0, 0, 42, 0, 2, 123, 12, 4, 35, 83, 38, 51, 28, 0, 0, 17, 4, 1);
INSERT INTO public.player_stats VALUES (239, 2, 47, 0, 0, 1, 0, 0, 0, 0, 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (383, 33, 2384, 4, 0, 41, 30, 1, 0, 6, 1933, 826, 711, 32, 11, 459, 378, 2, 399, 193, 2, 2, 22, 21, 105, 51, 3, 34, 7, 0, 66, 292, 122, 52, 14, 0, 0, 53, 10, 0);
INSERT INTO public.player_stats VALUES (308, 12, 139, 0, 0, 4, 0, 0, 1, 0, 111, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (264, 14, 1161, 0, 0, 0, 0, 0, 0, 0, 581, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 14, 0, 0, 0, 0, 0, 0, 0, 21, 0, 2, 2, 0);
INSERT INTO public.player_stats VALUES (32, 38, 3349, 0, 1, 13, 4, 4, 0, 2, 2424, 372, 312, 1, 0, 50, 23, 0, 49, 12, 0, 0, 0, 0, 26, 4, 6, 210, 16, 10, 39, 30, 12, 46, 26, 0, 0, 23, 5, 0);
INSERT INTO public.player_stats VALUES (508, 2, 71, 0, 0, 1, 0, 0, 0, 1, 36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 1, 0);
INSERT INTO public.player_stats VALUES (355, 14, 844, 1, 1, 19, 0, 5, 1, 4, 326, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 19, 0, 2, 0, 0, 2, 0, 0, 0, 0, 0, 0, 12, 1, 0);
INSERT INTO public.player_stats VALUES (207, 32, 2601, 5, 3, 75, 3, 7, 6, 18, 1508, 2153, 1941, 10, 4, 605, 494, 12, 488, 214, 0, 0, 5, 8, 229, 93, 2, 8, 49, 10, 38, 345, 200, 56, 36, 0, 0, 39, 2, 1);
INSERT INTO public.player_stats VALUES (327, 18, 788, 3, 2, 16, 0, 0, 2, 10, 293, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 0, 16, 0, 0, 4, 0, 0, 0, 0, 0, 0, 21, 2, 0);
INSERT INTO public.player_stats VALUES (21, 15, 662, 0, 0, 3, 0, 0, 0, 1, 488, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 1, 20, 0, 0, 21, 0, 0, 0, 0, 0, 0, 5, 1, 0);
INSERT INTO public.player_stats VALUES (510, 35, 2570, 9, 0, 55, 2, 6, 1, 4, 1337, 1177, 1075, 0, 0, 102, 70, 2, 219, 119, 0, 0, 1, 0, 41, 15, 5, 84, 11, 7, 46, 43, 30, 70, 42, 0, 0, 47, 8, 0);
INSERT INTO public.player_stats VALUES (88, 22, 1061, 0, 0, 7, 1, 0, 0, 0, 769, 199, 139, 46, 7, 73, 46, 0, 88, 63, 0, 0, 5, 6, 50, 8, 0, 36, 10, 1, 22, 69, 33, 29, 8, 0, 1, 22, 5, 0);
INSERT INTO public.player_stats VALUES (17, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (29, 33, 2484, 0, 0, 10, 1, 0, 0, 0, 1723, 1338, 1245, 0, 0, 226, 191, 5, 280, 118, 0, 0, 3, 5, 194, 21, 5, 29, 37, 8, 91, 235, 141, 8, 2, 0, 0, 36, 7, 0);
INSERT INTO public.player_stats VALUES (1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (179, 10, 232, 0, 0, 2, 0, 0, 0, 0, 133, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 2, 0, 0, 8, 0, 0, 0, 0, 0, 0, 2, 2, 0);
INSERT INTO public.player_stats VALUES (522, 1, 6, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0);
INSERT INTO public.player_stats VALUES (11, 15, 969, 0, 0, 5, 8, 0, 0, 2, 679, 1211, 1086, 3, 1, 184, 145, 4, 340, 205, 0, 0, 0, 0, 90, 0, 1, 51, 21, 3, 15, 77, 47, 69, 42, 0, 2, 0, 2, 0);
INSERT INTO public.player_stats VALUES (293, 2, 180, 0, 0, 0, 0, 0, 0, 0, 76, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (538, 2, 46, 0, 0, 1, 0, 0, 0, 0, 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (330, 16, 1411, 1, 0, 7, 20, 0, 0, 1, 1201, 1778, 1489, 45, 9, 670, 499, 14, 415, 181, 0, 1, 8, 16, 156, 4, 4, 89, 13, 7, 30, 293, 144, 48, 15, 0, 0, 7, 3, 0);
INSERT INTO public.player_stats VALUES (25, 29, 987, 2, 4, 27, 1, 6, 0, 3, 525, 563, 478, 5, 1, 96, 73, 1, 78, 26, 0, 0, 0, 0, 53, 18, 0, 3, 13, 9, 16, 92, 51, 18, 11, 0, 0, 15, 1, 0);
INSERT INTO public.player_stats VALUES (206, 21, 650, 2, 0, 5, 0, 0, 0, 0, 294, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 10, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (529, 35, 1681, 2, 7, 22, 8, 2, 0, 1, 924, 1055, 821, 12, 5, 271, 169, 9, 155, 65, 0, 0, 2, 0, 154, 29, 0, 17, 42, 18, 39, 147, 77, 86, 45, 0, 0, 31, 3, 0);
INSERT INTO public.player_stats VALUES (285, 36, 2987, 3, 0, 35, 14, 2, 1, 1, 2154, 1010, 846, 16, 3, 376, 292, 7, 257, 125, 2, 1, 3, 7, 149, 51, 4, 32, 23, 7, 116, 263, 107, 107, 59, 0, 0, 70, 9, 1);
INSERT INTO public.player_stats VALUES (83, 35, 2599, 0, 0, 54, 29, 13, 3, 16, 793, 680, 551, 53, 12, 404, 317, 5, 275, 166, 2, 4, 19, 14, 78, 34, 1, 29, 14, 0, 10, 222, 92, 36, 8, 0, 0, 46, 4, 0);
INSERT INTO public.player_stats VALUES (205, 29, 2609, 0, 0, 0, 0, 0, 0, 0, 1085, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 25, 0, 0, 2, 0, 0, 0, 0, 48, 0, 4, 2, 0);
INSERT INTO public.player_stats VALUES (54, 17, 1363, 1, 3, 18, 7, 1, 0, 4, 854, 201, 148, 10, 3, 65, 38, 1, 42, 23, 0, 0, 5, 0, 35, 11, 1, 49, 6, 1, 51, 82, 37, 53, 29, 0, 0, 17, 4, 0);
INSERT INTO public.player_stats VALUES (343, 14, 1079, 2, 1, 22, 17, 5, 1, 3, 392, 1389, 1207, 35, 6, 757, 612, 25, 532, 271, 1, 2, 12, 17, 97, 12, 4, 17, 6, 0, 24, 172, 67, 15, 8, 0, 0, 19, 0, 0);
INSERT INTO public.player_stats VALUES (269, 1, 1, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (283, 33, 2600, 15, 6, 110, 4, 2, 2, 8, 1749, 1079, 958, 40, 9, 441, 372, 3, 290, 157, 0, 3, 1, 4, 70, 55, 3, 19, 15, 4, 38, 150, 73, 35, 15, 0, 0, 42, 4, 0);
INSERT INTO public.player_stats VALUES (381, 30, 2113, 2, 1, 10, 7, 0, 0, 2, 1578, 360, 299, 14, 3, 134, 95, 2, 80, 40, 1, 0, 3, 4, 29, 5, 5, 95, 13, 3, 38, 69, 36, 14, 6, 0, 1, 18, 6, 0);
INSERT INTO public.player_stats VALUES (255, 5, 65, 0, 0, 0, 0, 0, 0, 0, 60, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (44, 34, 2891, 0, 4, 18, 9, 1, 1, 4, 1817, 927, 813, 6, 2, 293, 240, 7, 133, 62, 0, 0, 1, 1, 114, 21, 4, 84, 29, 12, 62, 196, 107, 50, 27, 0, 0, 48, 8, 0);
INSERT INTO public.player_stats VALUES (189, 23, 805, 3, 0, 17, 0, 5, 0, 5, 588, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 14, 0, 7, 0, 0, 16, 0, 0, 0, 0, 0, 0, 16, 3, 0);
INSERT INTO public.player_stats VALUES (284, 3, 70, 0, 0, 1, 0, 0, 0, 1, 52, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0);
INSERT INTO public.player_stats VALUES (388, 37, 3127, 4, 7, 36, 3, 3, 1, 6, 2315, 743, 657, 18, 1, 194, 152, 4, 121, 53, 0, 1, 0, 2, 66, 47, 0, 66, 13, 5, 89, 56, 27, 33, 24, 0, 0, 0, 5, 1);
INSERT INTO public.player_stats VALUES (119, 25, 797, 2, 0, 7, 0, 0, 0, 0, 440, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 0, 16, 0, 0, 23, 0, 0, 0, 0, 0, 0, 4, 0, 0);
INSERT INTO public.player_stats VALUES (234, 7, 630, 0, 0, 0, 0, 0, 0, 0, 318, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (70, 29, 1682, 0, 0, 6, 3, 0, 1, 0, 1046, 1195, 1077, 18, 7, 325, 278, 1, 292, 144, 0, 0, 4, 4, 109, 2, 4, 70, 28, 7, 41, 212, 102, 44, 19, 0, 0, 26, 2, 0);
INSERT INTO public.player_stats VALUES (274, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (199, 24, 475, 0, 1, 9, 0, 1, 0, 0, 478, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 11, 0, 0, 11, 0, 0, 0, 0, 0, 0, 5, 1, 0);
INSERT INTO public.player_stats VALUES (250, 31, 2615, 0, 0, 7, 8, 1, 0, 4, 2110, 1616, 1256, 93, 23, 673, 470, 12, 350, 190, 1, 1, 11, 11, 132, 15, 8, 147, 31, 9, 61, 197, 98, 16, 3, 0, 0, 24, 7, 0);
INSERT INTO public.player_stats VALUES (23, 5, 442, 0, 0, 2, 0, 1, 1, 1, 306, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 14, 0, 0, 11, 0, 0, 0, 0, 0, 0, 6, 2, 0);
INSERT INTO public.player_stats VALUES (546, 4, 9, 0, 0, 0, 0, 0, 0, 0, 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0);
INSERT INTO public.player_stats VALUES (230, 4, 173, 0, 0, 2, 0, 0, 0, 0, 95, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 5, 0, 0, 0, 0, 0, 0, 3, 1, 0);
INSERT INTO public.player_stats VALUES (525, 26, 1825, 7, 10, 67, 2, 8, 0, 7, 1094, 643, 556, 1, 0, 55, 33, 1, 167, 69, 0, 0, 1, 0, 44, 40, 2, 6, 15, 14, 29, 58, 34, 45, 23, 0, 0, 15, 3, 0);


--
-- Name: club_club_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.club_club_id_seq', 20, true);


--
-- Name: nationality_nationality_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.nationality_nationality_id_seq', 64, true);


--
-- Name: player_player_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.player_player_id_seq', 564, true);


--
-- Name: club club_club_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.club
    ADD CONSTRAINT club_club_name_key UNIQUE (club_name);


--
-- Name: club club_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.club
    ADD CONSTRAINT club_pkey PRIMARY KEY (club_id);


--
-- Name: goalkeeper_stats goalkeeper_stats_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.goalkeeper_stats
    ADD CONSTRAINT goalkeeper_stats_pkey PRIMARY KEY (player_id);


--
-- Name: nationality nationality_country_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nationality
    ADD CONSTRAINT nationality_country_name_key UNIQUE (country_name);


--
-- Name: nationality nationality_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nationality
    ADD CONSTRAINT nationality_pkey PRIMARY KEY (nationality_id);


--
-- Name: player player_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.player
    ADD CONSTRAINT player_pkey PRIMARY KEY (player_id);


--
-- Name: player player_player_name_club_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.player
    ADD CONSTRAINT player_player_name_club_id_key UNIQUE (player_name, club_id);


--
-- Name: player_stats player_stats_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.player_stats
    ADD CONSTRAINT player_stats_pkey PRIMARY KEY (player_id);


--
-- Name: goalkeeper_stats goalkeeper_stats_player_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.goalkeeper_stats
    ADD CONSTRAINT goalkeeper_stats_player_id_fkey FOREIGN KEY (player_id) REFERENCES public.player(player_id) ON DELETE CASCADE;


--
-- Name: player player_club_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.player
    ADD CONSTRAINT player_club_id_fkey FOREIGN KEY (club_id) REFERENCES public.club(club_id) ON DELETE CASCADE;


--
-- Name: player player_nationality_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.player
    ADD CONSTRAINT player_nationality_id_fkey FOREIGN KEY (nationality_id) REFERENCES public.nationality(nationality_id);


--
-- Name: player_stats player_stats_player_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.player_stats
    ADD CONSTRAINT player_stats_player_id_fkey FOREIGN KEY (player_id) REFERENCES public.player(player_id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--


