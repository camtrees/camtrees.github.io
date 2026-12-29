--
-- PostgreSQL database cluster dump
--

-- Started on 2026-12-29 11:19:27 EST

\restrict 0Txw1TABCwXehYB2A435GfEYqe0XtTFmnSuryefYOCrr1sAB3RROJMLUpu7UJsQ

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Roles
--

CREATE ROLE cloud_admin;
ALTER ROLE cloud_admin WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS;
CREATE ROLE neon_extension_manager;
ALTER ROLE neon_extension_manager WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB NOLOGIN NOREPLICATION NOBYPASSRLS;
CREATE ROLE neon_service;
ALTER ROLE neon_service WITH NOSUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS;
CREATE ROLE neon_superuser;
ALTER ROLE neon_superuser WITH NOSUPERUSER INHERIT CREATEROLE CREATEDB NOLOGIN REPLICATION BYPASSRLS;
CREATE ROLE neondb_owner;
ALTER ROLE neondb_owner WITH NOSUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS;
CREATE ROLE token_roles;
ALTER ROLE token_roles WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB NOLOGIN NOREPLICATION NOBYPASSRLS;

--
-- User Configurations
--


--
-- Role memberships
--

GRANT neon_extension_manager TO neon_superuser WITH ADMIN OPTION, INHERIT TRUE GRANTED BY cloud_admin;
GRANT neon_superuser TO neon_service WITH INHERIT TRUE GRANTED BY cloud_admin;
GRANT neon_superuser TO neondb_owner WITH INHERIT TRUE GRANTED BY cloud_admin;
GRANT pg_create_subscription TO neon_superuser WITH ADMIN OPTION, INHERIT TRUE GRANTED BY cloud_admin;
GRANT pg_maintain TO neon_superuser WITH ADMIN OPTION, INHERIT TRUE, SET FALSE GRANTED BY cloud_admin;
GRANT pg_monitor TO neon_superuser WITH ADMIN OPTION, INHERIT TRUE GRANTED BY cloud_admin;
GRANT pg_read_all_data TO neon_superuser WITH ADMIN OPTION, INHERIT TRUE GRANTED BY cloud_admin;
GRANT pg_signal_autovacuum_worker TO neon_superuser WITH ADMIN OPTION, INHERIT TRUE, SET FALSE GRANTED BY cloud_admin;
GRANT pg_signal_backend TO neon_superuser WITH ADMIN OPTION, INHERIT TRUE GRANTED BY cloud_admin;
GRANT pg_write_all_data TO neon_superuser WITH ADMIN OPTION, INHERIT TRUE GRANTED BY cloud_admin;






\unrestrict 0Txw1TABCwXehYB2A435GfEYqe0XtTFmnSuryefYOCrr1sAB3RROJMLUpu7UJsQ

--
-- Databases
--

--
-- Database "template1" dump
--

\connect template1

--
-- PostgreSQL database dump
--

\restrict fY8enk5lYMdJSz6rSc7qQxOfknTU7byfwNXEEkxnRno0mIbaXnTnP9EW5FermLV

-- Dumped from database version 18.7 (70668ff2)
-- Dumped by pg_dump version 18.1 (Postgres.app)

-- Started on 2026-12-29 11:19:27 EST

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

-- Completed on 2026-12-29 11:19:30 EST

--
-- PostgreSQL database dump complete
--

\unrestrict fY8enk5lYMdJSz6rSc7qQxOfknTU7byfwNXEEkxnRno0mIbaXnTnP9EW5FermLV

--
-- Database "camtrees" dump
--

--
-- PostgreSQL database dump
--

\restrict Xct4hRQJsBHufvtSqRKpqqGuMFDwxCbeE8J9ar32ZngM6K57gke9Vp3mzcyYr77

-- Dumped from database version 18.7 (70668ff2)
-- Dumped by pg_dump version 18.1 (Postgres.app)

-- Started on 2026-12-29 11:19:30 EST

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 5410 (class 1262 OID 761856)
-- Name: camtrees; Type: DATABASE; Schema: -; Owner: neondb_owner
--

CREATE DATABASE camtrees WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.UTF-8';


ALTER DATABASE camtrees OWNER TO neondb_owner;

\unrestrict Xct4hRQJsBHufvtSqRKpqqGuMFDwxCbeE8J9ar32ZngM6K57gke9Vp3mzcyYr77
\connect camtrees
\restrict Xct4hRQJsBHufvtSqRKpqqGuMFDwxCbeE8J9ar32ZngM6K57gke9Vp3mzcyYr77

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 5411 (class 0 OID 0)
-- Name: camtrees; Type: DATABASE PROPERTIES; Schema: -; Owner: neondb_owner
--

ALTER DATABASE camtrees SET "TimeZone" TO 'America/New_York';


\unrestrict Xct4hRQJsBHufvtSqRKpqqGuMFDwxCbeE8J9ar32ZngM6K57gke9Vp3mzcyYr77
\connect camtrees
\restrict Xct4hRQJsBHufvtSqRKpqqGuMFDwxCbeE8J9ar32ZngM6K57gke9Vp3mzcyYr77

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 2 (class 3079 OID 761857)
-- Name: postgis; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS postgis WITH SCHEMA public;


--
-- TOC entry 5412 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION postgis; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION postgis IS 'PostGIS geometry and geography spatial types and functions';


--
-- TOC entry 3 (class 3079 OID 762939)
-- Name: tablefunc; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS tablefunc WITH SCHEMA public;


--
-- TOC entry 5413 (class 0 OID 0)
-- Dependencies: 3
-- Name: EXTENSION tablefunc; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION tablefunc IS 'functions that manipulate whole tables, including crosstab';


--
-- TOC entry 676 (class 1255 OID 762960)
-- Name: camtrees_add_care_action(text, text, text, text, date, text, text, text); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_add_care_action(p_epicollect_record_type text, p_care_action_type text, p_tree_number_min text, p_tree_number_max text, p_date date, p_volunteer_email text, p_sites text, p_note text) RETURNS integer
    LANGUAGE plpgsql
    AS $$

	DECLARE
		v_epicollect_record_type_id INTEGER;
		v_volunteer_id              INTEGER;
		v_care_action_id            INTEGER;
		v_site_name                 TEXT;
		v_site_id                   INTEGER;
		v_rows_added_inside_loop    INTEGER;
		v_total_rows_added          INTEGER := 0;
		
	BEGIN
		RAISE NOTICE '------------------------------------------------------------';
		RAISE NOTICE 'Processing EpiCollect "%" records...', p_epicollect_record_type;

		-- Get the epicollect_record_type_id
		SELECT id INTO v_epicollect_record_type_id
		FROM epicollect_record_type
		WHERE record_type = lower(p_epicollect_record_type);
		IF v_epicollect_record_type_id IS NULL THEN
			RAISE EXCEPTION 'epicollect_record_type not found: %', p_epicollect_record_type;
		END IF;
	
		-- Get the care_action_id
		SELECT id INTO v_care_action_id
		FROM tree_care_action_type
		WHERE care_action = lower(p_care_action_type);
		IF v_care_action_id IS NULL THEN
			RAISE EXCEPTION 'care_action_type not found: %', p_care_action_type;
		END IF;
	
		-- Get the volunteer_id
		SELECT id INTO v_volunteer_id
		FROM volunteer
		WHERE email = lower(p_volunteer_email);
		IF v_volunteer_id IS NULL THEN
			RAISE EXCEPTION 'volunteer_email not found: %', p_volunteer_email;
		END IF;
		
		-- Set empty p_note to NULL
		p_note := NULLIF(trim(p_note), '');
			
		-- Set 'NULL' p_note to NULL
		p_note := NULLIF(p_note, 'NULL');

		-- Loop through the comma-separated list of sites
		FOR v_site_name IN SELECT unnest(string_to_array(p_sites, ','))
		LOOP
			RAISE NOTICE 'Processing site: % ...', v_site_name;

			-- Get the site id
			SELECT id INTO v_site_id
			FROM site
			WHERE name = trim(v_site_name);
			IF v_site_id IS NULL THEN
				RAISE EXCEPTION 'site not found: %', v_site_name;
			END IF;
				
			-- Insert a row for each tree at the site
			INSERT INTO tree_care_action (
				epicollect_record_type_id,
				date,
				volunteer_id,
				care_action_id,
				note,
				tree_id
			)
			SELECT
				v_epicollect_record_type_id,
				p_date,
				v_volunteer_id,
				v_care_action_id,
				p_note,
				t.id
			FROM
				tree t
			WHERE
				t.site_id = v_site_id
				AND p_date >= t.date
				AND t.tag_id BETWEEN p_tree_number_min AND p_tree_number_max
			;
	
			-- For each site (LOOP) Get the number of rows added
			GET DIAGNOSTICS v_rows_added_inside_loop = ROW_COUNT;

			-- Increment the total rows added counter
			v_total_rows_added := v_total_rows_added + v_rows_added_inside_loop;

			RAISE NOTICE '    Care action added for % trees.', v_rows_added_inside_loop;
		END LOOP;
	
		RETURN v_total_rows_added;
	END;
	$$;


ALTER FUNCTION public.camtrees_add_care_action(p_epicollect_record_type text, p_care_action_type text, p_tree_number_min text, p_tree_number_max text, p_date date, p_volunteer_email text, p_sites text, p_note text) OWNER TO neondb_owner;

--
-- TOC entry 660 (class 1255 OID 1523712)
-- Name: camtrees_add_cc_tree(text, date, text, text, text, date, date, text, text, double precision, double precision, integer, text, text, text, text, text, text, text, text, text, text, text, text, text, text, boolean, text, text, text, text, integer, text, boolean, boolean, boolean, text); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_add_cc_tree(p_volunteer_email text, p_date date, p_tree_town text, p_tree_state text, p_epicollect_uuid text DEFAULT NULL::text, p_epicollect_created_at date DEFAULT NULL::date, p_epicollect_uploaded_at date DEFAULT NULL::date, p_tacf_tree_id text DEFAULT NULL::text, p_treesnap_tree_id text DEFAULT NULL::text, p_longitude double precision DEFAULT NULL::double precision, p_latitude double precision DEFAULT NULL::double precision, p_accuracy_gps_location integer DEFAULT NULL::integer, p_owner_last_name text DEFAULT NULL::text, p_owner_first_name text DEFAULT NULL::text, p_owner_phone_number text DEFAULT NULL::text, p_owner_email text DEFAULT NULL::text, p_alt_con_last_name text DEFAULT NULL::text, p_alt_con_first_name text DEFAULT NULL::text, p_alt_con_phone_number text DEFAULT NULL::text, p_alt_con_email text DEFAULT NULL::text, p_viewing_restriction text DEFAULT NULL::text, p_tree_street_address text DEFAULT NULL::text, p_how_to_find_tree text DEFAULT NULL::text, p_access_path text DEFAULT NULL::text, p_access_level text DEFAULT NULL::text, p_form text DEFAULT NULL::text, p_large_truck_access boolean DEFAULT NULL::boolean, p_pollination_method text DEFAULT NULL::text, p_harvest_method text DEFAULT NULL::text, p_sun_availability text DEFAULT NULL::text, p_tree_density text DEFAULT NULL::text, p_num_trees_nearby integer DEFAULT NULL::integer, p_planted_or_wild text DEFAULT NULL::text, p_planted_trees_nearby boolean DEFAULT NULL::boolean, p_leaf_collected boolean DEFAULT NULL::boolean, p_leaf_punch_collected boolean DEFAULT NULL::boolean, p_note text DEFAULT NULL::text) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_id integer;
    v_tree_town_id integer;
    v_viewing_restriction_id integer;
    v_access_path_id integer;
    v_access_level_id integer;
    v_form_id integer;
    v_pollination_method_id integer;
    v_harvest_method_id integer;
    v_sun_availability_id integer;
    v_tree_density_id integer;
    v_planted_or_wild_id integer;
    v_volunteer_id integer;
BEGIN
    IF (p_longitude IS NULL) <> (p_latitude IS NULL) THEN
        RAISE EXCEPTION 'Longitude and latitude must be supplied together';
    END IF;
    IF p_longitude IS NOT NULL AND
       (p_longitude NOT BETWEEN -180 AND 180 OR p_latitude NOT BETWEEN -90 AND 90) THEN
        RAISE EXCEPTION 'Invalid GPS coordinates: longitude=%, latitude=%', p_longitude, p_latitude;
    END IF;
    IF p_accuracy_gps_location IS NOT NULL AND p_accuracy_gps_location < 0 THEN
        RAISE EXCEPTION 'GPS accuracy must be nonnegative';
    END IF;
    IF p_longitude IS NULL AND p_accuracy_gps_location IS NOT NULL THEN
        RAISE EXCEPTION 'GPS accuracy requires a coordinate pair';
    END IF;

    -- The submitting volunteer must already exist.
    BEGIN
        SELECT v.id INTO STRICT v_volunteer_id
        FROM public.volunteer AS v
        WHERE LOWER(v.email) = LOWER(BTRIM(p_volunteer_email));
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE EXCEPTION 'Unknown volunteer email: %', p_volunteer_email;
        WHEN TOO_MANY_ROWS THEN
            RAISE EXCEPTION 'Ambiguous volunteer email: %', p_volunteer_email;
    END;

    IF NULLIF(BTRIM(p_tree_town), '') IS NULL OR NULLIF(BTRIM(p_tree_state), '') IS NULL THEN
        RAISE EXCEPTION 'Town and state are required when inserting a tree';
    END IF;

    -- Town names are resolved together with their state (code or full name).
    p_tree_town := NULLIF(BTRIM(p_tree_town), '');
    p_tree_state := NULLIF(BTRIM(p_tree_state), '');
    IF (p_tree_town IS NULL) <> (p_tree_state IS NULL) THEN
        RAISE EXCEPTION 'Town and state must be supplied together';
    END IF;
    IF p_tree_town IS NOT NULL THEN
        BEGIN
            SELECT t.id INTO STRICT v_tree_town_id
            FROM public.town AS t
            JOIN public.state AS s ON s.code = t.state_code
            WHERE LOWER(t.name) = LOWER(p_tree_town)
              AND (LOWER(s.code) = LOWER(p_tree_state)
                   OR LOWER(s.name) = LOWER(p_tree_state));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown town/state combination: %, %', p_tree_town, p_tree_state;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous town/state combination: %, %', p_tree_town, p_tree_state;
        END;
    END IF;

    -- Resolve viewing restriction only when provided.
    IF NULLIF(BTRIM(p_viewing_restriction), '') IS NOT NULL THEN
        BEGIN
            SELECT l.id INTO STRICT v_viewing_restriction_id
            FROM public.cc_tree_viewing_restriction_type AS l
            WHERE LOWER(l.viewing_restriction) = LOWER(BTRIM(p_viewing_restriction));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown viewing_restriction: %', p_viewing_restriction;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous viewing_restriction: %', p_viewing_restriction;
        END;
    END IF;

    -- Resolve access path only when provided.
    IF NULLIF(BTRIM(p_access_path), '') IS NOT NULL THEN
        BEGIN
            SELECT l.id INTO STRICT v_access_path_id
            FROM public.cc_tree_access_path_type AS l
            WHERE LOWER(l.access_path) = LOWER(BTRIM(p_access_path));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown access_path: %', p_access_path;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous access_path: %', p_access_path;
        END;
    END IF;

    -- Resolve access level only when provided.
    IF NULLIF(BTRIM(p_access_level), '') IS NOT NULL THEN
        BEGIN
            SELECT l.id INTO STRICT v_access_level_id
            FROM public.cc_tree_access_level_type AS l
            WHERE LOWER(l.access_level) = LOWER(BTRIM(p_access_level));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown access_level: %', p_access_level;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous access_level: %', p_access_level;
        END;
    END IF;

    -- Resolve form only when provided.
    IF NULLIF(BTRIM(p_form), '') IS NOT NULL THEN
        BEGIN
            SELECT l.id INTO STRICT v_form_id
            FROM public.cc_tree_form_type AS l
            WHERE LOWER(l.form) = LOWER(BTRIM(p_form));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown form: %', p_form;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous form: %', p_form;
        END;
    END IF;

    -- Resolve pollination method only when provided.
    IF NULLIF(BTRIM(p_pollination_method), '') IS NOT NULL THEN
        BEGIN
            SELECT l.id INTO STRICT v_pollination_method_id
            FROM public.cc_tree_pollination_method_type AS l
            WHERE LOWER(l.pollination_method) = LOWER(BTRIM(p_pollination_method));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown pollination_method: %', p_pollination_method;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous pollination_method: %', p_pollination_method;
        END;
    END IF;

    -- Resolve harvest method only when provided.
    IF NULLIF(BTRIM(p_harvest_method), '') IS NOT NULL THEN
        BEGIN
            SELECT l.id INTO STRICT v_harvest_method_id
            FROM public.cc_tree_harvest_method_type AS l
            WHERE LOWER(l.harvest_method) = LOWER(BTRIM(p_harvest_method));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown harvest_method: %', p_harvest_method;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous harvest_method: %', p_harvest_method;
        END;
    END IF;

    -- Resolve sun availability only when provided.
    IF NULLIF(BTRIM(p_sun_availability), '') IS NOT NULL THEN
        BEGIN
            SELECT l.id INTO STRICT v_sun_availability_id
            FROM public.cc_tree_sun_availability_type AS l
            WHERE LOWER(l.sun_availability) = LOWER(BTRIM(p_sun_availability));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown sun_availability: %', p_sun_availability;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous sun_availability: %', p_sun_availability;
        END;
    END IF;

    -- Resolve tree density only when provided.
    IF NULLIF(BTRIM(p_tree_density), '') IS NOT NULL THEN
        BEGIN
            SELECT l.id INTO STRICT v_tree_density_id
            FROM public.cc_tree_density_type AS l
            WHERE LOWER(l.density) = LOWER(BTRIM(p_tree_density));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown tree_density: %', p_tree_density;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous tree_density: %', p_tree_density;
        END;
    END IF;

    -- Resolve planted or wild only when provided.
    IF NULLIF(BTRIM(p_planted_or_wild), '') IS NOT NULL THEN
        BEGIN
            SELECT l.id INTO STRICT v_planted_or_wild_id
            FROM public.cc_tree_planted_or_wild_type AS l
            WHERE LOWER(l.planted_or_wild) = LOWER(BTRIM(p_planted_or_wild));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown planted_or_wild: %', p_planted_or_wild;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous planted_or_wild: %', p_planted_or_wild;
        END;
    END IF;

    INSERT INTO public.cc_tree (
        volunteer_id,
        date,
        tree_town_id,
        epicollect_uuid,
        epicollect_created_at,
        epicollect_uploaded_at,
        tacf_tree_id,
        treesnap_tree_id,
        longitude,
        latitude,
        accuracy_gps_location,
        owner_last_name,
        owner_first_name,
        owner_phone_number,
        owner_email,
        alt_con_last_name,
        alt_con_first_name,
        alt_con_phone_number,
        alt_con_email,
        viewing_restriction_id,
        tree_street_address,
        how_to_find_tree,
        access_path_id,
        access_level_id,
        form_id,
        large_truck_access,
        pollination_method_id,
        harvest_method_id,
        sun_availability_id,
        tree_density_id,
        num_trees_nearby,
        planted_or_wild_id,
        planted_trees_nearby,
        leaf_collected,
        leaf_punch_collected,
        note,
        gps_locked
    ) VALUES (
        v_volunteer_id,
        p_date,
        v_tree_town_id,
        p_epicollect_uuid,
        p_epicollect_created_at,
        p_epicollect_uploaded_at,
        NULLIF(BTRIM(p_tacf_tree_id), ''),
        NULLIF(BTRIM(p_treesnap_tree_id), ''),
        p_longitude,
        p_latitude,
        p_accuracy_gps_location,
        p_owner_last_name,
        p_owner_first_name,
        p_owner_phone_number,
        p_owner_email,
        p_alt_con_last_name,
        p_alt_con_first_name,
        p_alt_con_phone_number,
        p_alt_con_email,
        v_viewing_restriction_id,
        p_tree_street_address,
        p_how_to_find_tree,
        v_access_path_id,
        v_access_level_id,
        v_form_id,
        p_large_truck_access,
        v_pollination_method_id,
        v_harvest_method_id,
        v_sun_availability_id,
        v_tree_density_id,
        p_num_trees_nearby,
        v_planted_or_wild_id,
        p_planted_trees_nearby,
        p_leaf_collected,
        p_leaf_punch_collected,
        p_note,
        p_longitude IS NOT NULL
    )
    RETURNING id INTO v_id;

    RETURN v_id;
END;
$$;


ALTER FUNCTION public.camtrees_add_cc_tree(p_volunteer_email text, p_date date, p_tree_town text, p_tree_state text, p_epicollect_uuid text, p_epicollect_created_at date, p_epicollect_uploaded_at date, p_tacf_tree_id text, p_treesnap_tree_id text, p_longitude double precision, p_latitude double precision, p_accuracy_gps_location integer, p_owner_last_name text, p_owner_first_name text, p_owner_phone_number text, p_owner_email text, p_alt_con_last_name text, p_alt_con_first_name text, p_alt_con_phone_number text, p_alt_con_email text, p_viewing_restriction text, p_tree_street_address text, p_how_to_find_tree text, p_access_path text, p_access_level text, p_form text, p_large_truck_access boolean, p_pollination_method text, p_harvest_method text, p_sun_availability text, p_tree_density text, p_num_trees_nearby integer, p_planted_or_wild text, p_planted_trees_nearby boolean, p_leaf_collected boolean, p_leaf_punch_collected boolean, p_note text) OWNER TO neondb_owner;

--
-- TOC entry 852 (class 1255 OID 1523716)
-- Name: camtrees_add_cc_tree_blight(integer, text); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_add_cc_tree_blight(p_health_assessment_id integer, p_blight text) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_id integer;
    v_blight_id integer;
    v_is_none boolean;
BEGIN
    IF NULLIF(BTRIM(p_blight), '') IS NULL THEN
        RAISE EXCEPTION 'blight is required';
    END IF;

    BEGIN
        SELECT l.id INTO STRICT v_blight_id
        FROM public.cc_tree_blight_type AS l
        WHERE LOWER(l.blight) = LOWER(BTRIM(p_blight));
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE EXCEPTION 'Unknown blight: %', p_blight;
        WHEN TOO_MANY_ROWS THEN
            RAISE EXCEPTION 'Ambiguous blight: %', p_blight;
    END;

    -- Serialize changes for this assessment while checking mutually exclusive choices.
    PERFORM 1 FROM public.cc_tree_health_assessment AS a
        WHERE a.id = p_health_assessment_id FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Unknown health assessment ID: %', p_health_assessment_id;
    END IF;

    v_is_none := LOWER(BTRIM(p_blight)) = 'none visible';
    IF EXISTS (
        SELECT 1
        FROM public.cc_tree_blight AS j
        JOIN public.cc_tree_blight_type AS l ON l.id = j.blight_id
        WHERE j.health_assessment_id = p_health_assessment_id
          AND (LOWER(l.blight) = 'none visible') <> v_is_none
    ) THEN
        RAISE EXCEPTION 'Conflicting blight choices for health assessment %: none visible cannot coexist with other choices',
            p_health_assessment_id;
    END IF;

    INSERT INTO public.cc_tree_blight (health_assessment_id, blight_id)
    VALUES (p_health_assessment_id, v_blight_id)
    RETURNING id INTO v_id;

    RETURN v_id;
END;
$$;


ALTER FUNCTION public.camtrees_add_cc_tree_blight(p_health_assessment_id integer, p_blight text) OWNER TO neondb_owner;

--
-- TOC entry 1097 (class 1255 OID 1523717)
-- Name: camtrees_add_cc_tree_damage(integer, text); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_add_cc_tree_damage(p_health_assessment_id integer, p_damage text) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_id integer;
    v_damage_id integer;
    v_is_none boolean;
BEGIN
    IF NULLIF(BTRIM(p_damage), '') IS NULL THEN
        RAISE EXCEPTION 'damage is required';
    END IF;

    BEGIN
        SELECT l.id INTO STRICT v_damage_id
        FROM public.cc_tree_damage_type AS l
        WHERE LOWER(l.damage) = LOWER(BTRIM(p_damage));
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE EXCEPTION 'Unknown damage: %', p_damage;
        WHEN TOO_MANY_ROWS THEN
            RAISE EXCEPTION 'Ambiguous damage: %', p_damage;
    END;

    -- Serialize changes for this assessment while checking mutually exclusive choices.
    PERFORM 1 FROM public.cc_tree_health_assessment AS a
        WHERE a.id = p_health_assessment_id FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Unknown health assessment ID: %', p_health_assessment_id;
    END IF;

    v_is_none := LOWER(BTRIM(p_damage)) = 'none';
    IF EXISTS (
        SELECT 1
        FROM public.cc_tree_damage AS j
        JOIN public.cc_tree_damage_type AS l ON l.id = j.damage_id
        WHERE j.health_assessment_id = p_health_assessment_id
          AND (LOWER(l.damage) = 'none') <> v_is_none
    ) THEN
        RAISE EXCEPTION 'Conflicting damage choices for health assessment %: none cannot coexist with other choices',
            p_health_assessment_id;
    END IF;

    INSERT INTO public.cc_tree_damage (health_assessment_id, damage_id)
    VALUES (p_health_assessment_id, v_damage_id)
    RETURNING id INTO v_id;

    RETURN v_id;
END;
$$;


ALTER FUNCTION public.camtrees_add_cc_tree_damage(p_health_assessment_id integer, p_damage text) OWNER TO neondb_owner;

--
-- TOC entry 909 (class 1255 OID 1523714)
-- Name: camtrees_add_cc_tree_health_assessment(integer, text, date, date, text, date, text, text, boolean, integer, integer, integer, boolean, boolean, boolean, text); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_add_cc_tree_health_assessment(p_cc_tree_id integer, p_epicollect_uuid text, p_epicollect_created_at date, p_epicollect_uploaded_at date, p_volunteer_email text, p_date date, p_health text, p_nuts_present text, p_peeling_bark boolean DEFAULT NULL::boolean, p_live_crown_ratio integer DEFAULT NULL::integer, p_diameter_in_inches integer DEFAULT NULL::integer, p_height_in_inches integer DEFAULT NULL::integer, p_last_years_nuts boolean DEFAULT NULL::boolean, p_catkins boolean DEFAULT NULL::boolean, p_blossoms boolean DEFAULT NULL::boolean, p_note text DEFAULT NULL::text) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_id integer;
    v_volunteer_id integer;
    v_health_id integer;
    v_nuts_present_id integer;
BEGIN
    IF NULLIF(BTRIM(p_epicollect_uuid), '') IS NULL THEN
        RAISE EXCEPTION 'EpiCollect UUID is required';
    END IF;

    IF NULLIF(BTRIM(p_volunteer_email), '') IS NULL THEN
        RAISE EXCEPTION 'volunteer_email is required';
    END IF;

    BEGIN
        SELECT l.id INTO STRICT v_volunteer_id
        FROM public.volunteer AS l
        WHERE LOWER(l.email) = LOWER(BTRIM(p_volunteer_email));
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE EXCEPTION 'Unknown volunteer_email: %', p_volunteer_email;
        WHEN TOO_MANY_ROWS THEN
            RAISE EXCEPTION 'Ambiguous volunteer_email: %', p_volunteer_email;
    END;

    IF NULLIF(BTRIM(p_health), '') IS NULL THEN
        RAISE EXCEPTION 'health is required';
    END IF;

    BEGIN
        SELECT l.id INTO STRICT v_health_id
        FROM public.cc_tree_health_type AS l
        WHERE LOWER(l.health) = LOWER(BTRIM(p_health));
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE EXCEPTION 'Unknown health: %', p_health;
        WHEN TOO_MANY_ROWS THEN
            RAISE EXCEPTION 'Ambiguous health: %', p_health;
    END;

    IF NULLIF(BTRIM(p_nuts_present), '') IS NULL THEN
        RAISE EXCEPTION 'nuts_present is required';
    END IF;

    BEGIN
        SELECT l.id INTO STRICT v_nuts_present_id
        FROM public.cc_tree_nuts_present_type AS l
        WHERE LOWER(l.nuts_present) = LOWER(BTRIM(p_nuts_present));
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE EXCEPTION 'Unknown nuts_present: %', p_nuts_present;
        WHEN TOO_MANY_ROWS THEN
            RAISE EXCEPTION 'Ambiguous nuts_present: %', p_nuts_present;
    END;

    INSERT INTO public.cc_tree_health_assessment (
        cc_tree_id, epicollect_uuid, epicollect_created_at, epicollect_uploaded_at,
        volunteer_id, date, health_id, nuts_present_id, peeling_bark,
        live_crown_ratio, diameter_in_inches, height_in_inches,
        last_years_nuts, catkins, blossoms, note
    ) VALUES (
        p_cc_tree_id, BTRIM(p_epicollect_uuid), p_epicollect_created_at, p_epicollect_uploaded_at,
        v_volunteer_id, p_date, v_health_id, v_nuts_present_id, p_peeling_bark,
        p_live_crown_ratio, p_diameter_in_inches, p_height_in_inches,
        p_last_years_nuts, p_catkins, p_blossoms, p_note
    )
    RETURNING id INTO v_id;

    RETURN v_id;
END;
$$;


ALTER FUNCTION public.camtrees_add_cc_tree_health_assessment(p_cc_tree_id integer, p_epicollect_uuid text, p_epicollect_created_at date, p_epicollect_uploaded_at date, p_volunteer_email text, p_date date, p_health text, p_nuts_present text, p_peeling_bark boolean, p_live_crown_ratio integer, p_diameter_in_inches integer, p_height_in_inches integer, p_last_years_nuts boolean, p_catkins boolean, p_blossoms boolean, p_note text) OWNER TO neondb_owner;

--
-- TOC entry 850 (class 1255 OID 1523715)
-- Name: camtrees_add_cc_tree_photo(integer, text, date, date, text, date, text, text); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_add_cc_tree_photo(p_cc_tree_id integer, p_epicollect_uuid text, p_epicollect_created_at date, p_epicollect_uploaded_at date, p_volunteer_email text, p_date date, p_filename text, p_note text DEFAULT NULL::text) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_id integer;
    v_volunteer_id integer;
BEGIN
    IF NULLIF(BTRIM(p_epicollect_uuid), '') IS NULL THEN
        RAISE EXCEPTION 'EpiCollect UUID is required';
    END IF;

    IF NULLIF(BTRIM(p_filename), '') IS NULL THEN
        RAISE EXCEPTION 'Photo filename is required';
    END IF;

    IF NULLIF(BTRIM(p_volunteer_email), '') IS NULL THEN
        RAISE EXCEPTION 'volunteer_email is required';
    END IF;

    BEGIN
        SELECT l.id INTO STRICT v_volunteer_id
        FROM public.volunteer AS l
        WHERE LOWER(l.email) = LOWER(BTRIM(p_volunteer_email));
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE EXCEPTION 'Unknown volunteer_email: %', p_volunteer_email;
        WHEN TOO_MANY_ROWS THEN
            RAISE EXCEPTION 'Ambiguous volunteer_email: %', p_volunteer_email;
    END;

    INSERT INTO public.cc_tree_photo (
        cc_tree_id, epicollect_uuid, epicollect_created_at, epicollect_uploaded_at,
        volunteer_id, date, filename, note
    ) VALUES (
        p_cc_tree_id, BTRIM(p_epicollect_uuid), p_epicollect_created_at, p_epicollect_uploaded_at,
        v_volunteer_id, p_date, BTRIM(p_filename), p_note
    )
    RETURNING id INTO v_id;

    RETURN v_id;
END;
$$;


ALTER FUNCTION public.camtrees_add_cc_tree_photo(p_cc_tree_id integer, p_epicollect_uuid text, p_epicollect_created_at date, p_epicollect_uploaded_at date, p_volunteer_email text, p_date date, p_filename text, p_note text) OWNER TO neondb_owner;

--
-- TOC entry 499 (class 1255 OID 1523718)
-- Name: camtrees_add_cc_tree_sprouting(integer, text); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_add_cc_tree_sprouting(p_health_assessment_id integer, p_sprouting text) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_id integer;
    v_sprouting_id integer;
    v_is_none boolean;
BEGIN
    IF NULLIF(BTRIM(p_sprouting), '') IS NULL THEN
        RAISE EXCEPTION 'sprouting is required';
    END IF;

    BEGIN
        SELECT l.id INTO STRICT v_sprouting_id
        FROM public.cc_tree_sprouting_type AS l
        WHERE LOWER(l.sprouting) = LOWER(BTRIM(p_sprouting));
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE EXCEPTION 'Unknown sprouting: %', p_sprouting;
        WHEN TOO_MANY_ROWS THEN
            RAISE EXCEPTION 'Ambiguous sprouting: %', p_sprouting;
    END;

    -- Serialize changes for this assessment while checking mutually exclusive choices.
    PERFORM 1 FROM public.cc_tree_health_assessment AS a
        WHERE a.id = p_health_assessment_id FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Unknown health assessment ID: %', p_health_assessment_id;
    END IF;

    v_is_none := LOWER(BTRIM(p_sprouting)) = 'none';
    IF EXISTS (
        SELECT 1
        FROM public.cc_tree_sprouting AS j
        JOIN public.cc_tree_sprouting_type AS l ON l.id = j.sprouting_id
        WHERE j.health_assessment_id = p_health_assessment_id
          AND (LOWER(l.sprouting) = 'none') <> v_is_none
    ) THEN
        RAISE EXCEPTION 'Conflicting sprouting choices for health assessment %: none cannot coexist with other choices',
            p_health_assessment_id;
    END IF;

    INSERT INTO public.cc_tree_sprouting (health_assessment_id, sprouting_id)
    VALUES (p_health_assessment_id, v_sprouting_id)
    RETURNING id INTO v_id;

    RETURN v_id;
END;
$$;


ALTER FUNCTION public.camtrees_add_cc_tree_sprouting(p_health_assessment_id integer, p_sprouting text) OWNER TO neondb_owner;

--
-- TOC entry 680 (class 1255 OID 762961)
-- Name: camtrees_add_health_assessment(text, text, text, date, text, text, text, text, text, text, text, text, text, text); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_add_health_assessment(p_epicollect_record_type text, p_site_name text, p_tree_number text, p_date date, p_volunteer_email text, p_health text, p_height_in_inches text, p_diameter_in_inches text, p_blight text, p_stump_sprouting text, p_catkins text, p_blossoms text, p_nuts text, p_note text) RETURNS integer
    LANGUAGE plpgsql
    AS $$

	DECLARE
		v_epicollect_record_type_id INTEGER;
		v_site_id                   INTEGER;
		v_volunteer_id              INTEGER;
		v_health_id                 INTEGER;
		v_nuts_id                   INTEGER;
		v_tree_id                   INTEGER;

	BEGIN
		-- Get epicollect_record_type_id
		SELECT id INTO v_epicollect_record_type_id FROM epicollect_record_type WHERE record_type = lower(p_epicollect_record_type);

		-- Get site_id
		SELECT id INTO v_site_id FROM site WHERE name = p_site_name;
		IF v_site_id IS NULL THEN
			RAISE EXCEPTION 'Site not found: %', p_site_name;
		END IF;

		-- Get tree_id
		SELECT id INTO v_tree_id FROM tree WHERE site_id=v_Site_id and tag_id=p_tree_number;
		IF v_tree_id IS NULL THEN
			RAISE EXCEPTION 'Tree not found. Site:"%" Tag ID:"%"', p_site_name, p_tree_number;
		END IF;
		
		-- Get the volunteer_id
		SELECT id INTO v_volunteer_id FROM volunteer WHERE email = lower(p_volunteer_email);

		-- Get health_id if health provided
		IF p_health IS NOT NULL THEN
			SELECT id INTO v_health_id FROM tree_health_type WHERE health = lower(p_health);
		END IF;
		
		-- Get nuts_id if nuts provided
		IF p_nuts IS NOT NULL THEN
			SELECT id INTO v_nuts_id FROM tree_health_nuts_type WHERE nuts = lower(p_nuts);
		END IF;

		-- Replace 'NULL' string values with NULL for various input parameters
		p_height_in_inches   := NULLIF(p_height_in_inches   , 'NULL');
		p_diameter_in_inches := NULLIF(p_diameter_in_inches , 'NULL');
		p_blight             := NULLIF(p_blight             , 'NULL');
		p_stump_sprouting    := NULLIF(p_stump_sprouting    , 'NULL');
		p_catkins            := NULLIF(p_catkins            , 'NULL');
		p_blossoms           := NULLIF(p_blossoms           , 'NULL');
		p_note               := NULLIF(p_note               , 'NULL');
			
		-- Insert the new tree
		INSERT INTO tree_health_assessment (
			epicollect_record_type_id,
			tree_id,
			date,
			volunteer_id,
			health_id,
			height_in_inches,
			diameter_in_inches,
			blight,
			stump_sprouting,
			catkins,
			blossoms,
			nuts_id,
			note
			)
		VALUES (
			v_epicollect_record_type_id,
			v_tree_id,
			p_date,
			v_volunteer_id,
			v_health_id,
			p_height_in_inches::INTEGER,
			p_diameter_in_inches::NUMERIC(6,2),
			p_blight::BOOLEAN,
			p_stump_sprouting::BOOLEAN,
			p_catkins::BOOLEAN,
			p_blossoms::BOOLEAN,
		    v_nuts_id,
			p_note
			) RETURNING id INTO v_tree_id;
		
		RETURN v_tree_id;
	END;
	$$;


ALTER FUNCTION public.camtrees_add_health_assessment(p_epicollect_record_type text, p_site_name text, p_tree_number text, p_date date, p_volunteer_email text, p_health text, p_height_in_inches text, p_diameter_in_inches text, p_blight text, p_stump_sprouting text, p_catkins text, p_blossoms text, p_nuts text, p_note text) OWNER TO neondb_owner;

--
-- TOC entry 778 (class 1255 OID 786448)
-- Name: camtrees_add_tree(text, text, text, date, text, text, text, text, text, text, text, text, text, text, text, text, text, text, text); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_add_tree(p_epicollect_record_type text, p_site_name text, p_tree_number text, p_date date, p_volunteer_email text, p_longitude text, p_latitude text, p_gps_locked text, p_access_path text, p_access_level text, p_access_note text, p_planting_method text, p_wire_fence text, p_mother_tree text, p_mother_tree_other text, p_father_tree text, p_father_tree_other text, p_parent_tree_note text, p_note text) RETURNS integer
    LANGUAGE plpgsql
    AS $$

	DECLARE
		v_epicollect_record_type_id INTEGER;
		v_site_id                   INTEGER;
		v_volunteer_id              INTEGER;
		v_access_path_id            INTEGER;
		v_access_level_id           INTEGER;
		v_mother_tree_id            INTEGER;
		v_father_tree_id            INTEGER;
		v_planting_method_id        INTEGER;
		v_tree_id                   INTEGER;

	BEGIN
		-- Get epicollect_record_type_id
		SELECT id INTO v_epicollect_record_type_id FROM epicollect_record_type WHERE record_type = lower(p_epicollect_record_type);

		-- Get site_id
		SELECT id INTO v_site_id FROM site WHERE name = p_site_name;
		IF v_site_id IS NULL THEN
			RAISE EXCEPTION 'Site not found: %', p_site_name;
		END IF;
		
		-- Get the volunteer_id
		SELECT id INTO v_volunteer_id FROM volunteer WHERE email = lower(p_volunteer_email);

		-- Get access_path_id if access_path provided
		IF p_access_path IS NOT NULL THEN
			SELECT id INTO v_access_path_id FROM tree_access_path_type WHERE access_path = lower(p_access_path);
		END IF;
		
		-- Get access_level_id if access_level provided
		IF p_access_level IS NOT NULL THEN
			SELECT id INTO v_access_level_id FROM tree_access_level_type WHERE access_level = lower(p_access_level);
		END IF;
				
		-- Get planting_method_id if planting_method provided
		IF p_planting_method IS NOT NULL THEN
			SELECT id INTO v_planting_method_id FROM tree_planting_method_type WHERE planting_method = lower(p_planting_method);
		END IF;

		-- Replace 'NULL' string values with NULL for various input parameters
		p_longitude         := NULLIF(p_longitude         , 'NULL');
		p_latitude          := NULLIF(p_latitude          , 'NULL');
		p_gps_locked        := NULLIF(p_gps_locked        , 'NULL');
		p_mother_tree       := NULLIF(p_mother_tree       , 'NULL');
		p_mother_tree_other := NULLIF(p_mother_tree_other , 'NULL');
		p_father_tree       := NULLIF(p_father_tree       , 'NULL');
		p_father_tree_other := NULLIF(p_father_tree_other , 'NULL');
		p_parent_tree_note  := NULLIF(p_parent_tree_note  , 'NULL');
		p_access_note       := NULLIF(p_access_note       , 'NULL');
		p_wire_fence        := NULLIF(p_wire_fence        , 'NULL');
		p_note              := NULLIF(p_note              , 'NULL');
		
		-- Get the mother_tree_id
		IF p_mother_tree IS NOT NULL THEN
			SELECT id INTO v_mother_tree_id FROM tree_parent_type WHERE parent = p_mother_tree;
		END IF;

		-- Get the father_tree_id
		IF p_father_tree IS NOT NULL THEN
			SELECT id INTO v_father_tree_id FROM tree_parent_type WHERE parent = p_father_tree;
		END IF;

		-- Insert the new tree
		INSERT INTO tree (
			epicollect_record_type_id,
			site_id,
			tag_id,
			date,
			volunteer_id,
			longitude,
			latitude,
			gps_locked,
			access_path_id,
			access_level_id,
			access_note,
			planting_method_id,
			wire_fence,
			mother_tree_id,
			mother_tree_other,
			father_tree_id,
			father_tree_other,
			parent_tree_note,
			note
		) VALUES (
			v_epicollect_record_type_id,
			v_site_id,
			p_tree_number,
			p_date,
			v_volunteer_id,
			p_longitude::DOUBLE PRECISION,
			p_latitude::DOUBLE PRECISION,
			p_gps_locked::BOOLEAN,
			v_access_path_id,
			v_access_level_id,
			p_access_note,
			v_planting_method_id,
			p_wire_fence::BOOLEAN,
			v_mother_tree_id,
			p_mother_tree_other,
			v_father_tree_id,
			p_father_tree_other,
			p_parent_tree_note,
			p_note
		) RETURNING id INTO v_tree_id;
		
		RETURN v_tree_id;
	END;
	$$;


ALTER FUNCTION public.camtrees_add_tree(p_epicollect_record_type text, p_site_name text, p_tree_number text, p_date date, p_volunteer_email text, p_longitude text, p_latitude text, p_gps_locked text, p_access_path text, p_access_level text, p_access_note text, p_planting_method text, p_wire_fence text, p_mother_tree text, p_mother_tree_other text, p_father_tree text, p_father_tree_other text, p_parent_tree_note text, p_note text) OWNER TO neondb_owner;

--
-- TOC entry 473 (class 1255 OID 892928)
-- Name: camtrees_add_tree_initial_health(text, text, text, date, text, text); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_add_tree_initial_health(p_epicollect_record_type text, p_site_name text, p_tree_number text, p_date date, p_volunteer_email text, p_health text) RETURNS integer
    LANGUAGE plpgsql
    AS $$

	DECLARE
		v_epicollect_record_type_id INTEGER;
		v_site_id                   INTEGER;
		v_tree_id                   INTEGER;
		v_volunteer_id              INTEGER;
		v_health_id                 INTEGER;

	BEGIN
		-- Get epicollect_record_type_id
		SELECT id INTO v_epicollect_record_type_id FROM epicollect_record_type WHERE record_type = lower(p_epicollect_record_type);

		-- Get site_id
		SELECT id INTO v_site_id FROM site WHERE name = p_site_name;
		IF v_site_id IS NULL THEN
			RAISE EXCEPTION 'Site not found: %', p_site_name;
		END IF;

		-- Get tree_id
		SELECT id INTO v_tree_id FROM tree WHERE site_id=v_Site_id and tag_id=p_tree_number;
		IF v_tree_id IS NULL THEN
			RAISE EXCEPTION 'Tree not found. Site:"%" Tag ID:"%"', p_site_name, p_tree_number;
		END IF;
		
		-- Get the volunteer_id
		SELECT id INTO v_volunteer_id FROM volunteer WHERE email = lower(p_volunteer_email);

		-- Get health_id if health provided
		IF p_health IS NOT NULL THEN
			SELECT id INTO v_health_id FROM tree_health_type WHERE health = lower(p_health);
		END IF;
					
		-- Insert the new tree
		INSERT INTO tree_health_assessment (
			epicollect_record_type_id,
			tree_id,
			date,
			volunteer_id,
			health_id
			)
		VALUES (
			v_epicollect_record_type_id,
			v_tree_id,
			p_date,
			v_volunteer_id,
			v_health_id
			) RETURNING id INTO v_tree_id;
		
		RETURN v_tree_id;
	END;
	$$;


ALTER FUNCTION public.camtrees_add_tree_initial_health(p_epicollect_record_type text, p_site_name text, p_tree_number text, p_date date, p_volunteer_email text, p_health text) OWNER TO neondb_owner;

--
-- TOC entry 534 (class 1255 OID 762963)
-- Name: camtrees_add_tree_photo(text, text, text, date, text, text); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_add_tree_photo(p_epicollect_record_type text, p_site_name text, p_tree_number text, p_date date, p_volunteer_email text, p_filename text) RETURNS integer
    LANGUAGE plpgsql
    AS $$

	DECLARE
		v_epicollect_record_type_id INTEGER;
		v_site_id                   INTEGER;
		v_tree_id                   INTEGER;
		v_volunteer_id              INTEGER;
		v_photo_id                  INTEGER;

	BEGIN
		-- Get epicollect_record_type_id
		SELECT id INTO v_epicollect_record_type_id FROM epicollect_record_type WHERE record_type = lower(p_epicollect_record_type);

		-- Get site_id
		SELECT id INTO v_site_id FROM site WHERE name = p_site_name;
		IF v_site_id IS NULL THEN
			RAISE EXCEPTION 'Site not found: %', p_site_name;
		END IF;
		
		-- Get tree_id
		SELECT id INTO v_tree_id FROM tree WHERE site_id=v_Site_id and tag_id=p_tree_number;
		IF v_tree_id IS NULL THEN
			RAISE EXCEPTION 'Tree not found. Site:"%" Tag ID:"%"', p_site_name, p_tree_number;
		END IF;

		-- Get the volunteer_id
		SELECT id INTO v_volunteer_id FROM volunteer WHERE email = lower(p_volunteer_email);
		IF v_volunteer_id IS NULL THEN
			RAISE EXCEPTION 'Volunteer not found: %', p_volunteer_email;
		END IF;

		-- Insert the new tree
		INSERT INTO tree_photo (
			epicollect_record_type_id,
			tree_id,
			date,
			volunteer_id,
			filename
			)
		VALUES (
			v_epicollect_record_type_id,
			v_tree_id,
			p_date,
			v_volunteer_id,
			p_filename
			)
		RETURNING id INTO v_photo_id;
		
		RETURN v_photo_id;
	END;
	$$;


ALTER FUNCTION public.camtrees_add_tree_photo(p_epicollect_record_type text, p_site_name text, p_tree_number text, p_date date, p_volunteer_email text, p_filename text) OWNER TO neondb_owner;

--
-- TOC entry 620 (class 1255 OID 1359873)
-- Name: camtrees_add_tree_tag(text, date, text, text, text, text, text, text); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_add_tree_tag(p_tag_id text, p_date date, p_volunteer_email text, p_mother_tree text, p_mother_tree_other text, p_father_tree text, p_father_tree_other text, p_parent_tree_note text) RETURNS integer
    LANGUAGE plpgsql
    AS $$

	DECLARE
		v_volunteer_id              INTEGER;
		v_mother_tree_id            INTEGER;
		v_father_tree_id            INTEGER;
		v_id                        INTEGER;

	BEGIN
		-- Get the volunteer_id
		SELECT id INTO v_volunteer_id FROM volunteer WHERE email = lower(p_volunteer_email);

		-- Replace 'NULL' string values with NULL for various input parameters
		p_mother_tree       := NULLIF(p_mother_tree       , 'NULL');
		p_mother_tree_other := NULLIF(p_mother_tree_other , 'NULL');
		p_father_tree       := NULLIF(p_father_tree       , 'NULL');
		p_father_tree_other := NULLIF(p_father_tree_other , 'NULL');
		p_parent_tree_note  := NULLIF(p_parent_tree_note  , 'NULL');
		
		-- Get the mother_tree_id
		IF p_mother_tree IS NOT NULL THEN
			SELECT id INTO v_mother_tree_id FROM tree_parent_type WHERE parent = p_mother_tree;
		END IF;

		-- Get the father_tree_id
		IF p_father_tree IS NOT NULL THEN
			SELECT id INTO v_father_tree_id FROM tree_parent_type WHERE parent = p_father_tree;
		END IF;

		-- Insert the new tree_tag
		INSERT INTO tree_tag (
			tag_id,
			date,
			volunteer_id,
			mother_tree_id,
			mother_tree_other,
			father_tree_id,
			father_tree_other,
			parent_tree_note
		) VALUES (
			p_tag_id,
			p_date,
			v_volunteer_id,
			v_mother_tree_id,
			p_mother_tree_other,
			v_father_tree_id,
			p_father_tree_other,
			p_parent_tree_note
		) RETURNING id INTO v_id;
		
		RETURN v_id;
	END;
	$$;


ALTER FUNCTION public.camtrees_add_tree_tag(p_tag_id text, p_date date, p_volunteer_email text, p_mother_tree text, p_mother_tree_other text, p_father_tree text, p_father_tree_other text, p_parent_tree_note text) OWNER TO neondb_owner;

--
-- TOC entry 767 (class 1255 OID 1523719)
-- Name: camtrees_cc_tree_exists(text, text, text, double precision, double precision, double precision); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_cc_tree_exists(p_cc_tree_id text DEFAULT NULL::text, p_tacf_tree_id text DEFAULT NULL::text, p_treesnap_tree_id text DEFAULT NULL::text, p_longitude double precision DEFAULT NULL::double precision, p_latitude double precision DEFAULT NULL::double precision, p_match_tolerance double precision DEFAULT 4.0) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_ids integer[];
    v_tree public.cc_tree%ROWTYPE;
    v_distance double precision;
    v_observed_geog geography;
BEGIN
    p_cc_tree_id := NULLIF(BTRIM(p_cc_tree_id), '');
    p_tacf_tree_id := NULLIF(BTRIM(p_tacf_tree_id), '');
    p_treesnap_tree_id := NULLIF(BTRIM(p_treesnap_tree_id), '');
    IF (p_longitude IS NULL) <> (p_latitude IS NULL) THEN
        RAISE EXCEPTION 'Longitude and latitude must be supplied together';
    END IF;
    IF p_longitude IS NOT NULL AND
       (p_longitude NOT BETWEEN -180 AND 180 OR p_latitude NOT BETWEEN -90 AND 90) THEN
        RAISE EXCEPTION 'Invalid GPS coordinates: longitude=%, latitude=%', p_longitude, p_latitude;
    END IF;
    IF p_match_tolerance IS NULL OR p_match_tolerance < 0
       OR p_match_tolerance >= 'Infinity'::double precision THEN
        RAISE EXCEPTION 'Match tolerance must be finite and nonnegative';
    END IF;

    -- A supplied CAM-generated identifier must already exist.
    IF p_cc_tree_id IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM public.cc_tree AS t WHERE t.cc_tree_id = p_cc_tree_id
    ) THEN
        RAISE EXCEPTION 'Unknown CC Tree ID: %', p_cc_tree_id;
    END IF;

    -- Count distinct rows, even when several identifiers match one row.
    SELECT ARRAY(SELECT t.id FROM public.cc_tree AS t
        WHERE t.cc_tree_id = p_cc_tree_id
           OR t.tacf_tree_id = p_tacf_tree_id
           OR t.treesnap_tree_id = p_treesnap_tree_id
        ORDER BY t.id) INTO v_ids;

    IF cardinality(v_ids) > 1 THEN
        RAISE EXCEPTION 'Identifiers match different trees: internal IDs %', v_ids;
    END IF;

    IF cardinality(v_ids) = 0 THEN
        IF p_longitude IS NULL THEN
            RAISE EXCEPTION 'No identifier matches and GPS coordinates are missing';
        END IF;
        SELECT ARRAY(SELECT n.id FROM public.camtrees_get_nearby_cc_trees(
            p_longitude, p_latitude, p_match_tolerance) AS n) INTO v_ids;

        IF cardinality(v_ids) = 0 THEN
            RETURN NULL;
        ELSIF cardinality(v_ids) > 1 THEN
            RAISE EXCEPTION 'Ambiguous GPS match within % meters: internal IDs %',
                p_match_tolerance, v_ids;
        END IF;
    END IF;

    -- Lock the selected row until the caller finishes the import transaction.
    SELECT t.* INTO STRICT v_tree FROM public.cc_tree AS t
    WHERE t.id = v_ids[1] FOR UPDATE;

    IF p_cc_tree_id IS NOT NULL AND p_cc_tree_id <> v_tree.cc_tree_id THEN
        RAISE EXCEPTION 'CC Tree ID conflicts with matched tree %', v_tree.cc_tree_id;
    END IF;
    IF p_tacf_tree_id IS NOT NULL AND v_tree.tacf_tree_id IS NOT NULL
       AND p_tacf_tree_id <> v_tree.tacf_tree_id THEN
        RAISE EXCEPTION 'TACF Tree ID % conflicts with stored ID % for tree %',
            p_tacf_tree_id, v_tree.tacf_tree_id, v_tree.cc_tree_id;
    END IF;
    IF p_treesnap_tree_id IS NOT NULL AND v_tree.treesnap_tree_id IS NOT NULL
       AND p_treesnap_tree_id <> v_tree.treesnap_tree_id THEN
        RAISE EXCEPTION 'TreeSnap Tree ID % conflicts with stored ID % for tree %',
            p_treesnap_tree_id, v_tree.treesnap_tree_id, v_tree.cc_tree_id;
    END IF;

    -- Validate distance whenever both the stored and incoming GPS are present.
    IF p_longitude IS NOT NULL AND v_tree.geog IS NOT NULL THEN
        v_observed_geog := ST_SetSRID(ST_MakePoint(p_longitude, p_latitude), 4326)::geography;
        v_distance := ST_Distance(v_tree.geog, v_observed_geog);
        IF v_distance > p_match_tolerance THEN
            RAISE EXCEPTION 'Tree % is % meters from observation (tolerance % meters)',
                v_tree.cc_tree_id, v_distance, p_match_tolerance;
        END IF;
    END IF;

    RETURN v_tree.id;
END;
$$;


ALTER FUNCTION public.camtrees_cc_tree_exists(p_cc_tree_id text, p_tacf_tree_id text, p_treesnap_tree_id text, p_longitude double precision, p_latitude double precision, p_match_tolerance double precision) OWNER TO neondb_owner;

--
-- TOC entry 738 (class 1255 OID 762964)
-- Name: camtrees_count_table_rows(text); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_count_table_rows(_schema text DEFAULT 'public'::text) RETURNS TABLE(table_name text, row_count bigint)
    LANGUAGE plpgsql
    AS $_$
	BEGIN
		FOR table_name IN 
			SELECT
				c.relname::text 
			FROM
				pg_catalog.pg_class c
			JOIN
				pg_catalog.pg_namespace n
				ON n.oid = c.relnamespace
			WHERE
				c.relkind = 'r'
				AND n.nspname = _schema
			ORDER BY
				1
		LOOP
			RETURN QUERY EXECUTE format(
				'SELECT %1$L::text, count(*)::bigint FROM %2$I.%1$I', 
				table_name, _schema
			);
		END LOOP;
	END;
	$_$;


ALTER FUNCTION public.camtrees_count_table_rows(_schema text) OWNER TO neondb_owner;

--
-- TOC entry 420 (class 1255 OID 762965)
-- Name: camtrees_count_view_rows(); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_count_view_rows() RETURNS TABLE(view_schema text, view_name text, row_count bigint)
    LANGUAGE plpgsql
    AS $$
	DECLARE
		r record;
		count_val bigint;
	BEGIN
		FOR r IN SELECT
					schemaname,
					viewname
				 FROM
				 	pg_catalog.pg_views
				 WHERE
				 	schemaname NOT IN ('pg_catalog', 'information_schema')
				 	AND viewname <> 'v_pg_show_count_view_rows'
				 	AND viewname like 'cam_%'
				 ORDER BY schemaname, viewname
		LOOP
			EXECUTE format('SELECT COUNT(*) FROM %I.%I', r.schemaname, r.viewname)
			INTO count_val;
			view_schema := r.schemaname;
			view_name := r.viewname;
			row_count := count_val;
			RETURN NEXT;
		END LOOP;
		RETURN;
	END;
	$$;


ALTER FUNCTION public.camtrees_count_view_rows() OWNER TO neondb_owner;

--
-- TOC entry 1061 (class 1255 OID 762966)
-- Name: camtrees_get_distance_to_closest_wildcam_tree(double precision, double precision); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_get_distance_to_closest_wildcam_tree(p_longitude double precision, p_latitude double precision) RETURNS TABLE(distance_in_feet numeric, closest_tree_id integer, longitude double precision, latitude double precision)
    LANGUAGE plpgsql
    AS $$
	BEGIN
		RETURN QUERY
		SELECT 
			ROUND((ST_Distance(
				ST_SetSRID(ST_MakePoint(p_longitude, p_latitude), 4326)::geography,
				t.geog
			) * 3.280839895)::numeric, 0) AS distance_in_feet,
			t.id AS closest_tree_id,
			t.longitude,
			t.latitude
		FROM tree t
		WHERE t.site_id = 6
			AND t.longitude IS NOT NULL 
			AND t.latitude IS NOT NULL
		ORDER BY ST_Distance(
			ST_SetSRID(ST_MakePoint(p_longitude, p_latitude), 4326)::geography,
			t.geog
		)
		LIMIT 1;
	END;
	$$;


ALTER FUNCTION public.camtrees_get_distance_to_closest_wildcam_tree(p_longitude double precision, p_latitude double precision) OWNER TO neondb_owner;

--
-- TOC entry 648 (class 1255 OID 1523720)
-- Name: camtrees_get_nearby_cc_trees(double precision, double precision, double precision); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_get_nearby_cc_trees(p_longitude double precision, p_latitude double precision, p_match_tolerance double precision DEFAULT 4.0) RETURNS TABLE(id integer, cc_tree_id text, distance_meters double precision)
    LANGUAGE plpgsql STABLE
    AS $$
DECLARE
    v_observed_geog geography;
BEGIN
    IF (p_longitude IS NULL) <> (p_latitude IS NULL) THEN
        RAISE EXCEPTION 'Longitude and latitude must be supplied together';
    END IF;
    IF p_longitude IS NOT NULL AND
       (p_longitude NOT BETWEEN -180 AND 180 OR p_latitude NOT BETWEEN -90 AND 90) THEN
        RAISE EXCEPTION 'Invalid GPS coordinates: longitude=%, latitude=%', p_longitude, p_latitude;
    END IF;
    IF p_longitude IS NULL THEN
        RAISE EXCEPTION 'GPS coordinates are required for proximity matching';
    END IF;
    IF p_match_tolerance IS NULL OR p_match_tolerance < 0
       OR p_match_tolerance >= 'Infinity'::double precision THEN
        RAISE EXCEPTION 'Match tolerance must be finite and nonnegative';
    END IF;

    v_observed_geog := ST_SetSRID(ST_MakePoint(p_longitude, p_latitude), 4326)::geography;

    RETURN QUERY
    SELECT t.id, t.cc_tree_id, ST_Distance(t.geog, v_observed_geog)
    FROM public.cc_tree AS t
    WHERE ST_DWithin(t.geog, v_observed_geog, p_match_tolerance)
    ORDER BY 3, t.id;
END;
$$;


ALTER FUNCTION public.camtrees_get_nearby_cc_trees(p_longitude double precision, p_latitude double precision, p_match_tolerance double precision) OWNER TO neondb_owner;

--
-- TOC entry 1193 (class 1255 OID 762967)
-- Name: camtrees_manage_dates(); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_manage_dates() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
		BEGIN
			-- Set date_created and date_updated on INSERT
			IF TG_OP = 'INSERT' THEN
				NEW.date_created := CURRENT_DATE;
				NEW.date_updated := CURRENT_DATE;
				RETURN NEW;
			END IF;
		
			-- Update date_updated on UPDATE
			IF TG_OP = 'UPDATE' THEN
				NEW.date_updated := CURRENT_DATE;
				-- Prevent manual changes to date_created
				NEW.date_created := OLD.date_created;
				RETURN NEW;
			END IF;
		
			RETURN NEW;
		END;
		$$;


ALTER FUNCTION public.camtrees_manage_dates() OWNER TO neondb_owner;

--
-- TOC entry 1019 (class 1255 OID 1482752)
-- Name: camtrees_set_cc_tree_id(); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_set_cc_tree_id() RETURNS trigger
    LANGUAGE plpgsql
    AS $$

	BEGIN
		IF NEW.cc_tree_id IS NULL THEN
			NEW.cc_tree_id :=
				'cc-' ||
				LPAD(
					NEW.id::text,
					GREATEST(4, LENGTH(NEW.id::text)),
					'0'
				);
		END IF;
	
		RETURN NEW;
	END;
	$$;


ALTER FUNCTION public.camtrees_set_cc_tree_id() OWNER TO neondb_owner;

--
-- TOC entry 588 (class 1255 OID 762968)
-- Name: camtrees_tree_exists(text, text); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_tree_exists(p_site_name text, p_tree_number text) RETURNS boolean
    LANGUAGE plpgsql
    AS $$

	DECLARE
		v_tree_count INTEGER;
		v_site_id    INTEGER;
	
	BEGIN
		-- Get the site id
		SELECT id INTO v_site_id
		FROM site
		WHERE name = trim(p_site_name);

		-- Get count of trees with the v_site_id and p_tree_number
		SELECT COUNT(*)
		INTO v_tree_count
		FROM tree
		WHERE site_id = v_site_id
		AND tag_id = p_tree_number;
		
		RETURN v_tree_count > 0;
	END;
	$$;


ALTER FUNCTION public.camtrees_tree_exists(p_site_name text, p_tree_number text) OWNER TO neondb_owner;

--
-- TOC entry 659 (class 1255 OID 762969)
-- Name: camtrees_tree_gps_locked(text, text); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_tree_gps_locked(p_site_name text, p_tree_number text) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
		
	DECLARE
		v_site_id    INTEGER;
		v_gps_locked BOOLEAN;

	BEGIN
		-- Get the site_id
		SELECT id INTO v_site_id
		FROM site
		WHERE name = p_site_name;
		
		-- Get the gps_locked value
		SELECT gps_locked INTO v_gps_locked
		FROM tree
		WHERE site_id = v_site_id AND number = p_tree_number;
		
		RETURN v_gps_locked;
	END;
	$$;


ALTER FUNCTION public.camtrees_tree_gps_locked(p_site_name text, p_tree_number text) OWNER TO neondb_owner;

--
-- TOC entry 711 (class 1255 OID 1376257)
-- Name: camtrees_tree_tag_exists(text); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_tree_tag_exists(p_tag_id text) RETURNS boolean
    LANGUAGE plpgsql
    AS $$

	DECLARE
		v_tree_tag_count INTEGER;
	
	BEGIN
		-- Get count of trees with the v_site_id and p_tree_number
		SELECT COUNT(*)
		INTO v_tree_tag_count
		FROM tree_tag
		WHERE tag_id = p_tag_id;
		
		RETURN v_tree_tag_count > 0;
	END;
	$$;


ALTER FUNCTION public.camtrees_tree_tag_exists(p_tag_id text) OWNER TO neondb_owner;

--
-- TOC entry 834 (class 1255 OID 762970)
-- Name: camtrees_update_access_method(text, text, text); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_update_access_method(p_site_name text, p_tree_number text, p_access_method text) RETURNS boolean
    LANGUAGE plpgsql
    AS $$

	DECLARE
		v_site_id          INTEGER;
		v_access_method_id INTEGER;
		v_tree_id          INTEGER;
		v_rows_updated     INTEGER;

	BEGIN
		-- Get the site id
		SELECT id INTO v_site_id
		FROM site
		WHERE name = trim(p_site_name);
		IF v_site_id IS NULL THEN
			RAISE EXCEPTION 'site not found: %', p_site_name;
		END IF;

		-- Replace 'NULL' string values with NULL for various input parameters
		p_access_method  := NULLIF(p_access_method , 'NULL');
		
		-- Get the access_method id
		IF p_access_method IS NOT NULL THEN
			SELECT id INTO v_access_method_id FROM tree_access_method_type WHERE access_method = lower(p_access_method);
		END IF;
		IF v_access_method_id IS NULL THEN
			RAISE EXCEPTION 'Access method not found: %', p_access_method;
		END IF;

		-- Get the tree id
		SELECT id INTO v_tree_id
		FROM tree
		WHERE site_id = v_site_id AND tag_id = p_tree_number;
		IF v_tree_id IS NULL THEN
			RAISE EXCEPTION 'tree not found. Site: "%" Tag ID: "%"', p_site_name, p_tree_number;
		END IF;
		
		-- Update the tree with provided values
		UPDATE tree
		SET 
			access_method_id = v_access_method_id
		WHERE id = v_tree_id;
		
		GET DIAGNOSTICS v_rows_updated = ROW_COUNT;
		
		RETURN v_rows_updated > 0;
	END;
	$$;


ALTER FUNCTION public.camtrees_update_access_method(p_site_name text, p_tree_number text, p_access_method text) OWNER TO neondb_owner;

--
-- TOC entry 873 (class 1255 OID 1523721)
-- Name: camtrees_update_cc_tree(integer, text, text, text, text, double precision, double precision, integer, text, text, text, text, text, text, text, text, text, text, text, text, text, text, boolean, text, text, text, text, integer, text, boolean, boolean, boolean); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_update_cc_tree(p_id integer, p_tree_town text DEFAULT NULL::text, p_tree_state text DEFAULT NULL::text, p_tacf_tree_id text DEFAULT NULL::text, p_treesnap_tree_id text DEFAULT NULL::text, p_longitude double precision DEFAULT NULL::double precision, p_latitude double precision DEFAULT NULL::double precision, p_accuracy_gps_location integer DEFAULT NULL::integer, p_owner_last_name text DEFAULT NULL::text, p_owner_first_name text DEFAULT NULL::text, p_owner_phone_number text DEFAULT NULL::text, p_owner_email text DEFAULT NULL::text, p_alt_con_last_name text DEFAULT NULL::text, p_alt_con_first_name text DEFAULT NULL::text, p_alt_con_phone_number text DEFAULT NULL::text, p_alt_con_email text DEFAULT NULL::text, p_viewing_restriction text DEFAULT NULL::text, p_tree_street_address text DEFAULT NULL::text, p_how_to_find_tree text DEFAULT NULL::text, p_access_path text DEFAULT NULL::text, p_access_level text DEFAULT NULL::text, p_form text DEFAULT NULL::text, p_large_truck_access boolean DEFAULT NULL::boolean, p_pollination_method text DEFAULT NULL::text, p_harvest_method text DEFAULT NULL::text, p_sun_availability text DEFAULT NULL::text, p_tree_density text DEFAULT NULL::text, p_num_trees_nearby integer DEFAULT NULL::integer, p_planted_or_wild text DEFAULT NULL::text, p_planted_trees_nearby boolean DEFAULT NULL::boolean, p_leaf_collected boolean DEFAULT NULL::boolean, p_leaf_punch_collected boolean DEFAULT NULL::boolean) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_tree public.cc_tree%ROWTYPE;
    v_accept_gps boolean;
    v_coordinates_changed boolean;
    v_tree_town_id integer;
    v_viewing_restriction_id integer;
    v_access_path_id integer;
    v_access_level_id integer;
    v_form_id integer;
    v_pollination_method_id integer;
    v_harvest_method_id integer;
    v_sun_availability_id integer;
    v_tree_density_id integer;
    v_planted_or_wild_id integer;
BEGIN
    IF (p_longitude IS NULL) <> (p_latitude IS NULL) THEN
        RAISE EXCEPTION 'Longitude and latitude must be supplied together';
    END IF;
    IF p_longitude IS NOT NULL AND
       (p_longitude NOT BETWEEN -180 AND 180 OR p_latitude NOT BETWEEN -90 AND 90) THEN
        RAISE EXCEPTION 'Invalid GPS coordinates: longitude=%, latitude=%', p_longitude, p_latitude;
    END IF;
    IF p_accuracy_gps_location IS NOT NULL AND p_accuracy_gps_location < 0 THEN
        RAISE EXCEPTION 'GPS accuracy must be nonnegative';
    END IF;
    IF p_longitude IS NULL AND p_accuracy_gps_location IS NOT NULL THEN
        RAISE EXCEPTION 'GPS accuracy requires a coordinate pair';
    END IF;
    p_tacf_tree_id := NULLIF(BTRIM(p_tacf_tree_id), '');
    p_treesnap_tree_id := NULLIF(BTRIM(p_treesnap_tree_id), '');

    SELECT t.* INTO STRICT v_tree FROM public.cc_tree AS t
    WHERE t.id = p_id FOR UPDATE;

    -- Protect the existing external identifiers even if called independently.
    IF p_tacf_tree_id IS NOT NULL AND v_tree.tacf_tree_id IS NOT NULL
       AND p_tacf_tree_id <> v_tree.tacf_tree_id THEN
        RAISE EXCEPTION 'TACF Tree ID conflicts with stored ID for tree %', v_tree.cc_tree_id;
    END IF;
    IF p_treesnap_tree_id IS NOT NULL AND v_tree.treesnap_tree_id IS NOT NULL
       AND p_treesnap_tree_id <> v_tree.treesnap_tree_id THEN
        RAISE EXCEPTION 'TreeSnap Tree ID conflicts with stored ID for tree %', v_tree.cc_tree_id;
    END IF;

    v_accept_gps := p_longitude IS NOT NULL
        AND (v_tree.longitude IS NULL OR NOT v_tree.gps_locked);
    v_coordinates_changed := v_accept_gps AND
        (p_longitude IS DISTINCT FROM v_tree.longitude
         OR p_latitude IS DISTINCT FROM v_tree.latitude);

    -- Town names are resolved together with their state (code or full name).
    p_tree_town := NULLIF(BTRIM(p_tree_town), '');
    p_tree_state := NULLIF(BTRIM(p_tree_state), '');
    IF (p_tree_town IS NULL) <> (p_tree_state IS NULL) THEN
        RAISE EXCEPTION 'Town and state must be supplied together';
    END IF;
    IF p_tree_town IS NOT NULL THEN
        BEGIN
            SELECT t.id INTO STRICT v_tree_town_id
            FROM public.town AS t
            JOIN public.state AS s ON s.code = t.state_code
            WHERE LOWER(t.name) = LOWER(p_tree_town)
              AND (LOWER(s.code) = LOWER(p_tree_state)
                   OR LOWER(s.name) = LOWER(p_tree_state));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown town/state combination: %, %', p_tree_town, p_tree_state;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous town/state combination: %, %', p_tree_town, p_tree_state;
        END;
    END IF;

    -- Resolve viewing restriction only when provided.
    IF NULLIF(BTRIM(p_viewing_restriction), '') IS NOT NULL THEN
        BEGIN
            SELECT l.id INTO STRICT v_viewing_restriction_id
            FROM public.cc_tree_viewing_restriction_type AS l
            WHERE LOWER(l.viewing_restriction) = LOWER(BTRIM(p_viewing_restriction));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown viewing_restriction: %', p_viewing_restriction;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous viewing_restriction: %', p_viewing_restriction;
        END;
    END IF;

    -- Resolve access path only when provided.
    IF NULLIF(BTRIM(p_access_path), '') IS NOT NULL THEN
        BEGIN
            SELECT l.id INTO STRICT v_access_path_id
            FROM public.cc_tree_access_path_type AS l
            WHERE LOWER(l.access_path) = LOWER(BTRIM(p_access_path));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown access_path: %', p_access_path;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous access_path: %', p_access_path;
        END;
    END IF;

    -- Resolve access level only when provided.
    IF NULLIF(BTRIM(p_access_level), '') IS NOT NULL THEN
        BEGIN
            SELECT l.id INTO STRICT v_access_level_id
            FROM public.cc_tree_access_level_type AS l
            WHERE LOWER(l.access_level) = LOWER(BTRIM(p_access_level));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown access_level: %', p_access_level;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous access_level: %', p_access_level;
        END;
    END IF;

    -- Resolve form only when provided.
    IF NULLIF(BTRIM(p_form), '') IS NOT NULL THEN
        BEGIN
            SELECT l.id INTO STRICT v_form_id
            FROM public.cc_tree_form_type AS l
            WHERE LOWER(l.form) = LOWER(BTRIM(p_form));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown form: %', p_form;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous form: %', p_form;
        END;
    END IF;

    -- Resolve pollination method only when provided.
    IF NULLIF(BTRIM(p_pollination_method), '') IS NOT NULL THEN
        BEGIN
            SELECT l.id INTO STRICT v_pollination_method_id
            FROM public.cc_tree_pollination_method_type AS l
            WHERE LOWER(l.pollination_method) = LOWER(BTRIM(p_pollination_method));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown pollination_method: %', p_pollination_method;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous pollination_method: %', p_pollination_method;
        END;
    END IF;

    -- Resolve harvest method only when provided.
    IF NULLIF(BTRIM(p_harvest_method), '') IS NOT NULL THEN
        BEGIN
            SELECT l.id INTO STRICT v_harvest_method_id
            FROM public.cc_tree_harvest_method_type AS l
            WHERE LOWER(l.harvest_method) = LOWER(BTRIM(p_harvest_method));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown harvest_method: %', p_harvest_method;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous harvest_method: %', p_harvest_method;
        END;
    END IF;

    -- Resolve sun availability only when provided.
    IF NULLIF(BTRIM(p_sun_availability), '') IS NOT NULL THEN
        BEGIN
            SELECT l.id INTO STRICT v_sun_availability_id
            FROM public.cc_tree_sun_availability_type AS l
            WHERE LOWER(l.sun_availability) = LOWER(BTRIM(p_sun_availability));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown sun_availability: %', p_sun_availability;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous sun_availability: %', p_sun_availability;
        END;
    END IF;

    -- Resolve tree density only when provided.
    IF NULLIF(BTRIM(p_tree_density), '') IS NOT NULL THEN
        BEGIN
            SELECT l.id INTO STRICT v_tree_density_id
            FROM public.cc_tree_density_type AS l
            WHERE LOWER(l.density) = LOWER(BTRIM(p_tree_density));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown tree_density: %', p_tree_density;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous tree_density: %', p_tree_density;
        END;
    END IF;

    -- Resolve planted or wild only when provided.
    IF NULLIF(BTRIM(p_planted_or_wild), '') IS NOT NULL THEN
        BEGIN
            SELECT l.id INTO STRICT v_planted_or_wild_id
            FROM public.cc_tree_planted_or_wild_type AS l
            WHERE LOWER(l.planted_or_wild) = LOWER(BTRIM(p_planted_or_wild));
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE EXCEPTION 'Unknown planted_or_wild: %', p_planted_or_wild;
            WHEN TOO_MANY_ROWS THEN
                RAISE EXCEPTION 'Ambiguous planted_or_wild: %', p_planted_or_wild;
        END;
    END IF;

    UPDATE public.cc_tree AS t SET
        tree_town_id = COALESCE(v_tree_town_id, t.tree_town_id),
        owner_last_name = COALESCE(p_owner_last_name, t.owner_last_name),
        owner_first_name = COALESCE(p_owner_first_name, t.owner_first_name),
        owner_phone_number = COALESCE(p_owner_phone_number, t.owner_phone_number),
        owner_email = COALESCE(p_owner_email, t.owner_email),
        alt_con_last_name = COALESCE(p_alt_con_last_name, t.alt_con_last_name),
        alt_con_first_name = COALESCE(p_alt_con_first_name, t.alt_con_first_name),
        alt_con_phone_number = COALESCE(p_alt_con_phone_number, t.alt_con_phone_number),
        alt_con_email = COALESCE(p_alt_con_email, t.alt_con_email),
        viewing_restriction_id = COALESCE(v_viewing_restriction_id, t.viewing_restriction_id),
        tree_street_address = COALESCE(p_tree_street_address, t.tree_street_address),
        how_to_find_tree = COALESCE(p_how_to_find_tree, t.how_to_find_tree),
        access_path_id = COALESCE(v_access_path_id, t.access_path_id),
        access_level_id = COALESCE(v_access_level_id, t.access_level_id),
        form_id = COALESCE(v_form_id, t.form_id),
        large_truck_access = COALESCE(p_large_truck_access, t.large_truck_access),
        pollination_method_id = COALESCE(v_pollination_method_id, t.pollination_method_id),
        harvest_method_id = COALESCE(v_harvest_method_id, t.harvest_method_id),
        sun_availability_id = COALESCE(v_sun_availability_id, t.sun_availability_id),
        tree_density_id = COALESCE(v_tree_density_id, t.tree_density_id),
        num_trees_nearby = COALESCE(p_num_trees_nearby, t.num_trees_nearby),
        planted_or_wild_id = COALESCE(v_planted_or_wild_id, t.planted_or_wild_id),
        planted_trees_nearby = COALESCE(p_planted_trees_nearby, t.planted_trees_nearby),
        tacf_tree_id = COALESCE(t.tacf_tree_id, p_tacf_tree_id),
        treesnap_tree_id = COALESCE(t.treesnap_tree_id, p_treesnap_tree_id),
        leaf_collected = CASE WHEN t.leaf_collected IS TRUE THEN TRUE
            ELSE COALESCE(p_leaf_collected, t.leaf_collected) END,
        leaf_punch_collected = CASE WHEN t.leaf_punch_collected IS TRUE THEN TRUE
            ELSE COALESCE(p_leaf_punch_collected, t.leaf_punch_collected) END,

        -- Never mix accuracy from a different GPS reading.
        longitude = CASE WHEN v_accept_gps THEN p_longitude ELSE t.longitude END,
        latitude = CASE WHEN v_accept_gps THEN p_latitude ELSE t.latitude END,
        accuracy_gps_location = CASE WHEN v_accept_gps THEN p_accuracy_gps_location
            ELSE t.accuracy_gps_location END,
        gps_locked = CASE WHEN v_accept_gps THEN TRUE ELSE t.gps_locked END,
        elevation_in_feet = CASE WHEN v_coordinates_changed THEN NULL
            ELSE t.elevation_in_feet END
    WHERE t.id = p_id;

    RETURN p_id;
END;
$$;


ALTER FUNCTION public.camtrees_update_cc_tree(p_id integer, p_tree_town text, p_tree_state text, p_tacf_tree_id text, p_treesnap_tree_id text, p_longitude double precision, p_latitude double precision, p_accuracy_gps_location integer, p_owner_last_name text, p_owner_first_name text, p_owner_phone_number text, p_owner_email text, p_alt_con_last_name text, p_alt_con_first_name text, p_alt_con_phone_number text, p_alt_con_email text, p_viewing_restriction text, p_tree_street_address text, p_how_to_find_tree text, p_access_path text, p_access_level text, p_form text, p_large_truck_access boolean, p_pollination_method text, p_harvest_method text, p_sun_availability text, p_tree_density text, p_num_trees_nearby integer, p_planted_or_wild text, p_planted_trees_nearby boolean, p_leaf_collected boolean, p_leaf_punch_collected boolean) OWNER TO neondb_owner;

--
-- TOC entry 1169 (class 1255 OID 762971)
-- Name: camtrees_update_tree_form(text, text, text); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_update_tree_form(p_site_name text, p_tree_number text, p_tree_form text) RETURNS boolean
    LANGUAGE plpgsql
    AS $$

	DECLARE
		v_site_id      INTEGER;
		v_tree_form_id INTEGER;
		v_tree_id      INTEGER;
		v_rows_updated INTEGER;

	BEGIN
		-- Get the site id
		SELECT id INTO v_site_id
		FROM site
		WHERE name = trim(p_site_name);
		IF v_site_id IS NULL THEN
			RAISE EXCEPTION 'site not found: %', p_site_name;
		END IF;

		-- Replace 'NULL' string values with NULL for various input parameters
		p_tree_form  := NULLIF(p_tree_form , 'NULL');
		
		-- Get the tree_form id
		IF p_tree_form IS NOT NULL THEN
			SELECT id INTO v_tree_form_id FROM tree_form_type WHERE form = lower(p_tree_form);
		END IF;
		IF v_tree_form_id IS NULL THEN
			RAISE EXCEPTION 'tree form not found: %', p_tree_form;
		END IF;

		-- Get the tree id
		SELECT id INTO v_tree_id
		FROM tree
		WHERE site_id = v_site_id AND tag_id = p_tree_number;
		IF v_tree_id IS NULL THEN
			RAISE EXCEPTION 'tree not found. Site: "%" Tag ID: "%"', p_site_name, p_tree_number;
		END IF;
		
		-- Update the tree with provided values
		UPDATE tree
		SET 
			form_id = v_tree_form_id
		WHERE id = v_tree_id;
		
		GET DIAGNOSTICS v_rows_updated = ROW_COUNT;
		
		RETURN v_rows_updated > 0;
	END;
	$$;


ALTER FUNCTION public.camtrees_update_tree_form(p_site_name text, p_tree_number text, p_tree_form text) OWNER TO neondb_owner;

--
-- TOC entry 1053 (class 1255 OID 794624)
-- Name: camtrees_update_tree_gps(text, text, text, text, text); Type: FUNCTION; Schema: public; Owner: neondb_owner
--

CREATE FUNCTION public.camtrees_update_tree_gps(p_site_name text, p_tree_number text, p_longitude text, p_latitude text, p_access_note text) RETURNS boolean
    LANGUAGE plpgsql
    AS $$

	DECLARE
		v_access_note   TEXT;
		v_site_id       INTEGER;
		v_tree_id       INTEGER;
		v_rows_updated  INTEGER;
		v_existing_note TEXT;
		v_new_note      TEXT;

	BEGIN
		-- Get the site id
		SELECT id INTO v_site_id
		FROM site
		WHERE name = trim(p_site_name);
		IF v_site_id IS NULL THEN
			RAISE EXCEPTION 'site not found: %', p_site_name;
		END IF;
		
		-- Get the tree id
		SELECT id, access_note INTO v_tree_id, v_existing_note
		FROM tree
		WHERE site_id = v_site_id AND tag_id = p_tree_number;
		IF v_tree_id IS NULL THEN
			RAISE EXCEPTION 'tree not found. Site: "%" Tag ID: "%"', p_site_name, p_tree_number;
		END IF;

		-- Replace 'NULL' string values with NULL for various input parameters
		p_longitude     := NULLIF(p_longitude   , 'NULL');
		p_latitude      := NULLIF(p_latitude    , 'NULL');
		p_access_note   := NULLIF(p_access_note , 'NULL');
		
		-- Concatenate access notes
		IF p_access_note IS NOT NULL THEN
			IF v_existing_note IS NOT NULL AND trim(v_existing_note) != '' THEN
				v_new_note := v_existing_note || '; ' || p_access_note;
			ELSE
				v_new_note := p_access_note;
			END IF;
		ELSE
			v_new_note := v_existing_note;
		END IF;		

		-- Update the tree with provided values
		UPDATE tree
		SET 
			longitude     = p_longitude::DOUBLE PRECISION,
			latitude      = p_latitude::DOUBLE PRECISION,
			gps_locked    = true,
			access_note   = v_new_note
		WHERE id = v_tree_id;
		
		GET DIAGNOSTICS v_rows_updated = ROW_COUNT;
		
		RETURN v_rows_updated > 0;
	END;
	$$;


ALTER FUNCTION public.camtrees_update_tree_gps(p_site_name text, p_tree_number text, p_longitude text, p_latitude text, p_access_note text) OWNER TO neondb_owner;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 398 (class 1259 OID 1507329)
-- Name: cc_tree; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree (
    id integer NOT NULL,
    epicollect_uuid text,
    epicollect_created_at date,
    epicollect_uploaded_at date,
    volunteer_id integer NOT NULL,
    date date NOT NULL,
    owner_last_name text,
    owner_first_name text,
    owner_phone_number text,
    owner_email text,
    alt_con_last_name text,
    alt_con_first_name text,
    alt_con_phone_number text,
    alt_con_email text,
    viewing_restriction_id integer,
    cc_tree_id text NOT NULL,
    tacf_tree_id text,
    treesnap_tree_id text,
    tree_street_address text,
    tree_town_id integer NOT NULL,
    longitude double precision,
    latitude double precision,
    accuracy_gps_location integer,
    gps_locked boolean DEFAULT false NOT NULL,
    geog public.geography(Point,4326) GENERATED ALWAYS AS ((public.st_setsrid(public.st_makepoint(longitude, latitude), 4326))::public.geography) STORED,
    elevation_in_feet double precision,
    how_to_find_tree text,
    access_path_id integer,
    access_level_id integer,
    classification_id integer,
    form_id integer,
    large_truck_access boolean,
    pollination_method_id integer,
    harvest_method_id integer,
    leaf_collected boolean,
    leaf_punch_collected boolean,
    sun_availability_id integer,
    tree_density_id integer,
    num_trees_nearby integer,
    planted_or_wild_id integer,
    planted_trees_nearby boolean,
    note text,
    date_created date NOT NULL,
    date_updated date NOT NULL,
    CONSTRAINT cc_tree_accuracy_gps_location_check CHECK ((accuracy_gps_location >= 0)),
    CONSTRAINT cc_tree_check CHECK (((longitude IS NULL) = (latitude IS NULL))),
    CONSTRAINT cc_tree_check1 CHECK (((NOT gps_locked) OR ((longitude IS NOT NULL) AND (latitude IS NOT NULL)))),
    CONSTRAINT cc_tree_latitude_check CHECK (((latitude >= ('-90'::integer)::double precision) AND (latitude <= (90)::double precision))),
    CONSTRAINT cc_tree_longitude_check CHECK (((longitude >= ('-180'::integer)::double precision) AND (longitude <= (180)::double precision))),
    CONSTRAINT cc_tree_num_trees_nearby_check CHECK ((num_trees_nearby >= 0))
);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN id SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN epicollect_uuid SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN epicollect_created_at SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN epicollect_uploaded_at SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN volunteer_id SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN date SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN owner_last_name SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN owner_first_name SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN owner_phone_number SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN owner_email SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN alt_con_last_name SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN alt_con_first_name SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN alt_con_phone_number SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN alt_con_email SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN viewing_restriction_id SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN cc_tree_id SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN tacf_tree_id SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN treesnap_tree_id SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN tree_street_address SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN tree_town_id SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN longitude SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN latitude SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN accuracy_gps_location SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN gps_locked SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN geog SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN elevation_in_feet SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN how_to_find_tree SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN access_path_id SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN access_level_id SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN classification_id SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN form_id SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN large_truck_access SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN pollination_method_id SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN harvest_method_id SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN leaf_collected SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN leaf_punch_collected SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN sun_availability_id SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN tree_density_id SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN num_trees_nearby SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN planted_or_wild_id SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN planted_trees_nearby SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN note SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN date_created SET (pg_attver=1660205944);
ALTER TABLE ONLY public.cc_tree ALTER COLUMN date_updated SET (pg_attver=1660205944);


ALTER TABLE public.cc_tree OWNER TO neondb_owner;

--
-- TOC entry 404 (class 1259 OID 1515595)
-- Name: cc_tree_blight; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_blight (
    id integer NOT NULL,
    health_assessment_id integer NOT NULL,
    blight_id integer NOT NULL,
    date_created date NOT NULL,
    date_updated date NOT NULL
);
ALTER TABLE ONLY public.cc_tree_blight ALTER COLUMN id SET (pg_attver=1660815296);
ALTER TABLE ONLY public.cc_tree_blight ALTER COLUMN health_assessment_id SET (pg_attver=1660815296);
ALTER TABLE ONLY public.cc_tree_blight ALTER COLUMN blight_id SET (pg_attver=1660815296);
ALTER TABLE ONLY public.cc_tree_blight ALTER COLUMN date_created SET (pg_attver=1660815296);
ALTER TABLE ONLY public.cc_tree_blight ALTER COLUMN date_updated SET (pg_attver=1660815296);


ALTER TABLE public.cc_tree_blight OWNER TO neondb_owner;

--
-- TOC entry 392 (class 1259 OID 1450007)
-- Name: cc_tree_blight_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_blight_type (
    id integer NOT NULL,
    blight text NOT NULL
);
ALTER TABLE ONLY public.cc_tree_blight_type ALTER COLUMN id SET (pg_attver=1642423344);
ALTER TABLE ONLY public.cc_tree_blight_type ALTER COLUMN blight SET (pg_attver=1642423344);


ALTER TABLE public.cc_tree_blight_type OWNER TO neondb_owner;

--
-- TOC entry 5414 (class 0 OID 0)
-- Dependencies: 392
-- Name: TABLE cc_tree_blight_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.cc_tree_blight_type IS 'Lookup Table (cc_tree) - Visible blight';


--
-- TOC entry 5415 (class 0 OID 0)
-- Dependencies: 392
-- Name: COLUMN cc_tree_blight_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_blight_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5416 (class 0 OID 0)
-- Dependencies: 392
-- Name: COLUMN cc_tree_blight_type.blight; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_blight_type.blight IS 'Location on tree of visible blight';


--
-- TOC entry 406 (class 1259 OID 1515618)
-- Name: cc_tree_damage; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_damage (
    id integer NOT NULL,
    health_assessment_id integer NOT NULL,
    damage_id integer NOT NULL,
    date_created date NOT NULL,
    date_updated date NOT NULL
);
ALTER TABLE ONLY public.cc_tree_damage ALTER COLUMN id SET (pg_attver=1660880648);
ALTER TABLE ONLY public.cc_tree_damage ALTER COLUMN health_assessment_id SET (pg_attver=1660880648);
ALTER TABLE ONLY public.cc_tree_damage ALTER COLUMN damage_id SET (pg_attver=1660880648);
ALTER TABLE ONLY public.cc_tree_damage ALTER COLUMN date_created SET (pg_attver=1660880648);
ALTER TABLE ONLY public.cc_tree_damage ALTER COLUMN date_updated SET (pg_attver=1660880648);


ALTER TABLE public.cc_tree_damage OWNER TO neondb_owner;

--
-- TOC entry 388 (class 1259 OID 1449985)
-- Name: cc_tree_damage_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_damage_type (
    id integer NOT NULL,
    damage text NOT NULL
);
ALTER TABLE ONLY public.cc_tree_damage_type ALTER COLUMN id SET (pg_attver=1642370288);
ALTER TABLE ONLY public.cc_tree_damage_type ALTER COLUMN damage SET (pg_attver=1642370288);


ALTER TABLE public.cc_tree_damage_type OWNER TO neondb_owner;

--
-- TOC entry 5417 (class 0 OID 0)
-- Dependencies: 388
-- Name: TABLE cc_tree_damage_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.cc_tree_damage_type IS 'Lookup Table (cc_tree) - Visible damage to tree';


--
-- TOC entry 5418 (class 0 OID 0)
-- Dependencies: 388
-- Name: COLUMN cc_tree_damage_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_damage_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5419 (class 0 OID 0)
-- Dependencies: 388
-- Name: COLUMN cc_tree_damage_type.damage; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_damage_type.damage IS 'Location on tree of any visible damage';


--
-- TOC entry 400 (class 1259 OID 1515521)
-- Name: cc_tree_health_assessment; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_health_assessment (
    id integer NOT NULL,
    epicollect_uuid text NOT NULL,
    epicollect_created_at date NOT NULL,
    epicollect_uploaded_at date NOT NULL,
    volunteer_id integer NOT NULL,
    date date NOT NULL,
    health_id integer NOT NULL,
    peeling_bark boolean,
    live_crown_ratio integer,
    diameter_in_inches integer,
    height_in_inches integer,
    nuts_present_id integer NOT NULL,
    last_years_nuts boolean,
    catkins boolean,
    blossoms boolean,
    note text,
    date_created date NOT NULL,
    date_updated date NOT NULL,
    cc_tree_id integer NOT NULL,
    CONSTRAINT cc_tree_health_assessment_diameter_in_inches_check CHECK ((diameter_in_inches >= 0)),
    CONSTRAINT cc_tree_health_assessment_height_in_inches_check CHECK ((height_in_inches >= 0)),
    CONSTRAINT cc_tree_health_assessment_live_crown_ratio_check CHECK (((live_crown_ratio >= 0) AND (live_crown_ratio <= 100)))
);
ALTER TABLE ONLY public.cc_tree_health_assessment ALTER COLUMN id SET (pg_attver=1660685592);
ALTER TABLE ONLY public.cc_tree_health_assessment ALTER COLUMN epicollect_uuid SET (pg_attver=1660685592);
ALTER TABLE ONLY public.cc_tree_health_assessment ALTER COLUMN epicollect_created_at SET (pg_attver=1660685592);
ALTER TABLE ONLY public.cc_tree_health_assessment ALTER COLUMN epicollect_uploaded_at SET (pg_attver=1660685592);
ALTER TABLE ONLY public.cc_tree_health_assessment ALTER COLUMN volunteer_id SET (pg_attver=1660685592);
ALTER TABLE ONLY public.cc_tree_health_assessment ALTER COLUMN date SET (pg_attver=1660685592);
ALTER TABLE ONLY public.cc_tree_health_assessment ALTER COLUMN health_id SET (pg_attver=1660685592);
ALTER TABLE ONLY public.cc_tree_health_assessment ALTER COLUMN peeling_bark SET (pg_attver=1660685592);
ALTER TABLE ONLY public.cc_tree_health_assessment ALTER COLUMN live_crown_ratio SET (pg_attver=1660685592);
ALTER TABLE ONLY public.cc_tree_health_assessment ALTER COLUMN diameter_in_inches SET (pg_attver=1660685592);
ALTER TABLE ONLY public.cc_tree_health_assessment ALTER COLUMN height_in_inches SET (pg_attver=1660685592);
ALTER TABLE ONLY public.cc_tree_health_assessment ALTER COLUMN nuts_present_id SET (pg_attver=1660685592);
ALTER TABLE ONLY public.cc_tree_health_assessment ALTER COLUMN last_years_nuts SET (pg_attver=1660685592);
ALTER TABLE ONLY public.cc_tree_health_assessment ALTER COLUMN catkins SET (pg_attver=1660685592);
ALTER TABLE ONLY public.cc_tree_health_assessment ALTER COLUMN blossoms SET (pg_attver=1660685592);
ALTER TABLE ONLY public.cc_tree_health_assessment ALTER COLUMN note SET (pg_attver=1660685592);
ALTER TABLE ONLY public.cc_tree_health_assessment ALTER COLUMN date_created SET (pg_attver=1660685592);
ALTER TABLE ONLY public.cc_tree_health_assessment ALTER COLUMN date_updated SET (pg_attver=1660685592);
ALTER TABLE ONLY public.cc_tree_health_assessment ALTER COLUMN cc_tree_id SET (pg_attver=1660685592);


ALTER TABLE public.cc_tree_health_assessment OWNER TO neondb_owner;

--
-- TOC entry 368 (class 1259 OID 1425409)
-- Name: cc_tree_health_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_health_type (
    id integer NOT NULL,
    health text NOT NULL
);
ALTER TABLE ONLY public.cc_tree_health_type ALTER COLUMN id SET (pg_attver=1634581440);
ALTER TABLE ONLY public.cc_tree_health_type ALTER COLUMN health SET (pg_attver=1634581440);


ALTER TABLE public.cc_tree_health_type OWNER TO neondb_owner;

--
-- TOC entry 5420 (class 0 OID 0)
-- Dependencies: 368
-- Name: TABLE cc_tree_health_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.cc_tree_health_type IS 'Lookup Table (cc_tree) - Tree health';


--
-- TOC entry 5421 (class 0 OID 0)
-- Dependencies: 368
-- Name: COLUMN cc_tree_health_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_health_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5422 (class 0 OID 0)
-- Dependencies: 368
-- Name: COLUMN cc_tree_health_type.health; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_health_type.health IS 'The tree health';


--
-- TOC entry 396 (class 1259 OID 1499158)
-- Name: cc_tree_nuts_present_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_nuts_present_type (
    id integer NOT NULL,
    nuts_present text NOT NULL
);
ALTER TABLE ONLY public.cc_tree_nuts_present_type ALTER COLUMN id SET (pg_attver=1657734240);
ALTER TABLE ONLY public.cc_tree_nuts_present_type ALTER COLUMN nuts_present SET (pg_attver=1657734240);


ALTER TABLE public.cc_tree_nuts_present_type OWNER TO neondb_owner;

--
-- TOC entry 5423 (class 0 OID 0)
-- Dependencies: 396
-- Name: TABLE cc_tree_nuts_present_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.cc_tree_nuts_present_type IS 'Lookup Table (cc_tree) - Nut quantity produced by the tree';


--
-- TOC entry 5424 (class 0 OID 0)
-- Dependencies: 396
-- Name: COLUMN cc_tree_nuts_present_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_nuts_present_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5425 (class 0 OID 0)
-- Dependencies: 396
-- Name: COLUMN cc_tree_nuts_present_type.nuts_present; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_nuts_present_type.nuts_present IS 'Nut quantity';


--
-- TOC entry 408 (class 1259 OID 1515642)
-- Name: cc_tree_sprouting; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_sprouting (
    id integer NOT NULL,
    health_assessment_id integer NOT NULL,
    sprouting_id integer NOT NULL,
    date_created date NOT NULL,
    date_updated date NOT NULL
);
ALTER TABLE ONLY public.cc_tree_sprouting ALTER COLUMN id SET (pg_attver=1660939792);
ALTER TABLE ONLY public.cc_tree_sprouting ALTER COLUMN health_assessment_id SET (pg_attver=1660939792);
ALTER TABLE ONLY public.cc_tree_sprouting ALTER COLUMN sprouting_id SET (pg_attver=1660939792);
ALTER TABLE ONLY public.cc_tree_sprouting ALTER COLUMN date_created SET (pg_attver=1660939792);
ALTER TABLE ONLY public.cc_tree_sprouting ALTER COLUMN date_updated SET (pg_attver=1660939792);


ALTER TABLE public.cc_tree_sprouting OWNER TO neondb_owner;

--
-- TOC entry 390 (class 1259 OID 1449996)
-- Name: cc_tree_sprouting_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_sprouting_type (
    id integer NOT NULL,
    sprouting text NOT NULL
);
ALTER TABLE ONLY public.cc_tree_sprouting_type ALTER COLUMN id SET (pg_attver=1642397344);
ALTER TABLE ONLY public.cc_tree_sprouting_type ALTER COLUMN sprouting SET (pg_attver=1642397344);


ALTER TABLE public.cc_tree_sprouting_type OWNER TO neondb_owner;

--
-- TOC entry 5426 (class 0 OID 0)
-- Dependencies: 390
-- Name: TABLE cc_tree_sprouting_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.cc_tree_sprouting_type IS 'Lookup Table (cc_tree) - Visible tree sprouting';


--
-- TOC entry 5427 (class 0 OID 0)
-- Dependencies: 390
-- Name: COLUMN cc_tree_sprouting_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_sprouting_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5428 (class 0 OID 0)
-- Dependencies: 390
-- Name: COLUMN cc_tree_sprouting_type.sprouting; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_sprouting_type.sprouting IS 'Location on tree of any sprouting';


--
-- TOC entry 230 (class 1259 OID 762982)
-- Name: volunteer; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.volunteer (
    id integer NOT NULL,
    email text NOT NULL,
    first_name text NOT NULL,
    last_name text NOT NULL,
    title text,
    status_id integer NOT NULL,
    town_id integer,
    date_created date NOT NULL,
    date_updated date NOT NULL
);


ALTER TABLE public.volunteer OWNER TO neondb_owner;

--
-- TOC entry 5429 (class 0 OID 0)
-- Dependencies: 230
-- Name: TABLE volunteer; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.volunteer IS 'Volunteers. All persons referenced in any table must appear in this table.';


--
-- TOC entry 5430 (class 0 OID 0)
-- Dependencies: 230
-- Name: COLUMN volunteer.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5431 (class 0 OID 0)
-- Dependencies: 230
-- Name: COLUMN volunteer.email; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer.email IS 'The volunteer''s email address';


--
-- TOC entry 5432 (class 0 OID 0)
-- Dependencies: 230
-- Name: COLUMN volunteer.first_name; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer.first_name IS 'The volunteer''s first name';


--
-- TOC entry 5433 (class 0 OID 0)
-- Dependencies: 230
-- Name: COLUMN volunteer.last_name; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer.last_name IS 'The volunteer''s last name';


--
-- TOC entry 5434 (class 0 OID 0)
-- Dependencies: 230
-- Name: COLUMN volunteer.title; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer.title IS 'The volunteer''s title';


--
-- TOC entry 5435 (class 0 OID 0)
-- Dependencies: 230
-- Name: COLUMN volunteer.status_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer.status_id IS 'The volunteer''s status (active, inactive, etc)';


--
-- TOC entry 5436 (class 0 OID 0)
-- Dependencies: 230
-- Name: COLUMN volunteer.town_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer.town_id IS 'The volunteer''s home town';


--
-- TOC entry 5437 (class 0 OID 0)
-- Dependencies: 230
-- Name: COLUMN volunteer.date_created; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer.date_created IS 'The date the record was created';


--
-- TOC entry 5438 (class 0 OID 0)
-- Dependencies: 230
-- Name: COLUMN volunteer.date_updated; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer.date_updated IS 'The date the record was most recently updated';


--
-- TOC entry 411 (class 1259 OID 1531914)
-- Name: cam_cc_tree_health_assessment; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_cc_tree_health_assessment AS
 SELECT a.id,
    t.cc_tree_id,
    t.tacf_tree_id,
    t.treesnap_tree_id,
    a.epicollect_uuid,
    a.epicollect_created_at,
    a.epicollect_uploaded_at,
    ((v.first_name || ' '::text) || v.last_name) AS volunteer,
    v.email AS volunteer_email,
    a.date,
    h.health,
    d.significant_damage,
    a.peeling_bark,
    sp.sprouting_evident,
    b.blight_visible,
    a.live_crown_ratio,
    a.diameter_in_inches,
    a.height_in_inches,
    n.nuts_present,
    a.last_years_nuts,
    a.catkins,
    a.blossoms,
    a.note,
    a.date_created,
    a.date_updated
   FROM (((((((public.cc_tree_health_assessment a
     LEFT JOIN public.cc_tree t ON ((t.id = a.cc_tree_id)))
     LEFT JOIN public.volunteer v ON ((v.id = a.volunteer_id)))
     LEFT JOIN public.cc_tree_health_type h ON ((h.id = a.health_id)))
     LEFT JOIN public.cc_tree_nuts_present_type n ON ((n.id = a.nuts_present_id)))
     LEFT JOIN LATERAL ( SELECT string_agg(dt.damage, ', '::text ORDER BY dt.damage) AS significant_damage
           FROM (public.cc_tree_damage j
             JOIN public.cc_tree_damage_type dt ON ((dt.id = j.damage_id)))
          WHERE (j.health_assessment_id = a.id)) d ON (true))
     LEFT JOIN LATERAL ( SELECT string_agg(st.sprouting, ', '::text ORDER BY st.sprouting) AS sprouting_evident
           FROM (public.cc_tree_sprouting j
             JOIN public.cc_tree_sprouting_type st ON ((st.id = j.sprouting_id)))
          WHERE (j.health_assessment_id = a.id)) sp ON (true))
     LEFT JOIN LATERAL ( SELECT string_agg(bt.blight, ', '::text ORDER BY bt.blight) AS blight_visible
           FROM (public.cc_tree_blight j
             JOIN public.cc_tree_blight_type bt ON ((bt.id = j.blight_id)))
          WHERE (j.health_assessment_id = a.id)) b ON (true))
  ORDER BY t.id, a.date, a.id;


ALTER VIEW public.cam_cc_tree_health_assessment OWNER TO neondb_owner;

--
-- TOC entry 374 (class 1259 OID 1441804)
-- Name: cc_tree_access_level_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_access_level_type (
    id integer NOT NULL,
    access_level text NOT NULL
);
ALTER TABLE ONLY public.cc_tree_access_level_type ALTER COLUMN id SET (pg_attver=1641459200);
ALTER TABLE ONLY public.cc_tree_access_level_type ALTER COLUMN access_level SET (pg_attver=1641459200);


ALTER TABLE public.cc_tree_access_level_type OWNER TO neondb_owner;

--
-- TOC entry 5439 (class 0 OID 0)
-- Dependencies: 374
-- Name: TABLE cc_tree_access_level_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.cc_tree_access_level_type IS 'Lookup Table (cc_tree) - Ease of access for trees';


--
-- TOC entry 5440 (class 0 OID 0)
-- Dependencies: 374
-- Name: COLUMN cc_tree_access_level_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_access_level_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5441 (class 0 OID 0)
-- Dependencies: 374
-- Name: COLUMN cc_tree_access_level_type.access_level; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_access_level_type.access_level IS 'Ease of access to tree';


--
-- TOC entry 372 (class 1259 OID 1441793)
-- Name: cc_tree_access_path_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_access_path_type (
    id integer NOT NULL,
    access_path text NOT NULL
);
ALTER TABLE ONLY public.cc_tree_access_path_type ALTER COLUMN id SET (pg_attver=1641416632);
ALTER TABLE ONLY public.cc_tree_access_path_type ALTER COLUMN access_path SET (pg_attver=1641416632);


ALTER TABLE public.cc_tree_access_path_type OWNER TO neondb_owner;

--
-- TOC entry 5442 (class 0 OID 0)
-- Dependencies: 372
-- Name: TABLE cc_tree_access_path_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.cc_tree_access_path_type IS 'Lookup Table (cc_tree) - Access path to a tree';


--
-- TOC entry 5443 (class 0 OID 0)
-- Dependencies: 372
-- Name: COLUMN cc_tree_access_path_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_access_path_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5444 (class 0 OID 0)
-- Dependencies: 372
-- Name: COLUMN cc_tree_access_path_type.access_path; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_access_path_type.access_path IS 'Type of path to access tree';


--
-- TOC entry 394 (class 1259 OID 1490956)
-- Name: cc_tree_classification_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_classification_type (
    id integer NOT NULL,
    classification text NOT NULL
);
ALTER TABLE ONLY public.cc_tree_classification_type ALTER COLUMN id SET (pg_attver=1653645064);
ALTER TABLE ONLY public.cc_tree_classification_type ALTER COLUMN classification SET (pg_attver=1653645064);


ALTER TABLE public.cc_tree_classification_type OWNER TO neondb_owner;

--
-- TOC entry 5445 (class 0 OID 0)
-- Dependencies: 394
-- Name: TABLE cc_tree_classification_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.cc_tree_classification_type IS 'Lookup Table (cc_tree) - Tree classification';


--
-- TOC entry 5446 (class 0 OID 0)
-- Dependencies: 394
-- Name: COLUMN cc_tree_classification_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_classification_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5447 (class 0 OID 0)
-- Dependencies: 394
-- Name: COLUMN cc_tree_classification_type.classification; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_classification_type.classification IS 'The botanical categorization of the tree';


--
-- TOC entry 384 (class 1259 OID 1441881)
-- Name: cc_tree_density_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_density_type (
    id integer NOT NULL,
    density text NOT NULL
);
ALTER TABLE ONLY public.cc_tree_density_type ALTER COLUMN id SET (pg_attver=1641726456);
ALTER TABLE ONLY public.cc_tree_density_type ALTER COLUMN density SET (pg_attver=1641726456);


ALTER TABLE public.cc_tree_density_type OWNER TO neondb_owner;

--
-- TOC entry 5448 (class 0 OID 0)
-- Dependencies: 384
-- Name: TABLE cc_tree_density_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.cc_tree_density_type IS 'Lookup Table (cc_tree) - Tree density';


--
-- TOC entry 5449 (class 0 OID 0)
-- Dependencies: 384
-- Name: COLUMN cc_tree_density_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_density_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5450 (class 0 OID 0)
-- Dependencies: 384
-- Name: COLUMN cc_tree_density_type.density; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_density_type.density IS 'Is the Tree an ISOLATED tree or a tree in a GROVE of other chestnut trees';


--
-- TOC entry 376 (class 1259 OID 1441815)
-- Name: cc_tree_form_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_form_type (
    id integer NOT NULL,
    form text NOT NULL
);
ALTER TABLE ONLY public.cc_tree_form_type ALTER COLUMN id SET (pg_attver=1641484064);
ALTER TABLE ONLY public.cc_tree_form_type ALTER COLUMN form SET (pg_attver=1641484064);


ALTER TABLE public.cc_tree_form_type OWNER TO neondb_owner;

--
-- TOC entry 5451 (class 0 OID 0)
-- Dependencies: 376
-- Name: TABLE cc_tree_form_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.cc_tree_form_type IS 'Lookup Table (cc_tree) - Tree shape';


--
-- TOC entry 5452 (class 0 OID 0)
-- Dependencies: 376
-- Name: COLUMN cc_tree_form_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_form_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5453 (class 0 OID 0)
-- Dependencies: 376
-- Name: COLUMN cc_tree_form_type.form; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_form_type.form IS 'The tree form (straight or branching)';


--
-- TOC entry 380 (class 1259 OID 1441849)
-- Name: cc_tree_harvest_method_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_harvest_method_type (
    id integer NOT NULL,
    harvest_method text NOT NULL
);
ALTER TABLE ONLY public.cc_tree_harvest_method_type ALTER COLUMN id SET (pg_attver=1641614768);
ALTER TABLE ONLY public.cc_tree_harvest_method_type ALTER COLUMN harvest_method SET (pg_attver=1641614768);


ALTER TABLE public.cc_tree_harvest_method_type OWNER TO neondb_owner;

--
-- TOC entry 5454 (class 0 OID 0)
-- Dependencies: 380
-- Name: TABLE cc_tree_harvest_method_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.cc_tree_harvest_method_type IS 'Lookup Table (cc_tree) - Access method to harvest tree';


--
-- TOC entry 5455 (class 0 OID 0)
-- Dependencies: 380
-- Name: COLUMN cc_tree_harvest_method_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_harvest_method_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5456 (class 0 OID 0)
-- Dependencies: 380
-- Name: COLUMN cc_tree_harvest_method_type.harvest_method; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_harvest_method_type.harvest_method IS 'Best method to harvest tree nuts';


--
-- TOC entry 386 (class 1259 OID 1441892)
-- Name: cc_tree_planted_or_wild_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_planted_or_wild_type (
    id integer NOT NULL,
    planted_or_wild text NOT NULL
);
ALTER TABLE ONLY public.cc_tree_planted_or_wild_type ALTER COLUMN id SET (pg_attver=1641754832);
ALTER TABLE ONLY public.cc_tree_planted_or_wild_type ALTER COLUMN planted_or_wild SET (pg_attver=1641754832);


ALTER TABLE public.cc_tree_planted_or_wild_type OWNER TO neondb_owner;

--
-- TOC entry 5457 (class 0 OID 0)
-- Dependencies: 386
-- Name: TABLE cc_tree_planted_or_wild_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.cc_tree_planted_or_wild_type IS 'Lookup Table (cc_tree) - Is tree PLANTED or WILD';


--
-- TOC entry 5458 (class 0 OID 0)
-- Dependencies: 386
-- Name: COLUMN cc_tree_planted_or_wild_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_planted_or_wild_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5459 (class 0 OID 0)
-- Dependencies: 386
-- Name: COLUMN cc_tree_planted_or_wild_type.planted_or_wild; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_planted_or_wild_type.planted_or_wild IS 'Is the tree a PLANTED or WILD tree';


--
-- TOC entry 378 (class 1259 OID 1441838)
-- Name: cc_tree_pollination_method_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_pollination_method_type (
    id integer NOT NULL,
    pollination_method text NOT NULL
);
ALTER TABLE ONLY public.cc_tree_pollination_method_type ALTER COLUMN id SET (pg_attver=1641573104);
ALTER TABLE ONLY public.cc_tree_pollination_method_type ALTER COLUMN pollination_method SET (pg_attver=1641573104);


ALTER TABLE public.cc_tree_pollination_method_type OWNER TO neondb_owner;

--
-- TOC entry 5460 (class 0 OID 0)
-- Dependencies: 378
-- Name: TABLE cc_tree_pollination_method_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.cc_tree_pollination_method_type IS 'Lookup Table (cc_tree) - Access method to pollinate tree';


--
-- TOC entry 5461 (class 0 OID 0)
-- Dependencies: 378
-- Name: COLUMN cc_tree_pollination_method_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_pollination_method_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5462 (class 0 OID 0)
-- Dependencies: 378
-- Name: COLUMN cc_tree_pollination_method_type.pollination_method; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_pollination_method_type.pollination_method IS 'Best method to pollinate the tree';


--
-- TOC entry 382 (class 1259 OID 1441860)
-- Name: cc_tree_sun_availability_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_sun_availability_type (
    id integer NOT NULL,
    sun_availability text NOT NULL
);
ALTER TABLE ONLY public.cc_tree_sun_availability_type ALTER COLUMN id SET (pg_attver=1641682008);
ALTER TABLE ONLY public.cc_tree_sun_availability_type ALTER COLUMN sun_availability SET (pg_attver=1641682008);


ALTER TABLE public.cc_tree_sun_availability_type OWNER TO neondb_owner;

--
-- TOC entry 5463 (class 0 OID 0)
-- Dependencies: 382
-- Name: TABLE cc_tree_sun_availability_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.cc_tree_sun_availability_type IS 'Lookup Table (cc_tree) - Tree sun availability';


--
-- TOC entry 5464 (class 0 OID 0)
-- Dependencies: 382
-- Name: COLUMN cc_tree_sun_availability_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_sun_availability_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5465 (class 0 OID 0)
-- Dependencies: 382
-- Name: COLUMN cc_tree_sun_availability_type.sun_availability; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_sun_availability_type.sun_availability IS 'Levell of sun the tree receives';


--
-- TOC entry 370 (class 1259 OID 1433611)
-- Name: cc_tree_viewing_restriction_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_viewing_restriction_type (
    id integer NOT NULL,
    viewing_restriction text NOT NULL
);
ALTER TABLE ONLY public.cc_tree_viewing_restriction_type ALTER COLUMN id SET (pg_attver=1635397192);
ALTER TABLE ONLY public.cc_tree_viewing_restriction_type ALTER COLUMN viewing_restriction SET (pg_attver=1635397192);


ALTER TABLE public.cc_tree_viewing_restriction_type OWNER TO neondb_owner;

--
-- TOC entry 5466 (class 0 OID 0)
-- Dependencies: 370
-- Name: TABLE cc_tree_viewing_restriction_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.cc_tree_viewing_restriction_type IS 'Lookup Table (cc_tree) - Tree Viewing Restriction';


--
-- TOC entry 5467 (class 0 OID 0)
-- Dependencies: 370
-- Name: COLUMN cc_tree_viewing_restriction_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_viewing_restriction_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5468 (class 0 OID 0)
-- Dependencies: 370
-- Name: COLUMN cc_tree_viewing_restriction_type.viewing_restriction; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.cc_tree_viewing_restriction_type.viewing_restriction IS 'Restrictions placed on viewing the tree';


--
-- TOC entry 240 (class 1259 OID 763065)
-- Name: state; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.state (
    code character varying(2) NOT NULL,
    name text NOT NULL,
    CONSTRAINT state_code_check CHECK ((char_length((code)::text) = 2))
);


ALTER TABLE public.state OWNER TO neondb_owner;

--
-- TOC entry 5469 (class 0 OID 0)
-- Dependencies: 240
-- Name: TABLE state; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.state IS 'Lookup Table (state) - State codes plus Washing D.C.';


--
-- TOC entry 5470 (class 0 OID 0)
-- Dependencies: 240
-- Name: COLUMN state.code; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.state.code IS 'The two letter postal code';


--
-- TOC entry 5471 (class 0 OID 0)
-- Dependencies: 240
-- Name: COLUMN state.name; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.state.name IS 'The state name';


--
-- TOC entry 235 (class 1259 OID 763024)
-- Name: town; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.town (
    id integer NOT NULL,
    name text NOT NULL,
    state_code character varying(2) NOT NULL,
    CONSTRAINT town_state_code_check CHECK ((char_length((state_code)::text) = 2))
);


ALTER TABLE public.town OWNER TO neondb_owner;

--
-- TOC entry 5472 (class 0 OID 0)
-- Dependencies: 235
-- Name: TABLE town; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.town IS 'Lookup Table (town) - All towns in Maine with a few towns from other states';


--
-- TOC entry 5473 (class 0 OID 0)
-- Dependencies: 235
-- Name: COLUMN town.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.town.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5474 (class 0 OID 0)
-- Dependencies: 235
-- Name: COLUMN town.name; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.town.name IS 'The town name';


--
-- TOC entry 5475 (class 0 OID 0)
-- Dependencies: 235
-- Name: COLUMN town.state_code; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.town.state_code IS 'The state name';


--
-- TOC entry 409 (class 1259 OID 1531904)
-- Name: cam_cc_tree; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_cc_tree AS
 SELECT t.geog AS gis_map_view,
    t.id,
    t.cc_tree_id,
    t.tacf_tree_id,
    t.treesnap_tree_id,
    t.epicollect_uuid,
    t.epicollect_created_at,
    t.epicollect_uploaded_at,
    ((v.first_name || ' '::text) || v.last_name) AS volunteer,
    v.email AS volunteer_email,
    t.date,
    t.owner_last_name,
    t.owner_first_name,
    t.owner_phone_number,
    t.owner_email,
    t.alt_con_last_name,
    t.alt_con_first_name,
    t.alt_con_phone_number,
    t.alt_con_email,
    vr.viewing_restriction,
    t.tree_street_address,
    town.name AS tree_town,
    town.state_code AS tree_state,
    s.name AS tree_state_name,
    t.latitude,
    t.longitude,
    t.accuracy_gps_location,
    t.gps_locked,
    t.elevation_in_feet,
    t.how_to_find_tree,
    ap.access_path,
    al.access_level,
    c.classification,
    f.form,
    t.large_truck_access,
    pm.pollination_method,
    hm.harvest_method,
    t.leaf_collected,
    t.leaf_punch_collected,
    sa.sun_availability,
    td.density AS tree_density,
    t.num_trees_nearby,
    pw.planted_or_wild,
    t.planted_trees_nearby,
    t.note,
    t.date_created,
    t.date_updated,
    ha.id AS latest_health_assessment_id,
    ha.date AS latest_health_assessment_date,
    ha.volunteer AS latest_health_assessment_volunteer,
    ha.volunteer_email AS latest_health_assessment_volunteer_email,
    ha.epicollect_uuid AS latest_health_assessment_epicollect_uuid,
    ha.epicollect_created_at AS latest_health_assessment_epicollect_created_at,
    ha.epicollect_uploaded_at AS latest_health_assessment_epicollect_uploaded_at,
    latest_values.health AS latest_health,
    latest_values.health_date AS latest_health_date,
    latest_values.significant_damage AS latest_significant_damage,
    latest_values.significant_damage_date AS latest_significant_damage_date,
    latest_values.peeling_bark AS latest_peeling_bark,
    latest_values.peeling_bark_date AS latest_peeling_bark_date,
    latest_values.sprouting_evident AS latest_sprouting_evident,
    latest_values.sprouting_evident_date AS latest_sprouting_evident_date,
    latest_values.blight_visible AS latest_blight_visible,
    latest_values.blight_visible_date AS latest_blight_visible_date,
    latest_values.live_crown_ratio AS latest_live_crown_ratio,
    latest_values.live_crown_ratio_date AS latest_live_crown_ratio_date,
    latest_values.diameter_in_inches AS latest_diameter_in_inches,
    latest_values.diameter_in_inches_date AS latest_diameter_in_inches_date,
    latest_values.height_in_inches AS latest_height_in_inches,
    latest_values.height_in_inches_date AS latest_height_in_inches_date,
    latest_values.nuts_present AS latest_nuts_present,
    latest_values.nuts_present_date AS latest_nuts_present_date,
    latest_values.last_years_nuts AS latest_last_years_nuts,
    latest_values.last_years_nuts_date AS latest_last_years_nuts_date,
    latest_values.catkins AS latest_catkins,
    latest_values.catkins_date AS latest_catkins_date,
    latest_values.blossoms AS latest_blossoms,
    latest_values.blossoms_date AS latest_blossoms_date,
    latest_values.note AS latest_health_assessment_note,
    latest_values.note_date AS latest_health_assessment_note_date,
    ha.date_created AS latest_health_assessment_date_created,
    ha.date_updated AS latest_health_assessment_date_updated
   FROM ((((((((((((((((public.cc_tree t
     LEFT JOIN public.volunteer v ON ((v.id = t.volunteer_id)))
     LEFT JOIN public.town town ON ((town.id = t.tree_town_id)))
     LEFT JOIN public.state s ON (((s.code)::text = (town.state_code)::text)))
     LEFT JOIN public.cc_tree_viewing_restriction_type vr ON ((vr.id = t.viewing_restriction_id)))
     LEFT JOIN public.cc_tree_access_path_type ap ON ((ap.id = t.access_path_id)))
     LEFT JOIN public.cc_tree_access_level_type al ON ((al.id = t.access_level_id)))
     LEFT JOIN public.cc_tree_classification_type c ON ((c.id = t.classification_id)))
     LEFT JOIN public.cc_tree_form_type f ON ((f.id = t.form_id)))
     LEFT JOIN public.cc_tree_pollination_method_type pm ON ((pm.id = t.pollination_method_id)))
     LEFT JOIN public.cc_tree_harvest_method_type hm ON ((hm.id = t.harvest_method_id)))
     LEFT JOIN public.cc_tree_sun_availability_type sa ON ((sa.id = t.sun_availability_id)))
     LEFT JOIN public.cc_tree_density_type td ON ((td.id = t.tree_density_id)))
     LEFT JOIN public.cc_tree_planted_or_wild_type pw ON ((pw.id = t.planted_or_wild_id)))
     LEFT JOIN LATERAL ( SELECT a.id
           FROM public.cc_tree_health_assessment a
          WHERE (a.cc_tree_id = t.id)
          ORDER BY a.date DESC, a.id DESC
         LIMIT 1) latest ON (true))
     LEFT JOIN public.cam_cc_tree_health_assessment ha ON ((ha.id = latest.id)))
     LEFT JOIN LATERAL ( SELECT (array_agg(a.health ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.health IS NOT NULL)))[1] AS health,
            (array_agg(a.date ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.health IS NOT NULL)))[1] AS health_date,
            (array_agg(a.significant_damage ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.significant_damage IS NOT NULL)))[1] AS significant_damage,
            (array_agg(a.date ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.significant_damage IS NOT NULL)))[1] AS significant_damage_date,
            (array_agg(a.peeling_bark ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.peeling_bark IS NOT NULL)))[1] AS peeling_bark,
            (array_agg(a.date ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.peeling_bark IS NOT NULL)))[1] AS peeling_bark_date,
            (array_agg(a.sprouting_evident ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.sprouting_evident IS NOT NULL)))[1] AS sprouting_evident,
            (array_agg(a.date ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.sprouting_evident IS NOT NULL)))[1] AS sprouting_evident_date,
            (array_agg(a.blight_visible ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.blight_visible IS NOT NULL)))[1] AS blight_visible,
            (array_agg(a.date ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.blight_visible IS NOT NULL)))[1] AS blight_visible_date,
            (array_agg(a.live_crown_ratio ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.live_crown_ratio IS NOT NULL)))[1] AS live_crown_ratio,
            (array_agg(a.date ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.live_crown_ratio IS NOT NULL)))[1] AS live_crown_ratio_date,
            (array_agg(a.diameter_in_inches ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.diameter_in_inches IS NOT NULL)))[1] AS diameter_in_inches,
            (array_agg(a.date ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.diameter_in_inches IS NOT NULL)))[1] AS diameter_in_inches_date,
            (array_agg(a.height_in_inches ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.height_in_inches IS NOT NULL)))[1] AS height_in_inches,
            (array_agg(a.date ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.height_in_inches IS NOT NULL)))[1] AS height_in_inches_date,
            (array_agg(a.nuts_present ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.nuts_present IS NOT NULL)))[1] AS nuts_present,
            (array_agg(a.date ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.nuts_present IS NOT NULL)))[1] AS nuts_present_date,
            (array_agg(a.last_years_nuts ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.last_years_nuts IS NOT NULL)))[1] AS last_years_nuts,
            (array_agg(a.date ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.last_years_nuts IS NOT NULL)))[1] AS last_years_nuts_date,
            (array_agg(a.catkins ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.catkins IS NOT NULL)))[1] AS catkins,
            (array_agg(a.date ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.catkins IS NOT NULL)))[1] AS catkins_date,
            (array_agg(a.blossoms ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.blossoms IS NOT NULL)))[1] AS blossoms,
            (array_agg(a.date ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.blossoms IS NOT NULL)))[1] AS blossoms_date,
            (array_agg(a.note ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.note IS NOT NULL)))[1] AS note,
            (array_agg(a.date ORDER BY a.date DESC, a.id DESC) FILTER (WHERE (a.note IS NOT NULL)))[1] AS note_date
           FROM public.cam_cc_tree_health_assessment a
          WHERE (a.cc_tree_id = t.cc_tree_id)) latest_values ON (true))
  ORDER BY t.id;


ALTER VIEW public.cam_cc_tree OWNER TO neondb_owner;

--
-- TOC entry 402 (class 1259 OID 1515565)
-- Name: cc_tree_photo; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.cc_tree_photo (
    id integer NOT NULL,
    epicollect_uuid text NOT NULL,
    epicollect_created_at date NOT NULL,
    epicollect_uploaded_at date NOT NULL,
    volunteer_id integer NOT NULL,
    date date NOT NULL,
    filename text NOT NULL,
    cc_tree_id integer NOT NULL,
    date_created date NOT NULL,
    date_updated date NOT NULL,
    note text
);
ALTER TABLE ONLY public.cc_tree_photo ALTER COLUMN id SET (pg_attver=1660762024);
ALTER TABLE ONLY public.cc_tree_photo ALTER COLUMN epicollect_uuid SET (pg_attver=1660762024);
ALTER TABLE ONLY public.cc_tree_photo ALTER COLUMN epicollect_created_at SET (pg_attver=1660762024);
ALTER TABLE ONLY public.cc_tree_photo ALTER COLUMN epicollect_uploaded_at SET (pg_attver=1660762024);
ALTER TABLE ONLY public.cc_tree_photo ALTER COLUMN volunteer_id SET (pg_attver=1660762024);
ALTER TABLE ONLY public.cc_tree_photo ALTER COLUMN date SET (pg_attver=1660762024);
ALTER TABLE ONLY public.cc_tree_photo ALTER COLUMN filename SET (pg_attver=1660762024);
ALTER TABLE ONLY public.cc_tree_photo ALTER COLUMN cc_tree_id SET (pg_attver=1660762024);
ALTER TABLE ONLY public.cc_tree_photo ALTER COLUMN date_created SET (pg_attver=1660762024);
ALTER TABLE ONLY public.cc_tree_photo ALTER COLUMN date_updated SET (pg_attver=1660762024);
ALTER TABLE ONLY public.cc_tree_photo ALTER COLUMN note SET (pg_attver=1660762024);


ALTER TABLE public.cc_tree_photo OWNER TO neondb_owner;

--
-- TOC entry 410 (class 1259 OID 1531909)
-- Name: cam_cc_tree_photo; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_cc_tree_photo AS
 SELECT p.id,
    t.cc_tree_id,
    t.tacf_tree_id,
    t.treesnap_tree_id,
    p.epicollect_uuid,
    p.epicollect_created_at,
    p.epicollect_uploaded_at,
    ((v.first_name || ' '::text) || v.last_name) AS volunteer,
    v.email AS volunteer_email,
    p.date,
    ('https://five.epicollect.net/api/internal/media/cam-chestnut-chasers?type=photo&format=entry_original&name='::text || p.filename) AS photo,
    p.note,
    p.date_created,
    p.date_updated
   FROM ((public.cc_tree_photo p
     LEFT JOIN public.cc_tree t ON ((t.id = p.cc_tree_id)))
     LEFT JOIN public.volunteer v ON ((v.id = p.volunteer_id)))
  ORDER BY t.id, p.date, p.id;


ALTER VIEW public.cam_cc_tree_photo OWNER TO neondb_owner;

--
-- TOC entry 229 (class 1259 OID 762973)
-- Name: hub; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.hub (
    id integer NOT NULL,
    name text NOT NULL,
    captain_id integer,
    lieutenant_id integer,
    date_created date NOT NULL,
    date_updated date NOT NULL,
    longitude double precision,
    latitude double precision
);


ALTER TABLE public.hub OWNER TO neondb_owner;

--
-- TOC entry 5476 (class 0 OID 0)
-- Dependencies: 229
-- Name: TABLE hub; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.hub IS 'Hub regions as defined by Eva Butler';


--
-- TOC entry 5477 (class 0 OID 0)
-- Dependencies: 229
-- Name: COLUMN hub.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.hub.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5478 (class 0 OID 0)
-- Dependencies: 229
-- Name: COLUMN hub.name; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.hub.name IS 'The Hub name';


--
-- TOC entry 5479 (class 0 OID 0)
-- Dependencies: 229
-- Name: COLUMN hub.captain_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.hub.captain_id IS 'The Hub captain';


--
-- TOC entry 5480 (class 0 OID 0)
-- Dependencies: 229
-- Name: COLUMN hub.lieutenant_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.hub.lieutenant_id IS 'The Hub lieutenant';


--
-- TOC entry 5481 (class 0 OID 0)
-- Dependencies: 229
-- Name: COLUMN hub.date_created; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.hub.date_created IS 'The date the record was created';


--
-- TOC entry 5482 (class 0 OID 0)
-- Dependencies: 229
-- Name: COLUMN hub.date_updated; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.hub.date_updated IS 'The date the record was most recently updated';


--
-- TOC entry 231 (class 1259 OID 762994)
-- Name: cam_hubs; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_hubs AS
 SELECT h.name AS hub,
    ((v.first_name || ' '::text) || v.last_name) AS captain,
    v.email AS captain_email,
    ((vv.first_name || ' '::text) || vv.last_name) AS lieutenant,
    vv.email AS lieutenant_email,
    h.date_created,
    h.date_updated
   FROM ((public.hub h
     LEFT JOIN public.volunteer v ON ((h.captain_id = v.id)))
     LEFT JOIN public.volunteer vv ON ((h.lieutenant_id = vv.id)))
  ORDER BY h.name;


ALTER VIEW public.cam_hubs OWNER TO neondb_owner;

--
-- TOC entry 5483 (class 0 OID 0)
-- Dependencies: 231
-- Name: VIEW cam_hubs; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_hubs IS 'Hub regions as defined by Eva Butler';


--
-- TOC entry 232 (class 1259 OID 762999)
-- Name: organization; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.organization (
    id integer NOT NULL,
    code text NOT NULL,
    name text NOT NULL,
    volunteer_id integer NOT NULL,
    date_created date NOT NULL,
    date_updated date NOT NULL
);


ALTER TABLE public.organization OWNER TO neondb_owner;

--
-- TOC entry 5484 (class 0 OID 0)
-- Dependencies: 232
-- Name: TABLE organization; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.organization IS 'Cam Organizations';


--
-- TOC entry 5485 (class 0 OID 0)
-- Dependencies: 232
-- Name: COLUMN organization.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.organization.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5486 (class 0 OID 0)
-- Dependencies: 232
-- Name: COLUMN organization.code; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.organization.code IS 'The Cam Org short code';


--
-- TOC entry 5487 (class 0 OID 0)
-- Dependencies: 232
-- Name: COLUMN organization.name; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.organization.name IS 'The CAM Org name';


--
-- TOC entry 5488 (class 0 OID 0)
-- Dependencies: 232
-- Name: COLUMN organization.volunteer_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.organization.volunteer_id IS 'The CAM Org contact person';


--
-- TOC entry 5489 (class 0 OID 0)
-- Dependencies: 232
-- Name: COLUMN organization.date_created; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.organization.date_created IS 'The date the record was created';


--
-- TOC entry 5490 (class 0 OID 0)
-- Dependencies: 232
-- Name: COLUMN organization.date_updated; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.organization.date_updated IS 'The date the record was most recently updated';


--
-- TOC entry 233 (class 1259 OID 763010)
-- Name: cam_organizations; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_organizations AS
 SELECT o.code AS org_code,
    o.name AS organization,
    ((v.first_name || ' '::text) || v.last_name) AS contact,
    o.date_created,
    o.date_updated
   FROM (public.organization o
     LEFT JOIN public.volunteer v ON ((o.volunteer_id = v.id)))
  ORDER BY o.name;


ALTER VIEW public.cam_organizations OWNER TO neondb_owner;

--
-- TOC entry 5491 (class 0 OID 0)
-- Dependencies: 233
-- Name: VIEW cam_organizations; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_organizations IS 'Cam Organizations';


--
-- TOC entry 234 (class 1259 OID 763014)
-- Name: site; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.site (
    id integer NOT NULL,
    name text NOT NULL,
    organization_id integer NOT NULL,
    town_id integer,
    location text,
    location_note text,
    volunteer_id integer,
    date_created date NOT NULL,
    date_updated date NOT NULL,
    url text,
    primary_caretaker_id integer,
    secondary_caretaker_id integer
);


ALTER TABLE public.site OWNER TO neondb_owner;

--
-- TOC entry 5492 (class 0 OID 0)
-- Dependencies: 234
-- Name: TABLE site; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.site IS 'Sites where trees are planted';


--
-- TOC entry 5493 (class 0 OID 0)
-- Dependencies: 234
-- Name: COLUMN site.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.site.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5494 (class 0 OID 0)
-- Dependencies: 234
-- Name: COLUMN site.name; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.site.name IS 'The Site name';


--
-- TOC entry 5495 (class 0 OID 0)
-- Dependencies: 234
-- Name: COLUMN site.organization_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.site.organization_id IS 'The CAM Org short code';


--
-- TOC entry 5496 (class 0 OID 0)
-- Dependencies: 234
-- Name: COLUMN site.town_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.site.town_id IS 'The town in which the site resides';


--
-- TOC entry 5497 (class 0 OID 0)
-- Dependencies: 234
-- Name: COLUMN site.location; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.site.location IS 'The address (if sensible) of the site';


--
-- TOC entry 5498 (class 0 OID 0)
-- Dependencies: 234
-- Name: COLUMN site.location_note; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.site.location_note IS 'Info useful to help locate the site';


--
-- TOC entry 5499 (class 0 OID 0)
-- Dependencies: 234
-- Name: COLUMN site.volunteer_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.site.volunteer_id IS 'The site contact person';


--
-- TOC entry 5500 (class 0 OID 0)
-- Dependencies: 234
-- Name: COLUMN site.date_created; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.site.date_created IS 'The date the record was created';


--
-- TOC entry 5501 (class 0 OID 0)
-- Dependencies: 234
-- Name: COLUMN site.date_updated; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.site.date_updated IS 'The date this record was most recently updated';


--
-- TOC entry 5502 (class 0 OID 0)
-- Dependencies: 234
-- Name: COLUMN site.url; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.site.url IS 'The URL of the site (if there is one)';


--
-- TOC entry 5503 (class 0 OID 0)
-- Dependencies: 234
-- Name: COLUMN site.primary_caretaker_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.site.primary_caretaker_id IS 'The primary volunteer who has accepted responsibility for monitoring and maintaining all the trees at a given site';


--
-- TOC entry 5504 (class 0 OID 0)
-- Dependencies: 234
-- Name: COLUMN site.secondary_caretaker_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.site.secondary_caretaker_id IS 'The secondary volunteer who has accepted responsibility for monitoring and maintaining all the trees at a given site';


--
-- TOC entry 236 (class 1259 OID 763033)
-- Name: tree; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.tree (
    id integer NOT NULL,
    epicollect_record_type_id integer NOT NULL,
    site_id integer NOT NULL,
    tag_id text NOT NULL,
    date date NOT NULL,
    volunteer_id integer NOT NULL,
    primary_caretaker_id integer,
    secondary_caretaker_id integer,
    longitude double precision,
    latitude double precision,
    geog public.geography(Point,4326) GENERATED ALWAYS AS ((public.st_setsrid(public.st_makepoint(longitude, latitude), 4326))::public.geography) STORED,
    gps_locked boolean DEFAULT false NOT NULL,
    form_id integer,
    planting_method_id integer,
    wire_fence boolean,
    tag_info text,
    classification text,
    note text,
    date_created date NOT NULL,
    date_updated date NOT NULL,
    elevation_in_feet double precision,
    access_path_id integer,
    access_level_id integer,
    access_method_id integer,
    access_note text,
    mother_tree_id integer,
    mother_tree_other text,
    father_tree_id integer,
    father_tree_other text,
    parent_tree_note text
);


ALTER TABLE public.tree OWNER TO neondb_owner;

--
-- TOC entry 5505 (class 0 OID 0)
-- Dependencies: 236
-- Name: TABLE tree; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.tree IS 'CAM planted trees or Wild trees under observation';


--
-- TOC entry 5506 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5507 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.epicollect_record_type_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.epicollect_record_type_id IS 'The EpiCollect record_type (pathway through the app) used to collect the data';


--
-- TOC entry 5508 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.site_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.site_id IS 'The site at which the tree was planted';


--
-- TOC entry 5509 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.tag_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.tag_id IS 'The tree''s tag id. Old style is a three digit number with leading zeroes. New style as of 2027 is three letters, followed by a hyphen, followed by a four digit number with leading zeroes';


--
-- TOC entry 5510 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.date; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.date IS 'The date the tree was planted OR for Wild trees the date the tree was observed';


--
-- TOC entry 5511 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.volunteer_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.volunteer_id IS 'The volunteer who planted the tree OR for Wild trees the volunteer who observed the tree';


--
-- TOC entry 5512 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.primary_caretaker_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.primary_caretaker_id IS 'The primary caretaker of the tree. Responsible for watering, etc.';


--
-- TOC entry 5513 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.secondary_caretaker_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.secondary_caretaker_id IS 'The secondary caretaker of the tree. Responsible for watering, etc.';


--
-- TOC entry 5514 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.longitude; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.longitude IS 'The GPS longitude';


--
-- TOC entry 5515 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.latitude; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.latitude IS 'The GPS latitude';


--
-- TOC entry 5516 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.geog; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.geog IS 'An ArcGIS POINT value used to plot the tree on a map';


--
-- TOC entry 5517 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.gps_locked; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.gps_locked IS '''true'' means our Python scripts should NOT be allowed to update the Longitude and Latitude values';


--
-- TOC entry 5518 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.form_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.form_id IS 'The tree form';


--
-- TOC entry 5519 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.planting_method_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.planting_method_id IS 'The method used to plant the tree';


--
-- TOC entry 5520 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.wire_fence; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.wire_fence IS 'Was a wire fence placed around the tree when it was planted?';


--
-- TOC entry 5521 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.tag_info; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.tag_info IS 'Additional info on the Mother and Father trees';


--
-- TOC entry 5522 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.classification; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.classification IS 'The botanical categorization of the tree';


--
-- TOC entry 5523 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.note; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.note IS 'Any notes provided by the volunteer when PLANTING or OBSERVING the tree';


--
-- TOC entry 5524 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.date_created; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.date_created IS 'The date the record was created';


--
-- TOC entry 5525 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.date_updated; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.date_updated IS 'The date the record was most recently updated';


--
-- TOC entry 5526 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.elevation_in_feet; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.elevation_in_feet IS 'The elevation of the tree';


--
-- TOC entry 5527 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.access_path_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.access_path_id IS 'What kind of road, trail, etc is used to access the tree';


--
-- TOC entry 5528 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.access_level_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.access_level_id IS 'How easy is it to access the tree';


--
-- TOC entry 5529 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.access_method_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.access_method_id IS 'What method of access is necessary to pollinate or harvest the tree';


--
-- TOC entry 5530 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.access_note; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.access_note IS 'Comments regarding tree accessibility';


--
-- TOC entry 5531 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.mother_tree_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.mother_tree_id IS 'Mother tree';


--
-- TOC entry 5532 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.mother_tree_other; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.mother_tree_other IS 'Mother tree recorded during planting when the mother tree is not in the current tree_parent_type list';


--
-- TOC entry 5533 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.father_tree_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.father_tree_id IS 'Father tree';


--
-- TOC entry 5534 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.father_tree_other; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.father_tree_other IS 'Father tree recorded during planting when the father tree is not in the current tree_parent_type list';


--
-- TOC entry 5535 (class 0 OID 0)
-- Dependencies: 236
-- Name: COLUMN tree.parent_tree_note; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree.parent_tree_note IS 'Additional Mother/Father tree info provided when the tree was planted';


--
-- TOC entry 237 (class 1259 OID 763049)
-- Name: cam_sites; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_sites AS
 SELECT first_tree.geog AS gis_map_view,
    s.name AS site,
    o.code AS org_code,
    o.name AS organization,
    t.name AS town,
    s.location AS site_location,
    s.location_note,
    s.url AS site_url,
    ((v1.first_name || ' '::text) || v1.last_name) AS contact,
    v1.email AS contact_email,
    ((v2.first_name || ' '::text) || v2.last_name) AS primary_caretaker,
    v2.email AS primary_caretaker_email,
    ((v3.first_name || ' '::text) || v3.last_name) AS secondary_caretaker,
    v3.email AS secondary_caretaker_email,
    s.date_created,
    s.date_updated
   FROM ((((((public.site s
     LEFT JOIN public.organization o ON ((s.organization_id = o.id)))
     LEFT JOIN public.town t ON ((s.town_id = t.id)))
     LEFT JOIN public.volunteer v1 ON ((s.volunteer_id = v1.id)))
     LEFT JOIN public.volunteer v2 ON ((s.primary_caretaker_id = v2.id)))
     LEFT JOIN public.volunteer v3 ON ((s.secondary_caretaker_id = v3.id)))
     LEFT JOIN LATERAL ( SELECT tr.geog
           FROM public.tree tr
          WHERE ((tr.site_id = s.id) AND (tr.geog IS NOT NULL) AND (lower(s.name) <> 'wild tree known to tacf'::text) AND (lower(s.name) <> 'wild tree unknown to tacf'::text))
          ORDER BY tr.tag_id
         LIMIT 1) first_tree ON (true))
  ORDER BY o.code, s.name;


ALTER VIEW public.cam_sites OWNER TO neondb_owner;

--
-- TOC entry 5536 (class 0 OID 0)
-- Dependencies: 237
-- Name: VIEW cam_sites; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_sites IS 'Sites where trees are planted';


--
-- TOC entry 238 (class 1259 OID 763054)
-- Name: site_hub; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.site_hub (
    id integer NOT NULL,
    site_id integer NOT NULL,
    hub_id integer NOT NULL
);


ALTER TABLE public.site_hub OWNER TO neondb_owner;

--
-- TOC entry 5537 (class 0 OID 0)
-- Dependencies: 238
-- Name: TABLE site_hub; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.site_hub IS 'Sites contained in each hub';


--
-- TOC entry 5538 (class 0 OID 0)
-- Dependencies: 238
-- Name: COLUMN site_hub.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.site_hub.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5539 (class 0 OID 0)
-- Dependencies: 238
-- Name: COLUMN site_hub.site_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.site_hub.site_id IS 'The Site';


--
-- TOC entry 5540 (class 0 OID 0)
-- Dependencies: 238
-- Name: COLUMN site_hub.hub_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.site_hub.hub_id IS 'The Hub';


--
-- TOC entry 239 (class 1259 OID 763060)
-- Name: cam_sites_hubs; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_sites_hubs AS
 SELECT s.name AS site,
    h.name AS hub
   FROM ((public.site_hub sh
     LEFT JOIN public.site s ON ((sh.site_id = s.id)))
     LEFT JOIN public.hub h ON ((sh.hub_id = h.id)))
  ORDER BY h.name, s.name;


ALTER VIEW public.cam_sites_hubs OWNER TO neondb_owner;

--
-- TOC entry 5541 (class 0 OID 0)
-- Dependencies: 239
-- Name: VIEW cam_sites_hubs; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_sites_hubs IS 'Sites contained in each hub';


--
-- TOC entry 241 (class 1259 OID 763073)
-- Name: cam_towns_with_state_name; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_towns_with_state_name AS
 SELECT t.state_code AS state,
    t.name AS town,
    s.name AS state_name
   FROM (public.town t
     LEFT JOIN public.state s ON (((t.state_code)::text = (s.code)::text)))
  ORDER BY s.name, t.name;


ALTER VIEW public.cam_towns_with_state_name OWNER TO neondb_owner;

--
-- TOC entry 5542 (class 0 OID 0)
-- Dependencies: 241
-- Name: VIEW cam_towns_with_state_name; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_towns_with_state_name IS 'All towns in Maine with a few towns from other states';


--
-- TOC entry 242 (class 1259 OID 763077)
-- Name: epicollect_record_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.epicollect_record_type (
    id integer NOT NULL,
    record_type text NOT NULL
);


ALTER TABLE public.epicollect_record_type OWNER TO neondb_owner;

--
-- TOC entry 5543 (class 0 OID 0)
-- Dependencies: 242
-- Name: TABLE epicollect_record_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.epicollect_record_type IS 'Lookup Table (EpiCollect) - EpiCollect record types (path the volunteer takes trhough the iPhone app)';


--
-- TOC entry 5544 (class 0 OID 0)
-- Dependencies: 242
-- Name: COLUMN epicollect_record_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.epicollect_record_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5545 (class 0 OID 0)
-- Dependencies: 242
-- Name: COLUMN epicollect_record_type.record_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.epicollect_record_type.record_type IS 'EpiCollect record types (path the volunteer takes trhough the iPhone appapp)';


--
-- TOC entry 243 (class 1259 OID 763084)
-- Name: tree_care_action; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.tree_care_action (
    id integer NOT NULL,
    epicollect_record_type_id integer NOT NULL,
    date date NOT NULL,
    volunteer_id integer NOT NULL,
    care_action_id integer NOT NULL,
    date_created date NOT NULL,
    date_updated date NOT NULL,
    note text,
    tree_id integer NOT NULL
);


ALTER TABLE public.tree_care_action OWNER TO neondb_owner;

--
-- TOC entry 5546 (class 0 OID 0)
-- Dependencies: 243
-- Name: TABLE tree_care_action; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.tree_care_action IS 'Care actions performed on trees';


--
-- TOC entry 5547 (class 0 OID 0)
-- Dependencies: 243
-- Name: COLUMN tree_care_action.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_care_action.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5548 (class 0 OID 0)
-- Dependencies: 243
-- Name: COLUMN tree_care_action.epicollect_record_type_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_care_action.epicollect_record_type_id IS 'The EpiCollect record_type (pathway through the app) used to collect the data';


--
-- TOC entry 5549 (class 0 OID 0)
-- Dependencies: 243
-- Name: COLUMN tree_care_action.date; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_care_action.date IS 'The date the care action was performed';


--
-- TOC entry 5550 (class 0 OID 0)
-- Dependencies: 243
-- Name: COLUMN tree_care_action.volunteer_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_care_action.volunteer_id IS 'The volunteer who performed the care action';


--
-- TOC entry 5551 (class 0 OID 0)
-- Dependencies: 243
-- Name: COLUMN tree_care_action.care_action_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_care_action.care_action_id IS 'The care action performed';


--
-- TOC entry 5552 (class 0 OID 0)
-- Dependencies: 243
-- Name: COLUMN tree_care_action.date_created; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_care_action.date_created IS 'The date the record was created';


--
-- TOC entry 5553 (class 0 OID 0)
-- Dependencies: 243
-- Name: COLUMN tree_care_action.date_updated; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_care_action.date_updated IS 'The date the record was most recently updated';


--
-- TOC entry 5554 (class 0 OID 0)
-- Dependencies: 243
-- Name: COLUMN tree_care_action.note; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_care_action.note IS 'Any notes provided by the volunteer when performing the care action';


--
-- TOC entry 5555 (class 0 OID 0)
-- Dependencies: 243
-- Name: COLUMN tree_care_action.tree_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_care_action.tree_id IS 'The tree on which the care action was performed';


--
-- TOC entry 244 (class 1259 OID 763097)
-- Name: tree_care_action_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.tree_care_action_type (
    id integer NOT NULL,
    care_action text NOT NULL
);


ALTER TABLE public.tree_care_action_type OWNER TO neondb_owner;

--
-- TOC entry 5556 (class 0 OID 0)
-- Dependencies: 244
-- Name: TABLE tree_care_action_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.tree_care_action_type IS 'Lookup Table (tree) - Care actions';


--
-- TOC entry 5557 (class 0 OID 0)
-- Dependencies: 244
-- Name: COLUMN tree_care_action_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_care_action_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5558 (class 0 OID 0)
-- Dependencies: 244
-- Name: COLUMN tree_care_action_type.care_action; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_care_action_type.care_action IS 'The care action performed';


--
-- TOC entry 339 (class 1259 OID 1327140)
-- Name: cam_tree_care_action; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_tree_care_action AS
 SELECT ((v.first_name || ' '::text) || v.last_name) AS volunteer,
    e.record_type,
    s.name AS site,
    t.tag_id,
    tca.date,
    v.email AS volunteer_email,
    tcat.care_action,
    tca.date_created,
    tca.date_updated,
    tca.note,
    tca.tree_id
   FROM (((((public.tree_care_action tca
     LEFT JOIN public.epicollect_record_type e ON ((tca.epicollect_record_type_id = e.id)))
     LEFT JOIN public.tree t ON ((tca.tree_id = t.id)))
     LEFT JOIN public.site s ON ((t.site_id = s.id)))
     LEFT JOIN public.volunteer v ON ((tca.volunteer_id = v.id)))
     LEFT JOIN public.tree_care_action_type tcat ON ((tca.care_action_id = tcat.id)))
  ORDER BY s.name, t.tag_id, tca.date, tcat.care_action;


ALTER VIEW public.cam_tree_care_action OWNER TO neondb_owner;

--
-- TOC entry 5559 (class 0 OID 0)
-- Dependencies: 339
-- Name: VIEW cam_tree_care_action; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_tree_care_action IS 'Care actions performed on trees';


--
-- TOC entry 245 (class 1259 OID 763109)
-- Name: tree_health_assessment; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.tree_health_assessment (
    id integer CONSTRAINT tree_health_assesment_id_not_null NOT NULL,
    epicollect_record_type_id integer CONSTRAINT tree_health_assesment_epicollect_record_type_id_not_null NOT NULL,
    date date CONSTRAINT tree_health_assesment_date_not_null NOT NULL,
    volunteer_id integer CONSTRAINT tree_health_assesment_volunteer_id_not_null NOT NULL,
    health_id integer,
    height_in_inches numeric(6,2),
    diameter_in_inches numeric(6,2),
    blight boolean,
    stump_sprouting boolean,
    catkins boolean,
    blossoms boolean,
    nuts_id integer,
    note text,
    date_created date NOT NULL,
    date_updated date NOT NULL,
    tree_id integer NOT NULL
);


ALTER TABLE public.tree_health_assessment OWNER TO neondb_owner;

--
-- TOC entry 5560 (class 0 OID 0)
-- Dependencies: 245
-- Name: TABLE tree_health_assessment; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.tree_health_assessment IS 'Tree measurements and observations to access the health of the tree';


--
-- TOC entry 5561 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN tree_health_assessment.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_assessment.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5562 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN tree_health_assessment.epicollect_record_type_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_assessment.epicollect_record_type_id IS 'The EpiCollect record_type (pathway through the app) used to collect the data';


--
-- TOC entry 5563 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN tree_health_assessment.date; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_assessment.date IS 'The date the health assessment was taken';


--
-- TOC entry 5564 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN tree_health_assessment.volunteer_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_assessment.volunteer_id IS 'The volunteer who performed the health assessment';


--
-- TOC entry 5565 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN tree_health_assessment.health_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_assessment.health_id IS 'The health of the tree';


--
-- TOC entry 5566 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN tree_health_assessment.height_in_inches; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_assessment.height_in_inches IS 'The height of the tree';


--
-- TOC entry 5567 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN tree_health_assessment.diameter_in_inches; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_assessment.diameter_in_inches IS 'The diameter of the tree';


--
-- TOC entry 5568 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN tree_health_assessment.blight; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_assessment.blight IS 'Does the tree have blight?';


--
-- TOC entry 5569 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN tree_health_assessment.stump_sprouting; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_assessment.stump_sprouting IS 'Is there any stump sprouting?';


--
-- TOC entry 5570 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN tree_health_assessment.catkins; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_assessment.catkins IS 'Does the tree have catkins?';


--
-- TOC entry 5571 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN tree_health_assessment.blossoms; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_assessment.blossoms IS 'Does the tree have blossoms?';


--
-- TOC entry 5572 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN tree_health_assessment.nuts_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_assessment.nuts_id IS 'Are there Nuts (Burrs) Present?';


--
-- TOC entry 5573 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN tree_health_assessment.note; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_assessment.note IS 'Any notes provided by the volunteer when performing the tree health assessment';


--
-- TOC entry 5574 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN tree_health_assessment.date_created; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_assessment.date_created IS 'The date the record was created';


--
-- TOC entry 5575 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN tree_health_assessment.date_updated; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_assessment.date_updated IS 'The date the record was most recently updated';


--
-- TOC entry 5576 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN tree_health_assessment.tree_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_assessment.tree_id IS 'The tree for which the health assessment was taken';


--
-- TOC entry 246 (class 1259 OID 763127)
-- Name: tree_health_nuts_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.tree_health_nuts_type (
    id integer NOT NULL,
    nuts text NOT NULL
);


ALTER TABLE public.tree_health_nuts_type OWNER TO neondb_owner;

--
-- TOC entry 5577 (class 0 OID 0)
-- Dependencies: 246
-- Name: TABLE tree_health_nuts_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.tree_health_nuts_type IS 'Lookup Table (tree) - Nut quantity produced by the tree';


--
-- TOC entry 5578 (class 0 OID 0)
-- Dependencies: 246
-- Name: COLUMN tree_health_nuts_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_nuts_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5579 (class 0 OID 0)
-- Dependencies: 246
-- Name: COLUMN tree_health_nuts_type.nuts; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_nuts_type.nuts IS 'nut quantity';


--
-- TOC entry 247 (class 1259 OID 763134)
-- Name: tree_health_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.tree_health_type (
    id integer NOT NULL,
    health text NOT NULL
);


ALTER TABLE public.tree_health_type OWNER TO neondb_owner;

--
-- TOC entry 5580 (class 0 OID 0)
-- Dependencies: 247
-- Name: TABLE tree_health_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.tree_health_type IS 'Lookup Table (tree) - Tree health';


--
-- TOC entry 5581 (class 0 OID 0)
-- Dependencies: 247
-- Name: COLUMN tree_health_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5582 (class 0 OID 0)
-- Dependencies: 247
-- Name: COLUMN tree_health_type.health; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_health_type.health IS 'The tree health';


--
-- TOC entry 340 (class 1259 OID 1327145)
-- Name: cam_tree_health_assessment; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_tree_health_assessment AS
 SELECT ((v.first_name || ' '::text) || v.last_name) AS volunteer,
    v.email AS volunteer_email,
    e.record_type,
    s.name AS site,
    t.tag_id,
    h.date,
    tht.health,
    h.height_in_inches,
    h.diameter_in_inches,
    h.blight,
    h.stump_sprouting,
    h.catkins,
    h.blossoms,
    n.nuts,
    h.note,
    h.date_created,
    h.date_updated
   FROM ((((((public.tree_health_assessment h
     LEFT JOIN public.epicollect_record_type e ON ((h.epicollect_record_type_id = e.id)))
     LEFT JOIN public.tree t ON ((h.tree_id = t.id)))
     LEFT JOIN public.site s ON ((t.site_id = s.id)))
     LEFT JOIN public.volunteer v ON ((h.volunteer_id = v.id)))
     LEFT JOIN public.tree_health_type tht ON ((h.health_id = tht.id)))
     LEFT JOIN public.tree_health_nuts_type n ON ((h.nuts_id = n.id)))
  ORDER BY s.name, t.tag_id, h.date;


ALTER VIEW public.cam_tree_health_assessment OWNER TO neondb_owner;

--
-- TOC entry 5583 (class 0 OID 0)
-- Dependencies: 340
-- Name: VIEW cam_tree_health_assessment; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_tree_health_assessment IS 'Tree size and health measurements';


--
-- TOC entry 332 (class 1259 OID 1327104)
-- Name: cam_tree_latest_fertilize; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_tree_latest_fertilize AS
 WITH latest_fertilize_date AS (
         SELECT s.name AS site,
            t.tag_id,
            max(tca.date) AS latest_date
           FROM (((public.tree_care_action tca
             JOIN public.tree t ON ((tca.tree_id = t.id)))
             JOIN public.site s ON ((t.site_id = s.id)))
             JOIN public.tree_care_action_type tcat ON ((tca.care_action_id = tcat.id)))
          WHERE (tcat.care_action = 'fertilize'::text)
          GROUP BY s.name, t.tag_id
        )
 SELECT site,
    tag_id,
    latest_date AS latest_fertilize_date
   FROM latest_fertilize_date
  ORDER BY site, tag_id;


ALTER VIEW public.cam_tree_latest_fertilize OWNER TO neondb_owner;

--
-- TOC entry 5584 (class 0 OID 0)
-- Dependencies: 332
-- Name: VIEW cam_tree_latest_fertilize; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_tree_latest_fertilize IS 'Show most recent date trees have been fertilized';


--
-- TOC entry 333 (class 1259 OID 1327110)
-- Name: cam_tree_latest_health; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_tree_latest_health AS
 WITH ranked_assessments AS (
         SELECT tree_health_assessment.tree_id,
            tree_health_assessment.date,
            tree_health_assessment.health_id,
            row_number() OVER (PARTITION BY tree_health_assessment.tree_id ORDER BY tree_health_assessment.date DESC, tree_health_assessment.id DESC) AS rn
           FROM public.tree_health_assessment
          WHERE (tree_health_assessment.health_id IS NOT NULL)
        )
 SELECT s.name AS site,
    t.tag_id,
    ra.date AS latest_health_date,
    tht.health AS latest_health
   FROM (((public.tree t
     JOIN public.site s ON ((t.site_id = s.id)))
     JOIN ranked_assessments ra ON ((t.id = ra.tree_id)))
     JOIN public.tree_health_type tht ON ((ra.health_id = tht.id)))
  WHERE (ra.rn = 1)
  ORDER BY s.name, t.tag_id;


ALTER VIEW public.cam_tree_latest_health OWNER TO neondb_owner;

--
-- TOC entry 5585 (class 0 OID 0)
-- Dependencies: 333
-- Name: VIEW cam_tree_latest_health; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_tree_latest_health IS 'Show latest tree_health';


--
-- TOC entry 334 (class 1259 OID 1327115)
-- Name: cam_tree_latest_height; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_tree_latest_height AS
 WITH ranked_assessments AS (
         SELECT tree_health_assessment.tree_id,
            tree_health_assessment.date,
            tree_health_assessment.height_in_inches,
            row_number() OVER (PARTITION BY tree_health_assessment.tree_id ORDER BY tree_health_assessment.date DESC, tree_health_assessment.id DESC) AS rn
           FROM public.tree_health_assessment
          WHERE (tree_health_assessment.height_in_inches IS NOT NULL)
        )
 SELECT s.name AS site,
    t.tag_id,
    ra.height_in_inches AS latest_height_in_inches,
    ra.date AS latest_height_date
   FROM ((public.tree t
     JOIN public.site s ON ((t.site_id = s.id)))
     JOIN ranked_assessments ra ON ((t.id = ra.tree_id)))
  WHERE (ra.rn = 1)
  ORDER BY s.name, t.tag_id;


ALTER VIEW public.cam_tree_latest_height OWNER TO neondb_owner;

--
-- TOC entry 5586 (class 0 OID 0)
-- Dependencies: 334
-- Name: VIEW cam_tree_latest_height; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_tree_latest_height IS 'Show latest tree_height';


--
-- TOC entry 335 (class 1259 OID 1327120)
-- Name: cam_tree_latest_nuts; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_tree_latest_nuts AS
 WITH ranked_assessments AS (
         SELECT tree_health_assessment.tree_id,
            tree_health_assessment.date,
            tree_health_assessment.nuts_id,
            row_number() OVER (PARTITION BY tree_health_assessment.tree_id ORDER BY tree_health_assessment.date DESC, tree_health_assessment.id DESC) AS rn
           FROM public.tree_health_assessment
          WHERE (tree_health_assessment.nuts_id IS NOT NULL)
        )
 SELECT s.name AS site,
    t.tag_id,
    ra.date AS latest_nuts_date,
    thnt.nuts AS latest_nuts
   FROM (((public.tree t
     JOIN public.site s ON ((t.site_id = s.id)))
     JOIN ranked_assessments ra ON ((t.id = ra.tree_id)))
     JOIN public.tree_health_nuts_type thnt ON ((ra.nuts_id = thnt.id)))
  WHERE (ra.rn = 1)
  ORDER BY s.name, t.tag_id;


ALTER VIEW public.cam_tree_latest_nuts OWNER TO neondb_owner;

--
-- TOC entry 5587 (class 0 OID 0)
-- Dependencies: 335
-- Name: VIEW cam_tree_latest_nuts; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_tree_latest_nuts IS 'Show latest tree_nuts';


--
-- TOC entry 336 (class 1259 OID 1327125)
-- Name: cam_tree_latest_water; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_tree_latest_water AS
 WITH latest_water_date AS (
         SELECT s.name AS site,
            t.tag_id,
            max(tca.date) AS latest_date
           FROM (((public.tree_care_action tca
             JOIN public.tree t ON ((tca.tree_id = t.id)))
             JOIN public.site s ON ((t.site_id = s.id)))
             JOIN public.tree_care_action_type tcat ON ((tca.care_action_id = tcat.id)))
          WHERE (tcat.care_action = 'water'::text)
          GROUP BY s.name, t.tag_id
        )
 SELECT site,
    tag_id,
    latest_date AS latest_water_date
   FROM latest_water_date
  ORDER BY site, tag_id;


ALTER VIEW public.cam_tree_latest_water OWNER TO neondb_owner;

--
-- TOC entry 5588 (class 0 OID 0)
-- Dependencies: 336
-- Name: VIEW cam_tree_latest_water; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_tree_latest_water IS 'Show most recent date trees have been watered';


--
-- TOC entry 248 (class 1259 OID 763156)
-- Name: tree_photo; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.tree_photo (
    id integer NOT NULL,
    epicollect_record_type_id integer NOT NULL,
    date date NOT NULL,
    volunteer_id integer NOT NULL,
    tag_photo boolean,
    filename text NOT NULL,
    date_created date NOT NULL,
    date_updated date NOT NULL,
    tree_id integer NOT NULL
);


ALTER TABLE public.tree_photo OWNER TO neondb_owner;

--
-- TOC entry 5589 (class 0 OID 0)
-- Dependencies: 248
-- Name: TABLE tree_photo; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.tree_photo IS 'Photos of the trees. The actual photos are stored in EpiCollect. We compute the URL necessary to view the tree. NOTE: You MUST BE LOGGED INTO EpiCOllect to view the photos.';


--
-- TOC entry 5590 (class 0 OID 0)
-- Dependencies: 248
-- Name: COLUMN tree_photo.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_photo.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5591 (class 0 OID 0)
-- Dependencies: 248
-- Name: COLUMN tree_photo.epicollect_record_type_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_photo.epicollect_record_type_id IS 'The EpiCollect record_type (pathway through the app) used to collect the data';


--
-- TOC entry 5592 (class 0 OID 0)
-- Dependencies: 248
-- Name: COLUMN tree_photo.date; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_photo.date IS 'The date the tree photo was taken';


--
-- TOC entry 5593 (class 0 OID 0)
-- Dependencies: 248
-- Name: COLUMN tree_photo.volunteer_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_photo.volunteer_id IS 'The volunteer who took the tree photo';


--
-- TOC entry 5594 (class 0 OID 0)
-- Dependencies: 248
-- Name: COLUMN tree_photo.tag_photo; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_photo.tag_photo IS 'Is the photo a picture of the tree tag?';


--
-- TOC entry 5595 (class 0 OID 0)
-- Dependencies: 248
-- Name: COLUMN tree_photo.filename; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_photo.filename IS 'The EpiCollect filename to access the photo';


--
-- TOC entry 5596 (class 0 OID 0)
-- Dependencies: 248
-- Name: COLUMN tree_photo.date_created; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_photo.date_created IS 'The date the record was created';


--
-- TOC entry 5597 (class 0 OID 0)
-- Dependencies: 248
-- Name: COLUMN tree_photo.date_updated; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_photo.date_updated IS 'The date the record was most recently updated';


--
-- TOC entry 5598 (class 0 OID 0)
-- Dependencies: 248
-- Name: COLUMN tree_photo.tree_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_photo.tree_id IS 'The tree of which the photo was taken';


--
-- TOC entry 343 (class 1259 OID 1327160)
-- Name: cam_tree_photos; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_tree_photos AS
 SELECT ((v.first_name || ' '::text) || v.last_name) AS volunteer,
    e.record_type,
    s.name AS site,
    t.tag_id,
    tp.date,
    tp.tag_photo,
    ('https://five.epicollect.net/api/internal/media/cam-tree-maintenance?type=photo&format=entry_original&name='::text || tp.filename) AS photo,
    ((('=HYPERLINK("'::text || 'https://five.epicollect.net/api/internal/media/cam-tree-maintenance?type=photo&format=entry_original&name='::text) || tp.filename) || '")'::text) AS excel_url,
    tp.date_created,
    tp.date_updated,
    tp.tree_id,
    t.access_note,
    t.note
   FROM ((((public.tree_photo tp
     LEFT JOIN public.epicollect_record_type e ON ((tp.epicollect_record_type_id = e.id)))
     LEFT JOIN public.tree t ON ((tp.tree_id = t.id)))
     LEFT JOIN public.site s ON ((t.site_id = s.id)))
     LEFT JOIN public.volunteer v ON ((tp.volunteer_id = v.id)))
  ORDER BY s.name, t.tag_id, tp.date;


ALTER VIEW public.cam_tree_photos OWNER TO neondb_owner;

--
-- TOC entry 5599 (class 0 OID 0)
-- Dependencies: 343
-- Name: VIEW cam_tree_photos; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_tree_photos IS 'Photos of the trees. The actual photos are stored in EpiCollect. We compute the URL necessary to view the tree. NOTE: You MUST BE LOGGED INTO EpiCOllect to view the photos.';


--
-- TOC entry 337 (class 1259 OID 1327130)
-- Name: cam_tree_photos_earliest_photos; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_tree_photos_earliest_photos AS
 WITH first_photo_date AS (
         SELECT tp_1.tree_id,
            min(tp_1.date) AS first_date
           FROM public.tree_photo tp_1
          WHERE (tp_1.tag_photo = false)
          GROUP BY tp_1.tree_id
        )
 SELECT ((v.first_name || ' '::text) || v.last_name) AS volunteer,
    v.email AS volunteer_email,
    s.name AS site,
    t.tag_id,
    tp.date,
    tp.tag_photo,
    ('https://five.epicollect.net/api/internal/media/cam-tree-maintenance?type=photo&format=entry_original&name='::text || tp.filename) AS photo,
    tp.date_created,
    tp.date_updated
   FROM ((((public.tree_photo tp
     JOIN first_photo_date fpd ON (((tp.tree_id = fpd.tree_id) AND (tp.date = fpd.first_date))))
     JOIN public.tree t ON ((tp.tree_id = t.id)))
     JOIN public.site s ON ((t.site_id = s.id)))
     JOIN public.volunteer v ON ((tp.volunteer_id = v.id)))
  WHERE (tp.tag_photo = false)
  ORDER BY s.name, t.tag_id;


ALTER VIEW public.cam_tree_photos_earliest_photos OWNER TO neondb_owner;

--
-- TOC entry 5600 (class 0 OID 0)
-- Dependencies: 337
-- Name: VIEW cam_tree_photos_earliest_photos; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_tree_photos_earliest_photos IS 'Show all photos from the first date on which a tree had any photos taken';


--
-- TOC entry 338 (class 1259 OID 1327135)
-- Name: cam_tree_photos_latest_photos; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_tree_photos_latest_photos AS
 WITH first_photo_date AS (
         SELECT tp_1.tree_id,
            max(tp_1.date) AS first_date
           FROM public.tree_photo tp_1
          WHERE (tp_1.tag_photo = false)
          GROUP BY tp_1.tree_id
        )
 SELECT ((v.first_name || ' '::text) || v.last_name) AS volunteer,
    v.email AS volunteer_email,
    s.name AS site,
    t.tag_id,
    tp.date,
    tp.tag_photo,
    ('https://five.epicollect.net/api/internal/media/cam-tree-maintenance?type=photo&format=entry_original&name='::text || tp.filename) AS photo,
    tp.date_created,
    tp.date_updated
   FROM ((((public.tree_photo tp
     JOIN first_photo_date fpd ON (((tp.tree_id = fpd.tree_id) AND (tp.date = fpd.first_date))))
     JOIN public.tree t ON ((tp.tree_id = t.id)))
     JOIN public.site s ON ((t.site_id = s.id)))
     JOIN public.volunteer v ON ((tp.volunteer_id = v.id)))
  WHERE (tp.tag_photo = false)
  ORDER BY s.name, t.tag_id;


ALTER VIEW public.cam_tree_photos_latest_photos OWNER TO neondb_owner;

--
-- TOC entry 5601 (class 0 OID 0)
-- Dependencies: 338
-- Name: VIEW cam_tree_photos_latest_photos; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_tree_photos_latest_photos IS 'Show all photos from the latest date on which a tree had any photos taken';


--
-- TOC entry 341 (class 1259 OID 1327150)
-- Name: cam_tree_photos_with_tags; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_tree_photos_with_tags AS
 SELECT ((v.first_name || ' '::text) || v.last_name) AS volunteer,
    e.record_type,
    s.name AS site,
    t.tag_id,
    tp.date,
    tp.tag_photo,
    ('https://five.epicollect.net/api/internal/media/cam-tree-maintenance?type=photo&format=entry_original&name='::text || tp.filename) AS photo,
    ((('=HYPERLINK("'::text || 'https://five.epicollect.net/api/internal/media/cam-tree-maintenance?type=photo&format=entry_original&name='::text) || tp.filename) || '")'::text) AS excel_url,
    tp.date_created,
    tp.date_updated,
    tp.tree_id,
    t.access_note,
    t.note
   FROM ((((public.tree_photo tp
     LEFT JOIN public.epicollect_record_type e ON ((tp.epicollect_record_type_id = e.id)))
     LEFT JOIN public.tree t ON ((tp.tree_id = t.id)))
     LEFT JOIN public.site s ON ((t.site_id = s.id)))
     LEFT JOIN public.volunteer v ON ((tp.volunteer_id = v.id)))
  WHERE (tp.tag_photo = true)
  ORDER BY s.name, t.tag_id, tp.date;


ALTER VIEW public.cam_tree_photos_with_tags OWNER TO neondb_owner;

--
-- TOC entry 5602 (class 0 OID 0)
-- Dependencies: 341
-- Name: VIEW cam_tree_photos_with_tags; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_tree_photos_with_tags IS 'Tree photos showing a closeup of the tree''s tag';


--
-- TOC entry 342 (class 1259 OID 1327155)
-- Name: cam_tree_photos_without_tags; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_tree_photos_without_tags AS
 SELECT ((v.first_name || ' '::text) || v.last_name) AS volunteer,
    e.record_type,
    s.name AS site,
    t.tag_id,
    tp.date,
    tp.tag_photo,
    ('https://five.epicollect.net/api/internal/media/cam-tree-maintenance?type=photo&format=entry_original&name='::text || tp.filename) AS photo,
    ((('=HYPERLINK("'::text || 'https://five.epicollect.net/api/internal/media/cam-tree-maintenance?type=photo&format=entry_original&name='::text) || tp.filename) || '")'::text) AS excel_url,
    tp.date_created,
    tp.date_updated,
    tp.tree_id,
    t.access_note,
    t.note
   FROM ((((public.tree_photo tp
     LEFT JOIN public.epicollect_record_type e ON ((tp.epicollect_record_type_id = e.id)))
     LEFT JOIN public.tree t ON ((tp.tree_id = t.id)))
     LEFT JOIN public.site s ON ((t.site_id = s.id)))
     LEFT JOIN public.volunteer v ON ((tp.volunteer_id = v.id)))
  WHERE (tp.tag_photo = false)
  ORDER BY s.name, t.tag_id, tp.date;


ALTER VIEW public.cam_tree_photos_without_tags OWNER TO neondb_owner;

--
-- TOC entry 5603 (class 0 OID 0)
-- Dependencies: 342
-- Name: VIEW cam_tree_photos_without_tags; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_tree_photos_without_tags IS 'Tree photos excluding photos of the tree''s tags';


--
-- TOC entry 253 (class 1259 OID 763220)
-- Name: tree_parent_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.tree_parent_type (
    id integer NOT NULL,
    parent text NOT NULL,
    note text
);


ALTER TABLE public.tree_parent_type OWNER TO neondb_owner;

--
-- TOC entry 5604 (class 0 OID 0)
-- Dependencies: 253
-- Name: TABLE tree_parent_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.tree_parent_type IS 'Lookup Table (tree) - Mother and Father Trees';


--
-- TOC entry 5605 (class 0 OID 0)
-- Dependencies: 253
-- Name: COLUMN tree_parent_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_parent_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5606 (class 0 OID 0)
-- Dependencies: 253
-- Name: COLUMN tree_parent_type.parent; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_parent_type.parent IS 'Mother and Father trees';


--
-- TOC entry 5607 (class 0 OID 0)
-- Dependencies: 253
-- Name: COLUMN tree_parent_type.note; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_parent_type.note IS 'Any notes about the tree. Perhaps the tree''s mother, or father, or location. Etc.';


--
-- TOC entry 362 (class 1259 OID 1351681)
-- Name: tree_tag; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.tree_tag (
    id integer CONSTRAINT tree_tag_id_not_null1 NOT NULL,
    tag_id text NOT NULL,
    date date NOT NULL,
    volunteer_id integer NOT NULL,
    mother_tree_id integer,
    mother_tree_other text,
    father_tree_id integer,
    father_tree_other text,
    parent_tree_note text,
    date_created date NOT NULL,
    date_updated date NOT NULL
);


ALTER TABLE public.tree_tag OWNER TO neondb_owner;

--
-- TOC entry 5608 (class 0 OID 0)
-- Dependencies: 362
-- Name: TABLE tree_tag; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.tree_tag IS 'Tree TAGs created by Tree Managers';


--
-- TOC entry 5609 (class 0 OID 0)
-- Dependencies: 362
-- Name: COLUMN tree_tag.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_tag.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5610 (class 0 OID 0)
-- Dependencies: 362
-- Name: COLUMN tree_tag.tag_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_tag.tag_id IS 'The tree''s tag id. Old style is a three digit number with leading zeroes. New style as of 2027 is three letters, followed by a hyphen, followed by a four digit number with leading zeroes';


--
-- TOC entry 5611 (class 0 OID 0)
-- Dependencies: 362
-- Name: COLUMN tree_tag.date; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_tag.date IS 'The date the TAG was created by the Tree Manager';


--
-- TOC entry 5612 (class 0 OID 0)
-- Dependencies: 362
-- Name: COLUMN tree_tag.volunteer_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_tag.volunteer_id IS 'The volunteer who created the TAG';


--
-- TOC entry 5613 (class 0 OID 0)
-- Dependencies: 362
-- Name: COLUMN tree_tag.mother_tree_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_tag.mother_tree_id IS 'Mother tree';


--
-- TOC entry 5614 (class 0 OID 0)
-- Dependencies: 362
-- Name: COLUMN tree_tag.mother_tree_other; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_tag.mother_tree_other IS 'Mother tree recorded during TAG creation when the mother tree is not in the current tree_parent_type list';


--
-- TOC entry 5615 (class 0 OID 0)
-- Dependencies: 362
-- Name: COLUMN tree_tag.father_tree_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_tag.father_tree_id IS 'Father tree';


--
-- TOC entry 5616 (class 0 OID 0)
-- Dependencies: 362
-- Name: COLUMN tree_tag.father_tree_other; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_tag.father_tree_other IS 'Father tree recorded during TAG creation when the father tree is not in the current tree_parent_type list';


--
-- TOC entry 5617 (class 0 OID 0)
-- Dependencies: 362
-- Name: COLUMN tree_tag.parent_tree_note; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_tag.parent_tree_note IS 'Additional Mother/Father tree info provided when the TAG was created';


--
-- TOC entry 5618 (class 0 OID 0)
-- Dependencies: 362
-- Name: COLUMN tree_tag.date_created; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_tag.date_created IS 'The date the record was created';


--
-- TOC entry 5619 (class 0 OID 0)
-- Dependencies: 362
-- Name: COLUMN tree_tag.date_updated; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_tag.date_updated IS 'The date the record was most recently updated';


--
-- TOC entry 363 (class 1259 OID 1392640)
-- Name: cam_tree_tags; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_tree_tags AS
 SELECT t.tag_id,
    ((v1.first_name || ' '::text) || v1.last_name) AS created_by,
    t.date AS date_tag_created,
    v1.email AS created_by_email,
    p1.parent AS mother_tree,
    t.mother_tree_other,
    p2.parent AS father_tree,
    t.father_tree_other,
    t.parent_tree_note,
    t.date_created,
    t.date_updated
   FROM (((public.tree_tag t
     LEFT JOIN public.tree_parent_type p1 ON ((t.mother_tree_id = p1.id)))
     LEFT JOIN public.tree_parent_type p2 ON ((t.father_tree_id = p2.id)))
     LEFT JOIN public.volunteer v1 ON ((t.volunteer_id = v1.id)))
  ORDER BY t.tag_id;


ALTER VIEW public.cam_tree_tags OWNER TO neondb_owner;

--
-- TOC entry 5620 (class 0 OID 0)
-- Dependencies: 363
-- Name: VIEW cam_tree_tags; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_tree_tags IS 'Public view of the Tree TAGs table';


--
-- TOC entry 249 (class 1259 OID 763192)
-- Name: tree_access_level_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.tree_access_level_type (
    id integer NOT NULL,
    access_level text NOT NULL
);


ALTER TABLE public.tree_access_level_type OWNER TO neondb_owner;

--
-- TOC entry 5621 (class 0 OID 0)
-- Dependencies: 249
-- Name: TABLE tree_access_level_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.tree_access_level_type IS 'Lookup Table (tree) - Ease of access for trees';


--
-- TOC entry 5622 (class 0 OID 0)
-- Dependencies: 249
-- Name: COLUMN tree_access_level_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_access_level_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5623 (class 0 OID 0)
-- Dependencies: 249
-- Name: COLUMN tree_access_level_type.access_level; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_access_level_type.access_level IS 'Ease of access';


--
-- TOC entry 250 (class 1259 OID 763199)
-- Name: tree_access_method_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.tree_access_method_type (
    id integer NOT NULL,
    access_method text NOT NULL
);


ALTER TABLE public.tree_access_method_type OWNER TO neondb_owner;

--
-- TOC entry 5624 (class 0 OID 0)
-- Dependencies: 250
-- Name: TABLE tree_access_method_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.tree_access_method_type IS 'Lookup Table (tree) - Access method to pollinate or harves trees';


--
-- TOC entry 5625 (class 0 OID 0)
-- Dependencies: 250
-- Name: COLUMN tree_access_method_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_access_method_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5626 (class 0 OID 0)
-- Dependencies: 250
-- Name: COLUMN tree_access_method_type.access_method; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_access_method_type.access_method IS 'Access method (ladder, bucket loader, etc)';


--
-- TOC entry 251 (class 1259 OID 763206)
-- Name: tree_access_path_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.tree_access_path_type (
    id integer NOT NULL,
    access_path text NOT NULL
);


ALTER TABLE public.tree_access_path_type OWNER TO neondb_owner;

--
-- TOC entry 5627 (class 0 OID 0)
-- Dependencies: 251
-- Name: TABLE tree_access_path_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.tree_access_path_type IS 'Lookup Table (tree) - Access path to a tree';


--
-- TOC entry 5628 (class 0 OID 0)
-- Dependencies: 251
-- Name: COLUMN tree_access_path_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_access_path_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5629 (class 0 OID 0)
-- Dependencies: 251
-- Name: COLUMN tree_access_path_type.access_path; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_access_path_type.access_path IS 'Type of path to access tree';


--
-- TOC entry 252 (class 1259 OID 763213)
-- Name: tree_form_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.tree_form_type (
    id integer NOT NULL,
    form text NOT NULL
);


ALTER TABLE public.tree_form_type OWNER TO neondb_owner;

--
-- TOC entry 5630 (class 0 OID 0)
-- Dependencies: 252
-- Name: TABLE tree_form_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.tree_form_type IS 'Lookup Table (tree) - Tree shape';


--
-- TOC entry 5631 (class 0 OID 0)
-- Dependencies: 252
-- Name: COLUMN tree_form_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_form_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5632 (class 0 OID 0)
-- Dependencies: 252
-- Name: COLUMN tree_form_type.form; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_form_type.form IS 'The tree form (straight or branching)';


--
-- TOC entry 254 (class 1259 OID 763227)
-- Name: tree_planting_method_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.tree_planting_method_type (
    id integer NOT NULL,
    planting_method text NOT NULL
);


ALTER TABLE public.tree_planting_method_type OWNER TO neondb_owner;

--
-- TOC entry 5633 (class 0 OID 0)
-- Dependencies: 254
-- Name: TABLE tree_planting_method_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.tree_planting_method_type IS 'Lookup Table (tree) - Tube (if any) used to plant the tree';


--
-- TOC entry 5634 (class 0 OID 0)
-- Dependencies: 254
-- Name: COLUMN tree_planting_method_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_planting_method_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5635 (class 0 OID 0)
-- Dependencies: 254
-- Name: COLUMN tree_planting_method_type.planting_method; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.tree_planting_method_type.planting_method IS 'Tube size';


--
-- TOC entry 365 (class 1259 OID 1409025)
-- Name: cam_trees; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_trees AS
 SELECT t.geog AS gis_map_view,
    s.name AS site,
    t.tag_id,
    ((o.code || ' '::text) || t.tag_id) AS cam_org_tag_id,
    h.name AS hub,
    e.record_type,
    t.date AS "date_planted_or_observed(wild)",
    ((v1.first_name || ' '::text) || v1.last_name) AS planted_by,
    v1.email AS planted_by_email,
    COALESCE(NULLIF(TRIM(BOTH FROM concat(v2.first_name, ' ', v2.last_name)), ''::text), NULLIF(TRIM(BOTH FROM concat(v_site_primary.first_name, ' ', v_site_primary.last_name)), ''::text)) AS primary_caretaker,
    COALESCE(v2.email, v_site_primary.email) AS primary_caretaker_email,
    COALESCE(NULLIF(TRIM(BOTH FROM concat(v3.first_name, ' ', v3.last_name)), ''::text), NULLIF(TRIM(BOTH FROM concat(v_site_secondary.first_name, ' ', v_site_secondary.last_name)), ''::text)) AS secondary_caretaker,
    COALESCE(v3.email, v_site_secondary.email) AS secondary_caretaker_email,
    ctlh.latest_health,
    ctlh.latest_health_date,
    ctlhe.latest_height_in_inches,
    ctlhe.latest_height_date,
    ctlw.latest_water_date,
    (CURRENT_DATE - ctlw.latest_water_date) AS days_since_watered,
    ctlf.latest_fertilize_date,
    (CURRENT_DATE - ctlf.latest_fertilize_date) AS days_since_fertilized,
    ctln.latest_nuts,
    ctln.latest_nuts_date,
    t.longitude,
    t.latitude,
    t.gps_locked,
    t.elevation_in_feet,
    ((('https://maps.google.com/?q='::text || t.latitude) || ','::text) || t.longitude) AS google_map_view,
    tapt.access_path,
    talt.access_level,
    tamt.access_method,
    t.access_note,
    tft.form,
    tpmt.planting_method,
    t.wire_fence,
    t.tag_info,
    t.classification,
    COALESCE(p1.parent, p1_tag.parent) AS mother_tree,
    COALESCE(t.mother_tree_other, tt.mother_tree_other) AS mother_tree_other,
    COALESCE(p2.parent, p2_tag.parent) AS father_tree,
    COALESCE(t.father_tree_other, tt.father_tree_other) AS father_tree_other,
    COALESCE(t.parent_tree_note, tt.parent_tree_note) AS parent_tree_note,
    t.note,
    t.date_created,
    t.date_updated,
    t.id AS tree_id
   FROM (((((((((((((((((((((((((public.tree t
     LEFT JOIN public.tree_parent_type p1 ON ((t.mother_tree_id = p1.id)))
     LEFT JOIN public.tree_parent_type p2 ON ((t.father_tree_id = p2.id)))
     LEFT JOIN public.epicollect_record_type e ON ((t.epicollect_record_type_id = e.id)))
     LEFT JOIN public.site s ON ((t.site_id = s.id)))
     LEFT JOIN public.site_hub sh ON ((s.id = sh.site_id)))
     LEFT JOIN public.hub h ON ((sh.hub_id = h.id)))
     LEFT JOIN public.organization o ON ((s.organization_id = o.id)))
     LEFT JOIN public.volunteer v1 ON ((t.volunteer_id = v1.id)))
     LEFT JOIN public.volunteer v2 ON ((t.primary_caretaker_id = v2.id)))
     LEFT JOIN public.volunteer v3 ON ((t.secondary_caretaker_id = v3.id)))
     LEFT JOIN public.volunteer v_site_primary ON ((s.primary_caretaker_id = v_site_primary.id)))
     LEFT JOIN public.volunteer v_site_secondary ON ((s.secondary_caretaker_id = v_site_secondary.id)))
     LEFT JOIN public.tree_access_path_type tapt ON ((t.access_path_id = tapt.id)))
     LEFT JOIN public.tree_access_level_type talt ON ((t.access_level_id = talt.id)))
     LEFT JOIN public.tree_access_method_type tamt ON ((t.access_method_id = tamt.id)))
     LEFT JOIN public.tree_form_type tft ON ((t.form_id = tft.id)))
     LEFT JOIN public.tree_planting_method_type tpmt ON ((t.planting_method_id = tpmt.id)))
     LEFT JOIN public.tree_tag tt ON ((t.tag_id = tt.tag_id)))
     LEFT JOIN public.tree_parent_type p1_tag ON ((tt.mother_tree_id = p1_tag.id)))
     LEFT JOIN public.tree_parent_type p2_tag ON ((tt.father_tree_id = p2_tag.id)))
     LEFT JOIN public.cam_tree_latest_health ctlh ON (((s.name = ctlh.site) AND (t.tag_id = ctlh.tag_id))))
     LEFT JOIN public.cam_tree_latest_height ctlhe ON (((s.name = ctlhe.site) AND (t.tag_id = ctlhe.tag_id))))
     LEFT JOIN public.cam_tree_latest_water ctlw ON (((s.name = ctlw.site) AND (t.tag_id = ctlw.tag_id))))
     LEFT JOIN public.cam_tree_latest_fertilize ctlf ON (((s.name = ctlf.site) AND (t.tag_id = ctlf.tag_id))))
     LEFT JOIN public.cam_tree_latest_nuts ctln ON (((s.name = ctln.site) AND (t.tag_id = ctln.tag_id))))
  ORDER BY s.name, t.tag_id;


ALTER VIEW public.cam_trees OWNER TO neondb_owner;

--
-- TOC entry 5636 (class 0 OID 0)
-- Dependencies: 365
-- Name: VIEW cam_trees; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_trees IS 'CAM planted trees under observation';


--
-- TOC entry 255 (class 1259 OID 763239)
-- Name: volunteer_interest; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.volunteer_interest (
    id integer NOT NULL,
    volunteer_id integer NOT NULL,
    interest_id integer NOT NULL
);


ALTER TABLE public.volunteer_interest OWNER TO neondb_owner;

--
-- TOC entry 5637 (class 0 OID 0)
-- Dependencies: 255
-- Name: TABLE volunteer_interest; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.volunteer_interest IS 'Volunteer''s interests. Like watering trees or being available for special events.';


--
-- TOC entry 5638 (class 0 OID 0)
-- Dependencies: 255
-- Name: COLUMN volunteer_interest.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer_interest.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5639 (class 0 OID 0)
-- Dependencies: 255
-- Name: COLUMN volunteer_interest.volunteer_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer_interest.volunteer_id IS 'The volunteer';


--
-- TOC entry 5640 (class 0 OID 0)
-- Dependencies: 255
-- Name: COLUMN volunteer_interest.interest_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer_interest.interest_id IS 'The interest shown by the volunteer';


--
-- TOC entry 256 (class 1259 OID 763245)
-- Name: volunteer_interest_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.volunteer_interest_type (
    id integer CONSTRAINT interest_type_id_not_null NOT NULL,
    interest text CONSTRAINT interest_type_interest_not_null NOT NULL
);


ALTER TABLE public.volunteer_interest_type OWNER TO neondb_owner;

--
-- TOC entry 5641 (class 0 OID 0)
-- Dependencies: 256
-- Name: TABLE volunteer_interest_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.volunteer_interest_type IS 'Lookup Table (volunteer) - Volunteer interests';


--
-- TOC entry 5642 (class 0 OID 0)
-- Dependencies: 256
-- Name: COLUMN volunteer_interest_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer_interest_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5643 (class 0 OID 0)
-- Dependencies: 256
-- Name: COLUMN volunteer_interest_type.interest; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer_interest_type.interest IS 'The interest a volunteer might be interested in';


--
-- TOC entry 257 (class 1259 OID 763252)
-- Name: cam_volunteer_interests; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_volunteer_interests AS
 SELECT ((v.first_name || ' '::text) || v.last_name) AS volunteer,
    i.interest
   FROM ((public.volunteer_interest vi
     LEFT JOIN public.volunteer v ON ((vi.volunteer_id = v.id)))
     LEFT JOIN public.volunteer_interest_type i ON ((vi.interest_id = i.id)))
  ORDER BY ((v.first_name || ' '::text) || v.last_name);


ALTER VIEW public.cam_volunteer_interests OWNER TO neondb_owner;

--
-- TOC entry 5644 (class 0 OID 0)
-- Dependencies: 257
-- Name: VIEW cam_volunteer_interests; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_volunteer_interests IS 'Volunteer''s interests. Like watering trees or being available for special events.';


--
-- TOC entry 258 (class 1259 OID 763256)
-- Name: phone_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.phone_type (
    id integer NOT NULL,
    label text NOT NULL
);


ALTER TABLE public.phone_type OWNER TO neondb_owner;

--
-- TOC entry 5645 (class 0 OID 0)
-- Dependencies: 258
-- Name: TABLE phone_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.phone_type IS 'Lookup Table (phone) - Phone Type';


--
-- TOC entry 5646 (class 0 OID 0)
-- Dependencies: 258
-- Name: COLUMN phone_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.phone_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5647 (class 0 OID 0)
-- Dependencies: 258
-- Name: COLUMN phone_type.label; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.phone_type.label IS 'Phone type (home, cell, work, etc)';


--
-- TOC entry 259 (class 1259 OID 763263)
-- Name: volunteer_phone; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.volunteer_phone (
    id integer NOT NULL,
    volunteer_id integer NOT NULL,
    phone_type_id integer NOT NULL,
    number text NOT NULL
);


ALTER TABLE public.volunteer_phone OWNER TO neondb_owner;

--
-- TOC entry 5648 (class 0 OID 0)
-- Dependencies: 259
-- Name: TABLE volunteer_phone; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.volunteer_phone IS 'Phone numbers at which volunteers can be reached';


--
-- TOC entry 5649 (class 0 OID 0)
-- Dependencies: 259
-- Name: COLUMN volunteer_phone.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer_phone.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5650 (class 0 OID 0)
-- Dependencies: 259
-- Name: COLUMN volunteer_phone.volunteer_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer_phone.volunteer_id IS 'The volunteer';


--
-- TOC entry 5651 (class 0 OID 0)
-- Dependencies: 259
-- Name: COLUMN volunteer_phone.phone_type_id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer_phone.phone_type_id IS 'The type of phone (cell, home, work, etc)';


--
-- TOC entry 5652 (class 0 OID 0)
-- Dependencies: 259
-- Name: COLUMN volunteer_phone.number; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer_phone.number IS 'The phone number';


--
-- TOC entry 260 (class 1259 OID 763272)
-- Name: cam_volunteer_phone_numbers; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_volunteer_phone_numbers AS
 SELECT ((v.first_name || ' '::text) || v.last_name) AS volunteer,
    p.label AS phone_type,
    regexp_replace(vp.number, '(\d{3})(\d{3})(\d{4})'::text, '(\1) \2-\3'::text) AS phone_number
   FROM ((public.volunteer_phone vp
     LEFT JOIN public.volunteer v ON ((vp.volunteer_id = v.id)))
     LEFT JOIN public.phone_type p ON ((vp.phone_type_id = p.id)))
  ORDER BY ((v.first_name || ' '::text) || v.last_name), p.label;


ALTER VIEW public.cam_volunteer_phone_numbers OWNER TO neondb_owner;

--
-- TOC entry 5653 (class 0 OID 0)
-- Dependencies: 260
-- Name: VIEW cam_volunteer_phone_numbers; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_volunteer_phone_numbers IS 'Phone numbers at which volunteers can be reached';


--
-- TOC entry 261 (class 1259 OID 763277)
-- Name: volunteer_status_type; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.volunteer_status_type (
    id integer CONSTRAINT status_type_id_not_null NOT NULL,
    status text CONSTRAINT status_type_status_not_null NOT NULL
);


ALTER TABLE public.volunteer_status_type OWNER TO neondb_owner;

--
-- TOC entry 5654 (class 0 OID 0)
-- Dependencies: 261
-- Name: TABLE volunteer_status_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.volunteer_status_type IS 'Lookup Table (volunteer)  - Volunteer status';


--
-- TOC entry 5655 (class 0 OID 0)
-- Dependencies: 261
-- Name: COLUMN volunteer_status_type.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer_status_type.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5656 (class 0 OID 0)
-- Dependencies: 261
-- Name: COLUMN volunteer_status_type.status; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.volunteer_status_type.status IS 'The volunteer status';


--
-- TOC entry 262 (class 1259 OID 763284)
-- Name: cam_volunteers; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.cam_volunteers AS
 SELECT v.first_name,
    v.last_name,
    ((v.first_name || ' '::text) || v.last_name) AS volunteer,
    v.email,
    v.title,
    vst.status,
    regexp_replace(vp1.number, '(\d{3})(\d{3})(\d{4})'::text, '(\1) \2-\3'::text) AS cell_phone,
    regexp_replace(vp2.number, '(\d{3})(\d{3})(\d{4})'::text, '(\1) \2-\3'::text) AS work_phone,
    regexp_replace(vp3.number, '(\d{3})(\d{3})(\d{4})'::text, '(\1) \2-\3'::text) AS home_phone,
    t.name AS town,
    s.code AS state,
    s.name AS state_name,
    v.date_created,
    v.date_updated
   FROM ((((((public.volunteer v
     LEFT JOIN public.volunteer_status_type vst ON ((v.status_id = vst.id)))
     LEFT JOIN public.town t ON ((v.town_id = t.id)))
     LEFT JOIN public.state s ON (((t.state_code)::text = (s.code)::text)))
     LEFT JOIN public.volunteer_phone vp1 ON (((vp1.volunteer_id = v.id) AND (vp1.phone_type_id = ( SELECT phone_type.id
           FROM public.phone_type
          WHERE (phone_type.label = 'cell'::text))))))
     LEFT JOIN public.volunteer_phone vp2 ON (((vp2.volunteer_id = v.id) AND (vp2.phone_type_id = ( SELECT phone_type.id
           FROM public.phone_type
          WHERE (phone_type.label = 'work'::text))))))
     LEFT JOIN public.volunteer_phone vp3 ON (((vp3.volunteer_id = v.id) AND (vp3.phone_type_id = ( SELECT phone_type.id
           FROM public.phone_type
          WHERE (phone_type.label = 'home'::text))))))
  ORDER BY v.first_name, v.last_name;


ALTER VIEW public.cam_volunteers OWNER TO neondb_owner;

--
-- TOC entry 5657 (class 0 OID 0)
-- Dependencies: 262
-- Name: VIEW cam_volunteers; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.cam_volunteers IS 'Volunteers. All persons referenced in any table must appear in this table.';


--
-- TOC entry 373 (class 1259 OID 1441803)
-- Name: cc_tree_access_level_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_access_level_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_access_level_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 371 (class 1259 OID 1441792)
-- Name: cc_tree_access_path_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_access_path_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_access_path_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 403 (class 1259 OID 1515594)
-- Name: cc_tree_blight_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_blight ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_blight_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 391 (class 1259 OID 1450006)
-- Name: cc_tree_blight_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_blight_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_blight_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 393 (class 1259 OID 1490955)
-- Name: cc_tree_classification_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_classification_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_classification_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 405 (class 1259 OID 1515617)
-- Name: cc_tree_damage_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_damage ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_damage_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 387 (class 1259 OID 1449984)
-- Name: cc_tree_damage_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_damage_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_damage_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 383 (class 1259 OID 1441880)
-- Name: cc_tree_density_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_density_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_density_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 375 (class 1259 OID 1441814)
-- Name: cc_tree_form_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_form_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_form_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 379 (class 1259 OID 1441848)
-- Name: cc_tree_harvest_method_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_harvest_method_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_harvest_method_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 399 (class 1259 OID 1515520)
-- Name: cc_tree_health_assessment_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_health_assessment ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_health_assessment_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 367 (class 1259 OID 1425408)
-- Name: cc_tree_health_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_health_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_health_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 397 (class 1259 OID 1507328)
-- Name: cc_tree_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 395 (class 1259 OID 1499157)
-- Name: cc_tree_nuts_present_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_nuts_present_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_nuts_present_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 401 (class 1259 OID 1515564)
-- Name: cc_tree_photo_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_photo ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_photo_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 385 (class 1259 OID 1441891)
-- Name: cc_tree_planted_or_wild_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_planted_or_wild_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_planted_or_wild_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 377 (class 1259 OID 1441837)
-- Name: cc_tree_pollination_method_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_pollination_method_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_pollination_method_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 407 (class 1259 OID 1515641)
-- Name: cc_tree_sprouting_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_sprouting ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_sprouting_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 389 (class 1259 OID 1449995)
-- Name: cc_tree_sprouting_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_sprouting_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_sprouting_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 381 (class 1259 OID 1441859)
-- Name: cc_tree_sun_availability_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_sun_availability_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_sun_availability_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 369 (class 1259 OID 1433610)
-- Name: cc_tree_viewing_restriction_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.cc_tree_viewing_restriction_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.cc_tree_viewing_restriction_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 344 (class 1259 OID 1327170)
-- Name: data_count_next_tree_tag_id_for_planting; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_count_next_tree_tag_id_for_planting AS
 SELECT COALESCE((max((t.tag_id)::integer) + 1), 1) AS "NEXT Tree Tag_ID",
    o.code AS "CAM Org",
    o.name AS "CAM Org Name"
   FROM ((public.organization o
     LEFT JOIN public.site s ON ((o.id = s.organization_id)))
     LEFT JOIN public.tree t ON (((s.id = t.site_id) AND (t.tag_id ~ '^[0-9]+$'::text))))
  WHERE ((lower(s.name) <> 'wild tree unknown to tacf'::text) AND (lower(s.name) <> 'wild tree known to tacf'::text))
  GROUP BY o.code, o.name
  ORDER BY o.code;


ALTER VIEW public.data_count_next_tree_tag_id_for_planting OWNER TO neondb_owner;

--
-- TOC entry 5658 (class 0 OID 0)
-- Dependencies: 344
-- Name: VIEW data_count_next_tree_tag_id_for_planting; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_count_next_tree_tag_id_for_planting IS 'Show the NEXT CamOrg tree tag_id to be used when planting new trees';


--
-- TOC entry 263 (class 1259 OID 763294)
-- Name: data_count_tree_care_action_by_volunteer; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_count_tree_care_action_by_volunteer AS
 SELECT ((v.first_name || ' '::text) || v.last_name) AS volunteer,
    tcat.care_action,
    count(tcat.care_action) AS count_care_action
   FROM (((public.tree_care_action tca
     LEFT JOIN public.epicollect_record_type e ON ((tca.epicollect_record_type_id = e.id)))
     LEFT JOIN public.volunteer v ON ((tca.volunteer_id = v.id)))
     LEFT JOIN public.tree_care_action_type tcat ON ((tca.care_action_id = tcat.id)))
  WHERE (lower(e.record_type) <> 'rain'::text)
  GROUP BY ((v.first_name || ' '::text) || v.last_name), tcat.care_action
  ORDER BY tcat.care_action, (count(tcat.care_action)) DESC, ((v.first_name || ' '::text) || v.last_name);


ALTER VIEW public.data_count_tree_care_action_by_volunteer OWNER TO neondb_owner;

--
-- TOC entry 5659 (class 0 OID 0)
-- Dependencies: 263
-- Name: VIEW data_count_tree_care_action_by_volunteer; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_count_tree_care_action_by_volunteer IS 'Frequency count of how many times volunteers have attended to trees by type of care_action';


--
-- TOC entry 264 (class 1259 OID 763299)
-- Name: data_count_trees_by_health; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_count_trees_by_health AS
 SELECT COALESCE(tht.health, 'unknown health'::text) AS "Health",
    count(*) AS "# Trees"
   FROM (((public.tree t
     LEFT JOIN public.tree_health_assessment tha ON ((t.id = tha.tree_id)))
     LEFT JOIN public.tree_health_type tht ON ((tha.health_id = tht.id)))
     LEFT JOIN ( SELECT tree_health_assessment.tree_id,
            max(tree_health_assessment.date) AS latest_date
           FROM public.tree_health_assessment
          WHERE (tree_health_assessment.health_id IS NOT NULL)
          GROUP BY tree_health_assessment.tree_id) latest_health ON (((t.id = latest_health.tree_id) AND (tha.date = latest_health.latest_date))))
  WHERE ((tha.id IS NULL) OR (tha.date = latest_health.latest_date))
  GROUP BY COALESCE(tht.health, 'unknown health'::text)
  ORDER BY
        CASE COALESCE(tht.health, 'unknown health'::text)
            WHEN 'good'::text THEN 1
            WHEN 'poor'::text THEN 2
            WHEN 'dead'::text THEN 3
            WHEN 'dormant'::text THEN 4
            ELSE 5
        END;


ALTER VIEW public.data_count_trees_by_health OWNER TO neondb_owner;

--
-- TOC entry 5660 (class 0 OID 0)
-- Dependencies: 264
-- Name: VIEW data_count_trees_by_health; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_count_trees_by_health IS 'Frequency count of trees by the tree health';


--
-- TOC entry 265 (class 1259 OID 763304)
-- Name: data_count_trees_by_primary_caretaker; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_count_trees_by_primary_caretaker AS
 SELECT COALESCE(NULLIF(TRIM(BOTH FROM concat(v.first_name, ' ', v.last_name)), ''::text), NULLIF(TRIM(BOTH FROM concat(v_site_primary.first_name, ' ', v_site_primary.last_name)), ''::text), 'No Caretaker Assigned'::text) AS "Primary Caretaker",
    count(*) AS "# Trees"
   FROM (((public.tree t
     LEFT JOIN public.volunteer v ON ((t.primary_caretaker_id = v.id)))
     LEFT JOIN public.site s ON ((t.site_id = s.id)))
     LEFT JOIN public.volunteer v_site_primary ON ((s.primary_caretaker_id = v_site_primary.id)))
  GROUP BY COALESCE(NULLIF(TRIM(BOTH FROM concat(v.first_name, ' ', v.last_name)), ''::text), NULLIF(TRIM(BOTH FROM concat(v_site_primary.first_name, ' ', v_site_primary.last_name)), ''::text), 'No Caretaker Assigned'::text)
  ORDER BY COALESCE(NULLIF(TRIM(BOTH FROM concat(v.first_name, ' ', v.last_name)), ''::text), NULLIF(TRIM(BOTH FROM concat(v_site_primary.first_name, ' ', v_site_primary.last_name)), ''::text), 'No Caretaker Assigned'::text);


ALTER VIEW public.data_count_trees_by_primary_caretaker OWNER TO neondb_owner;

--
-- TOC entry 5661 (class 0 OID 0)
-- Dependencies: 265
-- Name: VIEW data_count_trees_by_primary_caretaker; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_count_trees_by_primary_caretaker IS 'Frequency count of how many trees each primary caretaker is responsible for';


--
-- TOC entry 266 (class 1259 OID 763309)
-- Name: data_count_trees_by_site; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_count_trees_by_site AS
 SELECT s.name AS "Site",
    count(t.id) AS "Trees"
   FROM (public.site s
     LEFT JOIN public.tree t ON ((s.id = t.site_id)))
  GROUP BY s.name
  ORDER BY s.name;


ALTER VIEW public.data_count_trees_by_site OWNER TO neondb_owner;

--
-- TOC entry 5662 (class 0 OID 0)
-- Dependencies: 266
-- Name: VIEW data_count_trees_by_site; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_count_trees_by_site IS 'Frequency count of how many trees are at each site';


--
-- TOC entry 345 (class 1259 OID 1327175)
-- Name: data_crosstab_care_action_by_record_type; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_crosstab_care_action_by_record_type AS
 SELECT COALESCE(care_action, 'Column Total'::text) AS "Care Action",
    count(*) FILTER (WHERE (record_type = 'all'::text)) AS "Record Type ALL",
    count(*) FILTER (WHERE (record_type = 'one'::text)) AS "Record Type ONE",
    count(*) FILTER (WHERE (record_type = 'plant'::text)) AS "Record Type PLANT",
    count(*) FILTER (WHERE (record_type = 'rain'::text)) AS "Record Type RAIN",
    count(*) FILTER (WHERE (record_type = 'wildcam'::text)) AS "Record Type WildCAM",
    count(*) FILTER (WHERE (record_type = 'wildtacf'::text)) AS "Record Type WildTACF",
    count(*) AS "Row Total"
   FROM public.cam_tree_care_action
  GROUP BY ROLLUP(care_action)
  ORDER BY care_action;


ALTER VIEW public.data_crosstab_care_action_by_record_type OWNER TO neondb_owner;

--
-- TOC entry 5663 (class 0 OID 0)
-- Dependencies: 345
-- Name: VIEW data_crosstab_care_action_by_record_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_crosstab_care_action_by_record_type IS 'Crosstab of Tree Care Action BY EpiCollect Record Type';


--
-- TOC entry 267 (class 1259 OID 763319)
-- Name: data_crosstab_site_by_hub; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_crosstab_site_by_hub AS
 SELECT COALESCE(site, 'Column Total'::text) AS "Site",
    count(*) FILTER (WHERE (hub = 'Bethel'::text)) AS "Bethel Hub",
    count(*) FILTER (WHERE (hub = 'Bridgton'::text)) AS "Bridgton Hub",
    count(*) FILTER (WHERE (hub = 'Ellsworth'::text)) AS "Ellsworth Hub",
    count(*) FILTER (WHERE (hub = 'Freeport'::text)) AS "Freeport Hub",
    count(*) FILTER (WHERE (hub = 'Hartland'::text)) AS "Hartland Hub",
    count(*) FILTER (WHERE (hub = 'Lincoln'::text)) AS "Lincoln Hub",
    count(*) FILTER (WHERE (hub = 'Manchester NH'::text)) AS "Manchester NH Hub",
    count(*) FILTER (WHERE (hub = 'Orono'::text)) AS "Orono Hub",
    count(*) FILTER (WHERE (hub = 'Princeton'::text)) AS "Princeton Hub",
    count(*) FILTER (WHERE (hub = 'Sanford'::text)) AS "Sanford Hub",
    count(*) FILTER (WHERE (hub = 'Searsport'::text)) AS "Searsport Hub",
    count(*) FILTER (WHERE (hub = 'Warren'::text)) AS "Warren Hub",
    count(*) FILTER (WHERE (hub = NULL::text)) AS "Unknown Hub",
    count(*) AS "Row Total"
   FROM public.cam_sites_hubs
  GROUP BY ROLLUP(site)
  ORDER BY site;


ALTER VIEW public.data_crosstab_site_by_hub OWNER TO neondb_owner;

--
-- TOC entry 5664 (class 0 OID 0)
-- Dependencies: 267
-- Name: VIEW data_crosstab_site_by_hub; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_crosstab_site_by_hub IS 'Crosstab of Site BY hub';


--
-- TOC entry 366 (class 1259 OID 1409030)
-- Name: data_crosstab_tree_planting_method_by_wire_fence; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_crosstab_tree_planting_method_by_wire_fence AS
 SELECT COALESCE(planting_method, 'Column Total'::text) AS "Planting Method",
    count(*) FILTER (WHERE (wire_fence IS TRUE)) AS "Wire Fence TRUE",
    count(*) FILTER (WHERE (wire_fence IS FALSE)) AS "Wire Fence FALSE",
    count(*) FILTER (WHERE (wire_fence IS NULL)) AS "Wire Fence NULL",
    count(*) AS "Row Total"
   FROM public.cam_trees
  GROUP BY ROLLUP(planting_method)
  ORDER BY
        CASE COALESCE(planting_method, 'Unknown Planting Method'::text)
            WHEN 'short tube'::text THEN 1
            WHEN 'half tube'::text THEN 2
            WHEN 'tall tube'::text THEN 3
            WHEN 'n/a'::text THEN 4
            WHEN 'unknown'::text THEN 4
            ELSE 5
        END;


ALTER VIEW public.data_crosstab_tree_planting_method_by_wire_fence OWNER TO neondb_owner;

--
-- TOC entry 5665 (class 0 OID 0)
-- Dependencies: 366
-- Name: VIEW data_crosstab_tree_planting_method_by_wire_fence; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_crosstab_tree_planting_method_by_wire_fence IS 'Crosstab of Tree Planting Method BY Wire Fence';


--
-- TOC entry 346 (class 1259 OID 1327185)
-- Name: data_distance_between_all_trees; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_distance_between_all_trees AS
 SELECT s1.name AS tree1_site,
    t1.tag_id AS tree1_tag_id,
    s2.name AS tree2_site,
    t2.tag_id AS tree2_tag_id,
    round(public.st_distance(t1.geog, t2.geog)) AS distance_in_meters,
    round(((public.st_distance(t1.geog, t2.geog) * (0.0006213711922)::double precision))::numeric, 1) AS distance_in_miles
   FROM (((public.tree t1
     JOIN public.tree t2 ON ((t1.id <> t2.id)))
     JOIN public.site s1 ON ((t1.site_id = s1.id)))
     JOIN public.site s2 ON ((t2.site_id = s2.id)))
  WHERE (public.st_distance(t1.geog, t2.geog) <> (0)::double precision)
  ORDER BY s1.name, s2.name, t1.tag_id, t2.tag_id;


ALTER VIEW public.data_distance_between_all_trees OWNER TO neondb_owner;

--
-- TOC entry 5666 (class 0 OID 0)
-- Dependencies: 346
-- Name: VIEW data_distance_between_all_trees; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_distance_between_all_trees IS 'Show tree to tree distance (in meters and miles) for all trees';


--
-- TOC entry 347 (class 1259 OID 1327190)
-- Name: data_distance_between_trees_at_same_site; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_distance_between_trees_at_same_site AS
 SELECT s.name AS site,
    t1.tag_id AS tree1_tag_id,
    t2.tag_id AS tree2_tag_id,
    round(public.st_distance(t1.geog, t2.geog)) AS distance_in_meters,
    round(((public.st_distance(t1.geog, t2.geog) * (3.280839895)::double precision))::numeric, 1) AS distance_in_feet
   FROM ((public.tree t1
     JOIN public.tree t2 ON (((t1.site_id = t2.site_id) AND (t1.tag_id <> t2.tag_id))))
     JOIN public.site s ON ((t1.site_id = s.id)))
  WHERE (public.st_distance(t1.geog, t2.geog) <> (0)::double precision)
  ORDER BY s.name, t1.tag_id, t2.tag_id;


ALTER VIEW public.data_distance_between_trees_at_same_site OWNER TO neondb_owner;

--
-- TOC entry 5667 (class 0 OID 0)
-- Dependencies: 347
-- Name: VIEW data_distance_between_trees_at_same_site; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_distance_between_trees_at_same_site IS 'Show tree to tree distance (in meters and feet) but only for trees at the same site';


--
-- TOC entry 348 (class 1259 OID 1327195)
-- Name: data_distance_trees_within_15_meters_of_each_other; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_distance_trees_within_15_meters_of_each_other AS
 SELECT s1.name AS tree1_site,
    t1.tag_id AS tree1_tag_id,
    s2.name AS tree2_site,
    t2.tag_id AS tree2_tag_id,
    round(public.st_distance(t1.geog, t2.geog)) AS distance_in_meters,
    round(((public.st_distance(t1.geog, t2.geog) * (3.280839895)::double precision))::numeric, 1) AS distance_in_feet
   FROM (((public.tree t1
     JOIN public.tree t2 ON ((t1.id <> t2.id)))
     JOIN public.site s1 ON ((t1.site_id = s1.id)))
     JOIN public.site s2 ON ((t2.site_id = s2.id)))
  WHERE (public.st_dwithin(t1.geog, t2.geog, (15)::double precision) AND (public.st_distance(t1.geog, t2.geog) <> (0)::double precision) AND (t1.id <> t2.id))
  ORDER BY s1.name, s2.name, t1.tag_id, t2.tag_id;


ALTER VIEW public.data_distance_trees_within_15_meters_of_each_other OWNER TO neondb_owner;

--
-- TOC entry 5668 (class 0 OID 0)
-- Dependencies: 348
-- Name: VIEW data_distance_trees_within_15_meters_of_each_other; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_distance_trees_within_15_meters_of_each_other IS 'Show tree to tree distance (in meters and feet) for all trees within 15 meters of each other';


--
-- TOC entry 268 (class 1259 OID 763344)
-- Name: data_duplicate_tree_care_actions; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_duplicate_tree_care_actions AS
 SELECT tree_id,
    care_action_id,
    date,
    count(*) AS duplicate_count
   FROM public.tree_care_action
  GROUP BY tree_id, care_action_id, date
 HAVING (count(*) > 1)
  ORDER BY tree_id, care_action_id, date;


ALTER VIEW public.data_duplicate_tree_care_actions OWNER TO neondb_owner;

--
-- TOC entry 5669 (class 0 OID 0)
-- Dependencies: 268
-- Name: VIEW data_duplicate_tree_care_actions; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_duplicate_tree_care_actions IS 'Duplicate tree_care_action records (if any)';


--
-- TOC entry 324 (class 1259 OID 876545)
-- Name: data_duplicate_tree_health_assessments; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_duplicate_tree_health_assessments AS
 SELECT tree_id,
    date,
    count(*) AS duplicate_count
   FROM public.tree_health_assessment
  GROUP BY tree_id, date
 HAVING (count(*) > 1)
  ORDER BY tree_id, date;


ALTER VIEW public.data_duplicate_tree_health_assessments OWNER TO neondb_owner;

--
-- TOC entry 5670 (class 0 OID 0)
-- Dependencies: 324
-- Name: VIEW data_duplicate_tree_health_assessments; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_duplicate_tree_health_assessments IS 'Duplicate tree_health_assessments records (if any)';


--
-- TOC entry 269 (class 1259 OID 763348)
-- Name: data_error_hubs_with_no_captain; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_error_hubs_with_no_captain AS
 SELECT name AS hub,
    captain_id AS captain
   FROM public.hub
  WHERE (captain_id IS NULL)
  ORDER BY name;


ALTER VIEW public.data_error_hubs_with_no_captain OWNER TO neondb_owner;

--
-- TOC entry 5671 (class 0 OID 0)
-- Dependencies: 269
-- Name: VIEW data_error_hubs_with_no_captain; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_error_hubs_with_no_captain IS 'Hubs with no captain (If any)';


--
-- TOC entry 270 (class 1259 OID 763352)
-- Name: data_error_hubs_with_no_sites; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_error_hubs_with_no_sites AS
 SELECT h.name AS "Hubs with no Sites"
   FROM (public.hub h
     LEFT JOIN public.site_hub sh ON ((h.id = sh.hub_id)))
  WHERE (sh.hub_id IS NULL)
  ORDER BY h.name;


ALTER VIEW public.data_error_hubs_with_no_sites OWNER TO neondb_owner;

--
-- TOC entry 5672 (class 0 OID 0)
-- Dependencies: 270
-- Name: VIEW data_error_hubs_with_no_sites; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_error_hubs_with_no_sites IS 'Hubs not linked to any sites';


--
-- TOC entry 271 (class 1259 OID 763356)
-- Name: data_error_sites_in_multiple_hubs; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_error_sites_in_multiple_hubs AS
 SELECT s.name AS site,
    h.name AS hub
   FROM ((public.site s
     JOIN public.site_hub sh ON ((s.id = sh.site_id)))
     JOIN public.hub h ON ((sh.hub_id = h.id)))
  WHERE (s.id IN ( SELECT site_hub.site_id
           FROM public.site_hub
          GROUP BY site_hub.site_id
         HAVING (count(DISTINCT site_hub.hub_id) > 1)))
  ORDER BY s.name, h.name;


ALTER VIEW public.data_error_sites_in_multiple_hubs OWNER TO neondb_owner;

--
-- TOC entry 5673 (class 0 OID 0)
-- Dependencies: 271
-- Name: VIEW data_error_sites_in_multiple_hubs; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_error_sites_in_multiple_hubs IS 'Sites in more than one hub';


--
-- TOC entry 272 (class 1259 OID 763361)
-- Name: data_error_sites_not_in_any_hub; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_error_sites_not_in_any_hub AS
 SELECT s.name AS "Sites not in a Hub"
   FROM (public.site s
     LEFT JOIN public.site_hub sh ON ((s.id = sh.site_id)))
  WHERE ((sh.site_id IS NULL) AND (lower(s.name) <> 'wild tree unknown to tacf'::text) AND (lower(s.name) <> 'wild tree known to tacf'::text))
  ORDER BY s.name;


ALTER VIEW public.data_error_sites_not_in_any_hub OWNER TO neondb_owner;

--
-- TOC entry 5674 (class 0 OID 0)
-- Dependencies: 272
-- Name: VIEW data_error_sites_not_in_any_hub; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_error_sites_not_in_any_hub IS 'Sites not linked to any hubs';


--
-- TOC entry 273 (class 1259 OID 763366)
-- Name: data_error_sites_with_no_contact; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_error_sites_with_no_contact AS
 SELECT name AS site,
    volunteer_id AS contact
   FROM public.site
  WHERE (volunteer_id IS NULL)
  ORDER BY name;


ALTER VIEW public.data_error_sites_with_no_contact OWNER TO neondb_owner;

--
-- TOC entry 5675 (class 0 OID 0)
-- Dependencies: 273
-- Name: VIEW data_error_sites_with_no_contact; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_error_sites_with_no_contact IS 'Sites with no contact person';


--
-- TOC entry 274 (class 1259 OID 763370)
-- Name: data_error_sites_with_no_primary_caretaker; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_error_sites_with_no_primary_caretaker AS
 SELECT name AS site,
    primary_caretaker_id AS primary_caretaker
   FROM public.site
  WHERE ((primary_caretaker_id IS NULL) AND (lower(name) <> 'wild tree unknown to tacf'::text) AND (lower(name) <> 'wild tree known to tacf'::text))
  ORDER BY name;


ALTER VIEW public.data_error_sites_with_no_primary_caretaker OWNER TO neondb_owner;

--
-- TOC entry 5676 (class 0 OID 0)
-- Dependencies: 274
-- Name: VIEW data_error_sites_with_no_primary_caretaker; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_error_sites_with_no_primary_caretaker IS 'Sites with no primary caretaker';


--
-- TOC entry 275 (class 1259 OID 763374)
-- Name: data_error_sites_with_no_site_url; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_error_sites_with_no_site_url AS
 SELECT name AS site,
    url AS site_url
   FROM public.site
  WHERE ((url IS NULL) AND (lower(name) <> 'wild tree unknown to tacf'::text) AND (lower(name) <> 'wild tree known to tacf'::text))
  ORDER BY name;


ALTER VIEW public.data_error_sites_with_no_site_url OWNER TO neondb_owner;

--
-- TOC entry 5677 (class 0 OID 0)
-- Dependencies: 275
-- Name: VIEW data_error_sites_with_no_site_url; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_error_sites_with_no_site_url IS 'Sites with no URL';


--
-- TOC entry 276 (class 1259 OID 763378)
-- Name: data_error_sites_with_no_trees; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_error_sites_with_no_trees AS
 SELECT s.name AS site_name
   FROM (public.site s
     LEFT JOIN public.tree t ON ((s.id = t.site_id)))
  WHERE (t.site_id IS NULL)
  ORDER BY s.name;


ALTER VIEW public.data_error_sites_with_no_trees OWNER TO neondb_owner;

--
-- TOC entry 5678 (class 0 OID 0)
-- Dependencies: 276
-- Name: VIEW data_error_sites_with_no_trees; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_error_sites_with_no_trees IS 'Sites with no trees';


--
-- TOC entry 349 (class 1259 OID 1335296)
-- Name: data_error_trees_with_gps_approximated; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_error_trees_with_gps_approximated AS
 SELECT s.name AS site,
    t.tag_id,
    t.longitude,
    t.latitude,
    t.geog AS gis_map_view,
    t.gps_locked
   FROM (public.tree t
     JOIN public.site s ON ((t.site_id = s.id)))
  WHERE ((t.gps_locked = false) AND (t.longitude IS NOT NULL) AND (t.latitude IS NOT NULL))
  ORDER BY s.name, t.tag_id;


ALTER VIEW public.data_error_trees_with_gps_approximated OWNER TO neondb_owner;

--
-- TOC entry 5679 (class 0 OID 0)
-- Dependencies: 349
-- Name: VIEW data_error_trees_with_gps_approximated; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_error_trees_with_gps_approximated IS 'Trees with estimated longitude and latitude data';


--
-- TOC entry 350 (class 1259 OID 1335301)
-- Name: data_error_trees_with_no_elevation; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_error_trees_with_no_elevation AS
 SELECT s.name AS site,
    t.tag_id,
    t.longitude,
    t.latitude,
    t.elevation_in_feet AS tree_elevation
   FROM (public.tree t
     JOIN public.site s ON ((t.site_id = s.id)))
  WHERE (t.elevation_in_feet IS NULL)
  ORDER BY s.name, t.tag_id;


ALTER VIEW public.data_error_trees_with_no_elevation OWNER TO neondb_owner;

--
-- TOC entry 5680 (class 0 OID 0)
-- Dependencies: 350
-- Name: VIEW data_error_trees_with_no_elevation; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_error_trees_with_no_elevation IS 'Trees with no elevation';


--
-- TOC entry 351 (class 1259 OID 1335306)
-- Name: data_error_trees_with_no_gps; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_error_trees_with_no_gps AS
 SELECT s.name AS site,
    t.tag_id,
    t.longitude,
    t.latitude
   FROM (public.tree t
     JOIN public.site s ON ((t.site_id = s.id)))
  WHERE ((t.longitude IS NULL) OR (t.latitude IS NULL))
  ORDER BY s.name, t.tag_id;


ALTER VIEW public.data_error_trees_with_no_gps OWNER TO neondb_owner;

--
-- TOC entry 5681 (class 0 OID 0)
-- Dependencies: 351
-- Name: VIEW data_error_trees_with_no_gps; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_error_trees_with_no_gps IS 'Trees with no longitude and latitude data';


--
-- TOC entry 352 (class 1259 OID 1335311)
-- Name: data_error_trees_with_no_mother_or_father; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_error_trees_with_no_mother_or_father AS
 SELECT s.name AS site_name,
    t.tag_id,
    p1.parent AS mother_tree,
    p2.parent AS father_tree
   FROM (((public.tree t
     JOIN public.site s ON ((t.site_id = s.id)))
     LEFT JOIN public.tree_parent_type p1 ON ((t.mother_tree_id = p1.id)))
     LEFT JOIN public.tree_parent_type p2 ON ((t.father_tree_id = p2.id)))
  WHERE (((t.mother_tree_id IS NULL) OR (t.father_tree_id IS NULL)) AND (lower(s.name) <> 'wild tree unknown to tacf'::text) AND (lower(s.name) <> 'wild tree known to tacf'::text))
  ORDER BY s.name, t.tag_id;


ALTER VIEW public.data_error_trees_with_no_mother_or_father OWNER TO neondb_owner;

--
-- TOC entry 5682 (class 0 OID 0)
-- Dependencies: 352
-- Name: VIEW data_error_trees_with_no_mother_or_father; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_error_trees_with_no_mother_or_father IS 'Trees with no mother or no father tree';


--
-- TOC entry 353 (class 1259 OID 1335316)
-- Name: data_error_trees_with_no_planting_method; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_error_trees_with_no_planting_method AS
 SELECT s.name AS site,
    t.tag_id
   FROM (public.tree t
     JOIN public.site s ON ((t.site_id = s.id)))
  WHERE ((t.planting_method_id IS NULL) AND (s.name !~~ 'Wild%'::text))
  ORDER BY s.name, t.tag_id;


ALTER VIEW public.data_error_trees_with_no_planting_method OWNER TO neondb_owner;

--
-- TOC entry 5683 (class 0 OID 0)
-- Dependencies: 353
-- Name: VIEW data_error_trees_with_no_planting_method; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_error_trees_with_no_planting_method IS 'Trees with no planting method';


--
-- TOC entry 354 (class 1259 OID 1335321)
-- Name: data_error_trees_with_no_primary_caretaker; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_error_trees_with_no_primary_caretaker AS
 SELECT s.name AS site,
    t.tag_id,
    ((v.first_name || ' '::text) || v.last_name) AS primary_caretaker
   FROM ((public.tree t
     JOIN public.site s ON ((t.site_id = s.id)))
     LEFT JOIN public.volunteer v ON ((t.primary_caretaker_id = v.id)))
  WHERE ((t.primary_caretaker_id IS NULL) AND (lower(s.name) <> 'wild tree unknown to tacf'::text) AND (lower(s.name) <> 'wild tree known to tacf'::text))
  ORDER BY s.name, t.tag_id;


ALTER VIEW public.data_error_trees_with_no_primary_caretaker OWNER TO neondb_owner;

--
-- TOC entry 5684 (class 0 OID 0)
-- Dependencies: 354
-- Name: VIEW data_error_trees_with_no_primary_caretaker; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_error_trees_with_no_primary_caretaker IS 'Trees with no primary caretaker';


--
-- TOC entry 355 (class 1259 OID 1335327)
-- Name: data_error_trees_with_no_tag_info; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_error_trees_with_no_tag_info AS
 SELECT s.name AS site,
    t.tag_id,
    t.tag_info
   FROM (public.tree t
     JOIN public.site s ON ((t.site_id = s.id)))
  WHERE ((t.tag_info IS NULL) AND (lower(s.name) <> 'wild tree unknown to tacf'::text) AND (lower(s.name) <> 'wild tree known to tacf'::text))
  ORDER BY s.name, t.tag_id;


ALTER VIEW public.data_error_trees_with_no_tag_info OWNER TO neondb_owner;

--
-- TOC entry 5685 (class 0 OID 0)
-- Dependencies: 355
-- Name: VIEW data_error_trees_with_no_tag_info; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_error_trees_with_no_tag_info IS 'Trees with no tag_info';


--
-- TOC entry 356 (class 1259 OID 1335332)
-- Name: data_error_trees_with_no_tag_photo; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_error_trees_with_no_tag_photo AS
 SELECT s.name AS site,
    t.tag_id
   FROM ((public.tree t
     JOIN public.site s ON ((t.site_id = s.id)))
     LEFT JOIN public.tree_photo tp ON (((t.id = tp.tree_id) AND (tp.tag_photo = true))))
  WHERE ((tp.id IS NULL) AND (lower(s.name) <> 'wild tree unknown to tacf'::text) AND (lower(s.name) <> 'wild tree known to tacf'::text))
  ORDER BY s.name, t.tag_id;


ALTER VIEW public.data_error_trees_with_no_tag_photo OWNER TO neondb_owner;

--
-- TOC entry 5686 (class 0 OID 0)
-- Dependencies: 356
-- Name: VIEW data_error_trees_with_no_tag_photo; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_error_trees_with_no_tag_photo IS 'Trees with no tag photo';


--
-- TOC entry 357 (class 1259 OID 1335337)
-- Name: data_error_volunteers_with_no_email; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_error_volunteers_with_no_email AS
 SELECT first_name,
    last_name,
    email
   FROM public.volunteer
  WHERE (email ~~ '%UNKNOWN%'::text)
  ORDER BY first_name, last_name;


ALTER VIEW public.data_error_volunteers_with_no_email OWNER TO neondb_owner;

--
-- TOC entry 5687 (class 0 OID 0)
-- Dependencies: 357
-- Name: VIEW data_error_volunteers_with_no_email; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_error_volunteers_with_no_email IS 'Volunteers with temporary (non-valid) email addresses';


--
-- TOC entry 277 (class 1259 OID 763417)
-- Name: data_error_volunteers_with_no_hometown; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_error_volunteers_with_no_hometown AS
 SELECT first_name,
    last_name,
    email,
    town_id AS hometown
   FROM public.volunteer
  WHERE (town_id IS NULL)
  ORDER BY first_name, last_name;


ALTER VIEW public.data_error_volunteers_with_no_hometown OWNER TO neondb_owner;

--
-- TOC entry 5688 (class 0 OID 0)
-- Dependencies: 277
-- Name: VIEW data_error_volunteers_with_no_hometown; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_error_volunteers_with_no_hometown IS 'Volunteers with no home town';


--
-- TOC entry 278 (class 1259 OID 763421)
-- Name: data_error_volunteers_with_no_phone; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_error_volunteers_with_no_phone AS
 SELECT v.first_name,
    v.last_name,
    v.email
   FROM (public.volunteer v
     LEFT JOIN public.volunteer_phone vp ON ((v.id = vp.volunteer_id)))
  WHERE (vp.id IS NULL)
  ORDER BY v.first_name, v.last_name;


ALTER VIEW public.data_error_volunteers_with_no_phone OWNER TO neondb_owner;

--
-- TOC entry 5689 (class 0 OID 0)
-- Dependencies: 278
-- Name: VIEW data_error_volunteers_with_no_phone; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_error_volunteers_with_no_phone IS 'Volunteers with no known phone number';


--
-- TOC entry 328 (class 1259 OID 1146880)
-- Name: data_export_epicollect_tree_parent_type; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_export_epicollect_tree_parent_type AS
 SELECT parent AS "Mother Father Tree List"
   FROM public.tree_parent_type
  ORDER BY (parent = 'Open Pollination'::text) DESC, parent;


ALTER VIEW public.data_export_epicollect_tree_parent_type OWNER TO neondb_owner;

--
-- TOC entry 5690 (class 0 OID 0)
-- Dependencies: 328
-- Name: VIEW data_export_epicollect_tree_parent_type; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_export_epicollect_tree_parent_type IS 'Export tree_parent_type as CSV file to load into EpiCollect CAM Tree Maintenance form';


--
-- TOC entry 279 (class 1259 OID 763429)
-- Name: data_export_epicollect_volunteer_email; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.data_export_epicollect_volunteer_email AS
 SELECT email AS "EpiCollect Collectors"
   FROM public.volunteer
  WHERE ((email <> 'kimcolson.sebago@gmail.com'::text) AND (email <> 'ken.rosenberry@gmail.com'::text))
  ORDER BY email;


ALTER VIEW public.data_export_epicollect_volunteer_email OWNER TO neondb_owner;

--
-- TOC entry 5691 (class 0 OID 0)
-- Dependencies: 279
-- Name: VIEW data_export_epicollect_volunteer_email; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.data_export_epicollect_volunteer_email IS 'Export volunteer_email as CSV file to load into EpiCollect CAM Tree Maintenance form';


--
-- TOC entry 280 (class 1259 OID 763438)
-- Name: docs_web_link; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.docs_web_link (
    id integer CONSTRAINT docs_web_links_id_not_null NOT NULL,
    title text CONSTRAINT docs_web_links_title_not_null NOT NULL,
    link text CONSTRAINT docs_web_links_link_not_null NOT NULL
);


ALTER TABLE public.docs_web_link OWNER TO neondb_owner;

--
-- TOC entry 5692 (class 0 OID 0)
-- Dependencies: 280
-- Name: TABLE docs_web_link; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.docs_web_link IS 'Helpful web links';


--
-- TOC entry 5693 (class 0 OID 0)
-- Dependencies: 280
-- Name: COLUMN docs_web_link.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.docs_web_link.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5694 (class 0 OID 0)
-- Dependencies: 280
-- Name: COLUMN docs_web_link.title; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.docs_web_link.title IS 'Short title';


--
-- TOC entry 5695 (class 0 OID 0)
-- Dependencies: 280
-- Name: COLUMN docs_web_link.link; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.docs_web_link.link IS 'The URL';


--
-- TOC entry 281 (class 1259 OID 763446)
-- Name: docs_web_links_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.docs_web_link ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.docs_web_links_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 282 (class 1259 OID 763447)
-- Name: epicollect_import_date; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.epicollect_import_date (
    epicollect_project text NOT NULL,
    date date NOT NULL
);


ALTER TABLE public.epicollect_import_date OWNER TO neondb_owner;

--
-- TOC entry 5696 (class 0 OID 0)
-- Dependencies: 282
-- Name: TABLE epicollect_import_date; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.epicollect_import_date IS 'Epicollect Import Dates from running Python programs';


--
-- TOC entry 5697 (class 0 OID 0)
-- Dependencies: 282
-- Name: COLUMN epicollect_import_date.epicollect_project; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.epicollect_import_date.epicollect_project IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5698 (class 0 OID 0)
-- Dependencies: 282
-- Name: COLUMN epicollect_import_date.date; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.epicollect_import_date.date IS 'The date each project was last processed';


--
-- TOC entry 283 (class 1259 OID 763454)
-- Name: epicollect_record_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.epicollect_record_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.epicollect_record_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 284 (class 1259 OID 763455)
-- Name: hub_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.hub ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.hub_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 285 (class 1259 OID 763456)
-- Name: organization_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.organization ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.organization_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 286 (class 1259 OID 763457)
-- Name: phone_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.phone_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.phone_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 329 (class 1259 OID 1204224)
-- Name: public_cam_hubs; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.public_cam_hubs AS
 SELECT h.name AS hub,
    ((v.first_name || ' '::text) || v.last_name) AS captain,
    ((vv.first_name || ' '::text) || vv.last_name) AS lieutenant,
    h.latitude,
    h.longitude
   FROM ((public.hub h
     LEFT JOIN public.volunteer v ON ((h.captain_id = v.id)))
     LEFT JOIN public.volunteer vv ON ((h.lieutenant_id = vv.id)))
  ORDER BY h.name;


ALTER VIEW public.public_cam_hubs OWNER TO neondb_owner;

--
-- TOC entry 5699 (class 0 OID 0)
-- Dependencies: 329
-- Name: VIEW public_cam_hubs; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.public_cam_hubs IS 'A sanitized (no email addresses) view of the hub table';


--
-- TOC entry 325 (class 1259 OID 1032192)
-- Name: public_cam_orgs; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.public_cam_orgs AS
 SELECT o.code AS org_code,
    o.name AS organization,
    ((v.first_name || ' '::text) || v.last_name) AS contact
   FROM (public.organization o
     LEFT JOIN public.volunteer v ON ((o.volunteer_id = v.id)))
  ORDER BY o.name;


ALTER VIEW public.public_cam_orgs OWNER TO neondb_owner;

--
-- TOC entry 5700 (class 0 OID 0)
-- Dependencies: 325
-- Name: VIEW public_cam_orgs; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.public_cam_orgs IS 'A sanitized (no email addresses) view of the organization table';


--
-- TOC entry 330 (class 1259 OID 1204229)
-- Name: public_cam_sites; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.public_cam_sites AS
 SELECT s.name AS site,
    t.name AS town,
    h.name AS hub,
    o.code AS org_code,
    o.name AS organization,
    s.url AS site_url,
    s.location AS site_location,
    s.location_note,
    ((v1.first_name || ' '::text) || v1.last_name) AS contact,
    ((v2.first_name || ' '::text) || v2.last_name) AS primary_caretaker,
    ((v3.first_name || ' '::text) || v3.last_name) AS secondary_caretaker,
    first_tree.latitude,
    first_tree.longitude
   FROM ((((((((public.site s
     LEFT JOIN public.site_hub sh ON ((s.id = sh.site_id)))
     LEFT JOIN public.hub h ON ((sh.hub_id = h.id)))
     LEFT JOIN public.organization o ON ((s.organization_id = o.id)))
     LEFT JOIN public.town t ON ((s.town_id = t.id)))
     LEFT JOIN public.volunteer v1 ON ((s.volunteer_id = v1.id)))
     LEFT JOIN public.volunteer v2 ON ((s.primary_caretaker_id = v2.id)))
     LEFT JOIN public.volunteer v3 ON ((s.secondary_caretaker_id = v3.id)))
     LEFT JOIN LATERAL ( SELECT tr.longitude,
            tr.latitude
           FROM public.tree tr
          WHERE ((tr.site_id = s.id) AND (tr.geog IS NOT NULL) AND (lower(s.name) <> 'wild tree known to tacf'::text) AND (lower(s.name) <> 'wild tree unknown to tacf'::text))
          ORDER BY tr.tag_id
         LIMIT 1) first_tree ON (true))
  ORDER BY o.code, s.name;


ALTER VIEW public.public_cam_sites OWNER TO neondb_owner;

--
-- TOC entry 5701 (class 0 OID 0)
-- Dependencies: 330
-- Name: VIEW public_cam_sites; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.public_cam_sites IS 'A sanitized (no email addresses) view of the sites table';


--
-- TOC entry 358 (class 1259 OID 1335341)
-- Name: public_cam_tree_photos; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.public_cam_tree_photos AS
 SELECT s.name AS "Site",
    t.tag_id AS "Tag ID",
    tp.date AS "Date",
    tp.tag_photo AS "Tag Photo",
    ('https://five.epicollect.net/api/internal/media/cam-tree-maintenance?type=photo&format=entry_original&name='::text || tp.filename) AS "Photo URL"
   FROM ((public.tree_photo tp
     LEFT JOIN public.tree t ON ((tp.tree_id = t.id)))
     LEFT JOIN public.site s ON ((t.site_id = s.id)))
  ORDER BY s.name, t.tag_id, tp.date;


ALTER VIEW public.public_cam_tree_photos OWNER TO neondb_owner;

--
-- TOC entry 5702 (class 0 OID 0)
-- Dependencies: 358
-- Name: VIEW public_cam_tree_photos; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.public_cam_tree_photos IS 'Public view of the tree_photos table.';


--
-- TOC entry 364 (class 1259 OID 1392650)
-- Name: public_cam_tree_tags; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.public_cam_tree_tags AS
 SELECT t.tag_id,
    ((v.first_name || ' '::text) || v.last_name) AS created_by,
    t.date AS date_tag_created,
    p1.parent AS mother_tree,
    t.mother_tree_other,
    p2.parent AS father_tree,
    t.father_tree_other,
    t.parent_tree_note
   FROM (((public.tree_tag t
     LEFT JOIN public.tree_parent_type p1 ON ((t.mother_tree_id = p1.id)))
     LEFT JOIN public.tree_parent_type p2 ON ((t.father_tree_id = p2.id)))
     LEFT JOIN public.volunteer v ON ((t.volunteer_id = v.id)))
  ORDER BY t.tag_id;


ALTER VIEW public.public_cam_tree_tags OWNER TO neondb_owner;

--
-- TOC entry 359 (class 1259 OID 1335346)
-- Name: public_cam_trees; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.public_cam_trees AS
 SELECT s.name AS site,
    t.tag_id,
    town.name AS town,
    h.name AS hub,
    o.code AS cam_org,
    t.date AS "date_planted_or_observed(wild)",
    ((v1.first_name || ' '::text) || v1.last_name) AS planted_by,
    COALESCE(NULLIF(TRIM(BOTH FROM concat(v2.first_name, ' ', v2.last_name)), ''::text), NULLIF(TRIM(BOTH FROM concat(v_site_primary.first_name, ' ', v_site_primary.last_name)), ''::text)) AS primary_caretaker,
    COALESCE(NULLIF(TRIM(BOTH FROM concat(v3.first_name, ' ', v3.last_name)), ''::text), NULLIF(TRIM(BOTH FROM concat(v_site_secondary.first_name, ' ', v_site_secondary.last_name)), ''::text)) AS secondary_caretaker,
    ctlh.latest_health,
    ctlh.latest_health_date,
    ctlhe.latest_height_in_inches,
    ((((floor((ctlhe.latest_height_in_inches / (12)::numeric)))::integer || ' ft '::text) || (round((ctlhe.latest_height_in_inches % (12)::numeric)))::integer) || ' in'::text) AS latest_height,
    ctlhe.latest_height_date,
    ctlw.latest_water_date,
    ctlf.latest_fertilize_date,
    ctln.latest_nuts AS nuts_present,
    ctln.latest_nuts_date,
    t.latitude,
    t.longitude,
    round(t.elevation_in_feet) AS elevation_in_feet,
    tapt.access_path,
    talt.access_level,
    tamt.access_method,
    t.access_note,
    tft.form,
    tpmt.planting_method,
    t.wire_fence,
    COALESCE(p1.parent, p1_tag.parent) AS mother_tree,
    COALESCE(t.mother_tree_other, tt.mother_tree_other) AS mother_tree_other,
    COALESCE(p2.parent, p2_tag.parent) AS father_tree,
    COALESCE(t.father_tree_other, tt.father_tree_other) AS father_tree_other,
    COALESCE(t.parent_tree_note, tt.parent_tree_note) AS parent_tree_note,
    t.note
   FROM (((((((((((((((((((((((((public.tree t
     LEFT JOIN public.tree_parent_type p1 ON ((t.mother_tree_id = p1.id)))
     LEFT JOIN public.tree_parent_type p2 ON ((t.father_tree_id = p2.id)))
     LEFT JOIN public.site s ON ((t.site_id = s.id)))
     LEFT JOIN public.site_hub sh ON ((s.id = sh.site_id)))
     LEFT JOIN public.hub h ON ((sh.hub_id = h.id)))
     LEFT JOIN public.town town ON ((s.town_id = town.id)))
     LEFT JOIN public.organization o ON ((s.organization_id = o.id)))
     LEFT JOIN public.volunteer v1 ON ((t.volunteer_id = v1.id)))
     LEFT JOIN public.volunteer v2 ON ((t.primary_caretaker_id = v2.id)))
     LEFT JOIN public.volunteer v3 ON ((t.secondary_caretaker_id = v3.id)))
     LEFT JOIN public.volunteer v_site_primary ON ((s.primary_caretaker_id = v_site_primary.id)))
     LEFT JOIN public.volunteer v_site_secondary ON ((s.secondary_caretaker_id = v_site_secondary.id)))
     LEFT JOIN public.tree_access_path_type tapt ON ((t.access_path_id = tapt.id)))
     LEFT JOIN public.tree_access_level_type talt ON ((t.access_level_id = talt.id)))
     LEFT JOIN public.tree_access_method_type tamt ON ((t.access_method_id = tamt.id)))
     LEFT JOIN public.tree_form_type tft ON ((t.form_id = tft.id)))
     LEFT JOIN public.tree_planting_method_type tpmt ON ((t.planting_method_id = tpmt.id)))
     LEFT JOIN public.tree_tag tt ON ((t.tag_id = tt.tag_id)))
     LEFT JOIN public.tree_parent_type p1_tag ON ((tt.mother_tree_id = p1_tag.id)))
     LEFT JOIN public.tree_parent_type p2_tag ON ((tt.father_tree_id = p2_tag.id)))
     LEFT JOIN public.cam_tree_latest_health ctlh ON (((s.name = ctlh.site) AND (t.tag_id = ctlh.tag_id))))
     LEFT JOIN public.cam_tree_latest_height ctlhe ON (((s.name = ctlhe.site) AND (t.tag_id = ctlhe.tag_id))))
     LEFT JOIN public.cam_tree_latest_water ctlw ON (((s.name = ctlw.site) AND (t.tag_id = ctlw.tag_id))))
     LEFT JOIN public.cam_tree_latest_fertilize ctlf ON (((s.name = ctlf.site) AND (t.tag_id = ctlf.tag_id))))
     LEFT JOIN public.cam_tree_latest_nuts ctln ON (((s.name = ctln.site) AND (t.tag_id = ctln.tag_id))))
  ORDER BY s.name, t.tag_id;


ALTER VIEW public.public_cam_trees OWNER TO neondb_owner;

--
-- TOC entry 5703 (class 0 OID 0)
-- Dependencies: 359
-- Name: VIEW public_cam_trees; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.public_cam_trees IS 'A sanitized (no email addresses) view of the trees table';


--
-- TOC entry 331 (class 1259 OID 1253386)
-- Name: public_cam_volunteers; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.public_cam_volunteers AS
 SELECT v.first_name,
    v.last_name,
    ((v.first_name || ' '::text) || v.last_name) AS volunteer,
    v.email,
    v.title,
    vst.status,
    regexp_replace(vp1.number, '(\d{3})(\d{3})(\d{4})'::text, '(\1) \2-\3'::text) AS cell_phone,
    regexp_replace(vp2.number, '(\d{3})(\d{3})(\d{4})'::text, '(\1) \2-\3'::text) AS work_phone,
    regexp_replace(vp3.number, '(\d{3})(\d{3})(\d{4})'::text, '(\1) \2-\3'::text) AS home_phone,
    t.name AS town,
    s.code AS state,
    s.name AS state_name
   FROM ((((((public.volunteer v
     LEFT JOIN public.volunteer_status_type vst ON ((v.status_id = vst.id)))
     LEFT JOIN public.town t ON ((v.town_id = t.id)))
     LEFT JOIN public.state s ON (((t.state_code)::text = (s.code)::text)))
     LEFT JOIN public.volunteer_phone vp1 ON (((vp1.volunteer_id = v.id) AND (vp1.phone_type_id = ( SELECT phone_type.id
           FROM public.phone_type
          WHERE (phone_type.label = 'cell'::text))))))
     LEFT JOIN public.volunteer_phone vp2 ON (((vp2.volunteer_id = v.id) AND (vp2.phone_type_id = ( SELECT phone_type.id
           FROM public.phone_type
          WHERE (phone_type.label = 'work'::text))))))
     LEFT JOIN public.volunteer_phone vp3 ON (((vp3.volunteer_id = v.id) AND (vp3.phone_type_id = ( SELECT phone_type.id
           FROM public.phone_type
          WHERE (phone_type.label = 'home'::text))))))
  ORDER BY v.first_name, v.last_name;


ALTER VIEW public.public_cam_volunteers OWNER TO neondb_owner;

--
-- TOC entry 5704 (class 0 OID 0)
-- Dependencies: 331
-- Name: VIEW public_cam_volunteers; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.public_cam_volunteers IS 'Public view of the volunteers table.';


--
-- TOC entry 326 (class 1259 OID 1056768)
-- Name: public_parent_trees; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.public_parent_trees AS
 SELECT parent AS parent_tree
   FROM public.tree_parent_type
  ORDER BY (parent = 'Open Pollination'::text) DESC, parent;


ALTER VIEW public.public_parent_trees OWNER TO neondb_owner;

--
-- TOC entry 5705 (class 0 OID 0)
-- Dependencies: 326
-- Name: VIEW public_parent_trees; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.public_parent_trees IS 'A sanitized (no email addresses) view of parent trees';


--
-- TOC entry 360 (class 1259 OID 1335356)
-- Name: public_site_visit; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.public_site_visit AS
 SELECT s.name AS "Site",
    t.tag_id AS "Tag ID",
    t.date AS "Date Planted",
    ctlh.latest_health AS "Health",
    tapt.access_path AS "Access Path",
    talt.access_level AS "Access Level",
    t.gps_locked AS "GPS Locked",
    tpmt.planting_method AS "Planting Method",
    t.wire_fence AS "Wire Fence",
    COALESCE(p1.parent, p1_tag.parent) AS "Mother Tree",
    COALESCE(p2.parent, p2_tag.parent) AS "Father Tree",
    COALESCE(t.parent_tree_note, tt.parent_tree_note) AS "Parent Tree Note",
    t.note AS "Note"
   FROM (((((((((((public.tree t
     LEFT JOIN public.tree_parent_type p1 ON ((t.mother_tree_id = p1.id)))
     LEFT JOIN public.tree_parent_type p2 ON ((t.father_tree_id = p2.id)))
     LEFT JOIN public.site s ON ((t.site_id = s.id)))
     LEFT JOIN public.tree_access_path_type tapt ON ((t.access_path_id = tapt.id)))
     LEFT JOIN public.tree_access_level_type talt ON ((t.access_level_id = talt.id)))
     LEFT JOIN public.tree_form_type tft ON ((t.form_id = tft.id)))
     LEFT JOIN public.tree_planting_method_type tpmt ON ((t.planting_method_id = tpmt.id)))
     LEFT JOIN public.tree_tag tt ON ((t.tag_id = tt.tag_id)))
     LEFT JOIN public.tree_parent_type p1_tag ON ((tt.mother_tree_id = p1_tag.id)))
     LEFT JOIN public.tree_parent_type p2_tag ON ((tt.father_tree_id = p2_tag.id)))
     LEFT JOIN public.cam_tree_latest_health ctlh ON (((s.name = ctlh.site) AND (t.tag_id = ctlh.tag_id))))
  ORDER BY s.name, t.tag_id;


ALTER VIEW public.public_site_visit OWNER TO neondb_owner;

--
-- TOC entry 5706 (class 0 OID 0)
-- Dependencies: 360
-- Name: VIEW public_site_visit; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.public_site_visit IS 'Tree data useful to have printed when performing a site visit';


--
-- TOC entry 327 (class 1259 OID 1105920)
-- Name: public_sites_hubs; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.public_sites_hubs AS
 SELECT s.name AS site,
    h.name AS hub
   FROM ((public.site_hub sh
     LEFT JOIN public.site s ON ((sh.site_id = s.id)))
     LEFT JOIN public.hub h ON ((sh.hub_id = h.id)))
  ORDER BY s.name, h.name;


ALTER VIEW public.public_sites_hubs OWNER TO neondb_owner;

--
-- TOC entry 5707 (class 0 OID 0)
-- Dependencies: 327
-- Name: VIEW public_sites_hubs; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.public_sites_hubs IS 'A sanitized (no email addresses) view of what hubs sites are contained in';


--
-- TOC entry 287 (class 1259 OID 763458)
-- Name: site_hub_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.site_hub ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.site_hub_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 288 (class 1259 OID 763459)
-- Name: site_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.site ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.site_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 289 (class 1259 OID 763460)
-- Name: town_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.town ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.town_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 290 (class 1259 OID 763461)
-- Name: tree_access_level_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.tree_access_level_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tree_access_level_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 291 (class 1259 OID 763462)
-- Name: tree_access_method_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.tree_access_method_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tree_access_method_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 292 (class 1259 OID 763463)
-- Name: tree_access_path_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.tree_access_path_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tree_access_path_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 293 (class 1259 OID 763464)
-- Name: tree_care_action_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.tree_care_action ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tree_care_action_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 294 (class 1259 OID 763465)
-- Name: tree_care_action_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.tree_care_action_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tree_care_action_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 295 (class 1259 OID 763466)
-- Name: tree_form_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.tree_form_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tree_form_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 296 (class 1259 OID 763467)
-- Name: tree_health_assesment_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.tree_health_assessment ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tree_health_assesment_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 297 (class 1259 OID 763468)
-- Name: tree_health_nuts_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.tree_health_nuts_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tree_health_nuts_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 298 (class 1259 OID 763469)
-- Name: tree_health_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.tree_health_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tree_health_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 299 (class 1259 OID 763470)
-- Name: tree_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.tree ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tree_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 300 (class 1259 OID 763471)
-- Name: tree_parent_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.tree_parent_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tree_parent_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 301 (class 1259 OID 763472)
-- Name: tree_photo_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.tree_photo ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tree_photo_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 302 (class 1259 OID 763473)
-- Name: tree_planting_method_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.tree_planting_method_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tree_planting_method_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 361 (class 1259 OID 1351680)
-- Name: tree_tag_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.tree_tag ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tree_tag_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 303 (class 1259 OID 763474)
-- Name: user_hkr_tree_photos_for_tag_info_editing; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.user_hkr_tree_photos_for_tag_info_editing AS
 SELECT id,
    tag_photo,
    ('https://five.epicollect.net/api/internal/media/cam-tree-maintenance?type=photo&format=entry_original&name='::text || filename) AS photo,
    filename,
    date_created,
    date_updated
   FROM public.tree_photo
  ORDER BY tag_photo DESC;


ALTER VIEW public.user_hkr_tree_photos_for_tag_info_editing OWNER TO neondb_owner;

--
-- TOC entry 5708 (class 0 OID 0)
-- Dependencies: 303
-- Name: VIEW user_hkr_tree_photos_for_tag_info_editing; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.user_hkr_tree_photos_for_tag_info_editing IS 'Tree photos with our EpiCollect link and tag_info for easy Kenster editing';


--
-- TOC entry 304 (class 1259 OID 763478)
-- Name: v_pg_show_columns_generated; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.v_pg_show_columns_generated AS
 SELECT table_schema,
    table_name,
    column_name,
    generation_expression
   FROM information_schema.columns
  WHERE ((is_generated)::text = 'ALWAYS'::text);


ALTER VIEW public.v_pg_show_columns_generated OWNER TO neondb_owner;

--
-- TOC entry 5709 (class 0 OID 0)
-- Dependencies: 304
-- Name: VIEW v_pg_show_columns_generated; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.v_pg_show_columns_generated IS 'Database Admin View - Show Generated Columns';


--
-- TOC entry 305 (class 1259 OID 763482)
-- Name: v_pg_show_constraints; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.v_pg_show_constraints AS
 SELECT
        CASE
            WHEN (pgc.contype = 'p'::"char") THEN 'PKEY'::text
            WHEN (pgc.contype = 'f'::"char") THEN 'FKEY'::text
            WHEN (pgc.contype = 'n'::"char") THEN 'NOT NULL'::text
            WHEN (pgc.contype = 'c'::"char") THEN 'CHECK'::text
            ELSE 'Other'::text
        END AS constraint_type,
    ccu.table_name,
    ccu.column_name,
    pg_get_constraintdef(pgc.oid) AS constraint_definition,
    cc.table_name AS referring_table_name,
    pgc.conname AS constraint_name
   FROM ((((pg_constraint pgc
     JOIN pg_namespace nsp ON ((nsp.oid = pgc.connamespace)))
     JOIN pg_class cls ON ((pgc.conrelid = cls.oid)))
     LEFT JOIN information_schema.constraint_column_usage ccu ON (((pgc.conname = (ccu.constraint_name)::name) AND (nsp.nspname = (ccu.constraint_schema)::name))))
     LEFT JOIN information_schema.table_constraints cc ON ((pgc.conname = (cc.constraint_name)::name)))
  WHERE ((pgc.connamespace = ('public'::regnamespace)::oid) AND ((ccu.table_name)::name <> 'NULL'::name))
  ORDER BY
        CASE pgc.contype
            WHEN 'p'::"char" THEN 1
            WHEN 'n'::"char" THEN 2
            WHEN 'c'::"char" THEN 3
            WHEN 'f'::"char" THEN 4
            ELSE 5
        END, ccu.table_name, ccu.column_name, (pg_get_constraintdef(pgc.oid)), pgc.conname;


ALTER VIEW public.v_pg_show_constraints OWNER TO neondb_owner;

--
-- TOC entry 5710 (class 0 OID 0)
-- Dependencies: 305
-- Name: VIEW v_pg_show_constraints; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.v_pg_show_constraints IS 'Database Admin View - Show Constraints';


--
-- TOC entry 306 (class 1259 OID 763487)
-- Name: v_pg_show_count_table_rows; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.v_pg_show_count_table_rows AS
 SELECT table_name,
    row_count
   FROM public.camtrees_count_table_rows() camtrees_count_table_rows(table_name, row_count);


ALTER VIEW public.v_pg_show_count_table_rows OWNER TO neondb_owner;

--
-- TOC entry 5711 (class 0 OID 0)
-- Dependencies: 306
-- Name: VIEW v_pg_show_count_table_rows; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.v_pg_show_count_table_rows IS 'Database Admin View - Show number of rows in all Tables';


--
-- TOC entry 307 (class 1259 OID 763491)
-- Name: v_pg_show_count_view_rows; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.v_pg_show_count_view_rows AS
 SELECT view_schema,
    view_name,
    row_count
   FROM public.camtrees_count_view_rows() camtrees_count_view_rows(view_schema, view_name, row_count);


ALTER VIEW public.v_pg_show_count_view_rows OWNER TO neondb_owner;

--
-- TOC entry 5712 (class 0 OID 0)
-- Dependencies: 307
-- Name: VIEW v_pg_show_count_view_rows; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.v_pg_show_count_view_rows IS 'Database Admin View - Show number of rows in all Views';


--
-- TOC entry 308 (class 1259 OID 763495)
-- Name: v_pg_show_functions; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.v_pg_show_functions AS
 SELECT n.nspname AS "Schema",
    u.rolname AS "Owner",
    p.proname AS "Name",
    pg_get_function_result(p.oid) AS "Result data type",
    pg_get_function_arguments(p.oid) AS "Argument data types"
   FROM ((pg_proc p
     JOIN pg_roles u ON ((u.oid = p.proowner)))
     LEFT JOIN pg_namespace n ON ((n.oid = p.pronamespace)))
  WHERE (pg_function_is_visible(p.oid) AND (n.nspname = 'public'::name) AND (u.rolname = CURRENT_USER));


ALTER VIEW public.v_pg_show_functions OWNER TO neondb_owner;

--
-- TOC entry 5713 (class 0 OID 0)
-- Dependencies: 308
-- Name: VIEW v_pg_show_functions; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.v_pg_show_functions IS 'Database Admin View - Show Functions';


--
-- TOC entry 309 (class 1259 OID 763500)
-- Name: v_pg_show_indexes; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.v_pg_show_indexes AS
 SELECT split_part((indexname)::text, '_'::text, '-1'::integer) AS index_type,
    tablename,
    indexname,
    indexdef
   FROM pg_indexes
  WHERE (schemaname = 'public'::name)
  ORDER BY (split_part((indexname)::text, '_'::text, '-1'::integer)), tablename, indexname;


ALTER VIEW public.v_pg_show_indexes OWNER TO neondb_owner;

--
-- TOC entry 5714 (class 0 OID 0)
-- Dependencies: 309
-- Name: VIEW v_pg_show_indexes; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.v_pg_show_indexes IS 'Database Admin View - Show Indexes';


--
-- TOC entry 310 (class 1259 OID 763504)
-- Name: v_pg_show_sequences; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.v_pg_show_sequences AS
 SELECT relname
   FROM pg_class
  WHERE (relkind = 'S'::"char")
  ORDER BY relname;


ALTER VIEW public.v_pg_show_sequences OWNER TO neondb_owner;

--
-- TOC entry 5715 (class 0 OID 0)
-- Dependencies: 310
-- Name: VIEW v_pg_show_sequences; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.v_pg_show_sequences IS 'Database Admin View - Show Sequences';


--
-- TOC entry 311 (class 1259 OID 763508)
-- Name: v_pg_show_table_ownership; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.v_pg_show_table_ownership AS
 SELECT schemaname,
    tablename,
    tableowner
   FROM pg_tables
  WHERE ((schemaname <> ALL (ARRAY['pg_catalog'::name, 'information_schema'::name])) AND (schemaname !~~ 'pg_toast%'::text))
  ORDER BY schemaname, tablename;


ALTER VIEW public.v_pg_show_table_ownership OWNER TO neondb_owner;

--
-- TOC entry 5716 (class 0 OID 0)
-- Dependencies: 311
-- Name: VIEW v_pg_show_table_ownership; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.v_pg_show_table_ownership IS 'Database Admin View - Show Table ownership';


--
-- TOC entry 312 (class 1259 OID 763512)
-- Name: v_pg_show_triggers; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.v_pg_show_triggers AS
 SELECT event_object_table AS table_name,
    trigger_name
   FROM information_schema.triggers
  GROUP BY event_object_table, trigger_name
  ORDER BY event_object_table, trigger_name;


ALTER VIEW public.v_pg_show_triggers OWNER TO neondb_owner;

--
-- TOC entry 5717 (class 0 OID 0)
-- Dependencies: 312
-- Name: VIEW v_pg_show_triggers; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.v_pg_show_triggers IS 'Database Admin View - Show Triggers';


--
-- TOC entry 313 (class 1259 OID 763516)
-- Name: v_pg_show_unique_indexes; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.v_pg_show_unique_indexes AS
 SELECT tablename,
    indexname,
    indexdef
   FROM pg_indexes
  WHERE ((schemaname = 'public'::name) AND (indexname !~~ '%_pkey'::text))
  ORDER BY tablename, indexname;


ALTER VIEW public.v_pg_show_unique_indexes OWNER TO neondb_owner;

--
-- TOC entry 5718 (class 0 OID 0)
-- Dependencies: 313
-- Name: VIEW v_pg_show_unique_indexes; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.v_pg_show_unique_indexes IS 'Database Admin View - Show Unique Indexes';


--
-- TOC entry 314 (class 1259 OID 763520)
-- Name: v_pg_show_user_membership; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.v_pg_show_user_membership AS
 SELECT rolname,
    ARRAY( SELECT b.rolname
           FROM (pg_auth_members m
             JOIN pg_roles b ON ((m.roleid = b.oid)))
          WHERE (m.member = r.oid)) AS memberof
   FROM pg_roles r
  WHERE (rolname <> ALL (ARRAY['pg_signal_backend'::name, 'rds_iam'::name, 'rds_replication'::name, 'rds_superuser'::name, 'rdsadmin'::name, 'rdsrepladmin'::name]))
  ORDER BY rolname;


ALTER VIEW public.v_pg_show_user_membership OWNER TO neondb_owner;

--
-- TOC entry 5719 (class 0 OID 0)
-- Dependencies: 314
-- Name: VIEW v_pg_show_user_membership; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.v_pg_show_user_membership IS 'Database Admin View - Show User membership';


--
-- TOC entry 315 (class 1259 OID 763525)
-- Name: v_pg_show_user_roles; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.v_pg_show_user_roles AS
 SELECT rolname AS username,
    rolsuper AS is_superuser,
    rolcreaterole AS can_create_role,
    rolcreatedb AS can_create_db,
    rolcanlogin AS can_login,
    rolvaliduntil AS password_expires,
    rolinherit AS inherits_privileges,
    rolreplication AS is_replication_role
   FROM pg_roles
  WHERE rolcanlogin
  ORDER BY rolname;


ALTER VIEW public.v_pg_show_user_roles OWNER TO neondb_owner;

--
-- TOC entry 5720 (class 0 OID 0)
-- Dependencies: 315
-- Name: VIEW v_pg_show_user_roles; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.v_pg_show_user_roles IS 'Database Admin View - Show User roles';


--
-- TOC entry 316 (class 1259 OID 763529)
-- Name: v_pg_show_view_ownership; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.v_pg_show_view_ownership AS
 SELECT schemaname,
    viewname,
    viewowner
   FROM pg_views
  WHERE (schemaname <> ALL (ARRAY['pg_catalog'::name, 'information_schema'::name]))
  ORDER BY schemaname, viewname;


ALTER VIEW public.v_pg_show_view_ownership OWNER TO neondb_owner;

--
-- TOC entry 5721 (class 0 OID 0)
-- Dependencies: 316
-- Name: VIEW v_pg_show_view_ownership; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON VIEW public.v_pg_show_view_ownership IS 'Database Admin View - Show View ownership';


--
-- TOC entry 317 (class 1259 OID 763533)
-- Name: volunteer_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.volunteer ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.volunteer_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 318 (class 1259 OID 763534)
-- Name: volunteer_interest_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.volunteer_interest ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.volunteer_interest_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 319 (class 1259 OID 763535)
-- Name: volunteer_interest_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.volunteer_interest_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.volunteer_interest_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 320 (class 1259 OID 763536)
-- Name: volunteer_phone_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.volunteer_phone ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.volunteer_phone_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 321 (class 1259 OID 763537)
-- Name: volunteer_status_type_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.volunteer_status_type ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.volunteer_status_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 322 (class 1259 OID 763538)
-- Name: z_test_url; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.z_test_url (
    id integer NOT NULL,
    url text,
    excel_url text GENERATED ALWAYS AS ((('=HYPERLINK("'::text || url) || '")'::text)),
    date_created date,
    date_updated date
);


ALTER TABLE public.z_test_url OWNER TO neondb_owner;

--
-- TOC entry 5722 (class 0 OID 0)
-- Dependencies: 322
-- Name: TABLE z_test_url; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON TABLE public.z_test_url IS 'Test table for Kenster to experiment with URL''s and their clickability';


--
-- TOC entry 5723 (class 0 OID 0)
-- Dependencies: 322
-- Name: COLUMN z_test_url.id; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.z_test_url.id IS 'The PostGreSQL unique primary key (generated when the record is created)';


--
-- TOC entry 5724 (class 0 OID 0)
-- Dependencies: 322
-- Name: COLUMN z_test_url.url; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.z_test_url.url IS 'A URL';


--
-- TOC entry 5725 (class 0 OID 0)
-- Dependencies: 322
-- Name: COLUMN z_test_url.excel_url; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.z_test_url.excel_url IS 'The URL format for exporting into Excel';


--
-- TOC entry 5726 (class 0 OID 0)
-- Dependencies: 322
-- Name: COLUMN z_test_url.date_created; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.z_test_url.date_created IS 'The date the record was created';


--
-- TOC entry 5727 (class 0 OID 0)
-- Dependencies: 322
-- Name: COLUMN z_test_url.date_updated; Type: COMMENT; Schema: public; Owner: neondb_owner
--

COMMENT ON COLUMN public.z_test_url.date_updated IS 'The date the record was most recently updated';


--
-- TOC entry 323 (class 1259 OID 763545)
-- Name: z_test_url_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.z_test_url ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.z_test_url_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 5394 (class 0 OID 1507329)
-- Dependencies: 398
-- Data for Name: cc_tree; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree (id, epicollect_uuid, epicollect_created_at, epicollect_uploaded_at, volunteer_id, date, owner_last_name, owner_first_name, owner_phone_number, owner_email, alt_con_last_name, alt_con_first_name, alt_con_phone_number, alt_con_email, viewing_restriction_id, cc_tree_id, tacf_tree_id, treesnap_tree_id, tree_street_address, tree_town_id, longitude, latitude, accuracy_gps_location, gps_locked, elevation_in_feet, how_to_find_tree, access_path_id, access_level_id, classification_id, form_id, large_truck_access, pollination_method_id, harvest_method_id, leaf_collected, leaf_punch_collected, sun_availability_id, tree_density_id, num_trees_nearby, planted_or_wild_id, planted_trees_nearby, note, date_created, date_updated) FROM stdin;
1	1c06c63a-4f38-4062-a0c9-ff8b9ef24283	2026-09-19	2026-11-15	41	2026-09-19	Bates	Jeremy	\N	jbates@gsmaine.org	\N	\N	\N	\N	1	cc-0001	\N	\N	Camp Pondicherry Rd	52	-70.714149	43.997089	8	t	646.325459315	\N	1	1	\N	1	t	1	\N	\N	\N	2	1	\N	1	t	3 stems of equal size. Planted near 001 and 002.	2026-12-29	2026-12-29
2	1d52b042-82e0-4217-84dc-434ad883b24e	2026-10-03	2026-11-09	41	2026-10-03	Hague	Beth	2027149523	\N	\N	\N	\N	\N	\N	cc-0002	\N	\N	376 McWain hill rd	446	-70.66504	44.187782	5	t	820.20997375	\N	5	1	\N	1	t	4	\N	\N	\N	2	1	\N	2	f	BH 001 metal tag	2026-12-29	2026-12-29
3	755ff1fd-1e9a-4b5e-9f27-8fb9438b7276	2026-10-03	2026-11-09	41	2026-10-03	Hague	Beth	2027149523	workingelizabeth@gmail.com	\N	\N	\N	\N	\N	cc-0003	\N	\N	376 376 McWain hill Rd	446	-70.664763	44.187757	5	t	820.20997375	\N	5	1	\N	1	t	4	\N	\N	\N	2	1	\N	2	f	BH 002 metal tag	2026-12-29	2026-12-29
4	0453a5c2-c61b-4a34-9e74-9c8f5687834b	2026-10-16	2026-11-09	37	2026-10-16	Davis	Earle	2078313353	Sflakejake@gmail.com	\N	\N	\N	\N	2	cc-0004	\N	\N	243 Varney Mill Road	468	-70.403969	43.838096	5	t	308.39895013	Pull into circular drive. Tree is right in front of the house.	3	1	\N	1	t	4	4	t	f	1	1	\N	1	f	HKR Comment: Big Trunk Picture	2026-12-29	2026-12-29
5	c67f4d90-cbef-11f1-9736-2fd5db82cf53	2026-10-19	2026-11-09	40	2026-04-26	\N	\N	\N	\N	\N	\N	\N	\N	1	cc-0005	ME-BR004	\N	Camp Pondicherry Road	52	-70.711121	44.000898	4	t	872.70341207	\N	2	2	\N	1	\N	\N	\N	\N	\N	\N	\N	\N	2	\N	(ME-BR004)	2026-12-29	2026-12-29
6	47b86620-cbf1-11f1-9c11-6774255617a7	2026-10-19	2026-11-09	40	2026-06-07	\N	\N	\N	\N	\N	\N	\N	\N	1	cc-0006	\N	\N	180 Lighthouse Road	403	-68.810491	44.467946	4	t	45.93175853	\N	2	1	\N	1	t	4	4	\N	\N	\N	\N	\N	\N	\N	(ME-FP002)	2026-12-29	2026-12-29
7	36dca4f0-cbf2-11f1-a348-533e98592064	2026-10-19	2026-11-09	40	2026-06-07	\N	\N	\N	\N	\N	\N	\N	\N	1	cc-0007	\N	\N	180 Lighthouse Road	403	-68.812141	44.467647	4	t	49.212598425	Near Lighthouse Road parking lot	2	1	\N	1	t	4	4	\N	\N	\N	\N	\N	\N	\N	(ME-FP001)	2026-12-29	2026-12-29
8	ebeeb590-cbf2-11f1-a348-533e98592064	2026-10-19	2026-11-09	40	2026-06-15	\N	\N	\N	\N	\N	\N	\N	\N	1	cc-0008	\N	\N	50 feet off Route 1A	180	-68.844174	44.70203	4	t	49.212598425	50 feet off Route 1A	3	1	\N	2	t	4	4	t	\N	\N	\N	\N	\N	\N	(ME-HA111) Leaf sample collected 6.15.2026 for genetic analysis	2026-12-29	2026-12-29
9	9df226a0-cbf3-11f1-a348-533e98592064	2026-10-19	2026-11-09	40	2026-06-15	Frey	Tom	\N	\N	\N	\N	\N	\N	1	cc-0009	\N	\N	81 Dudley Street	180	-68.82766	44.747681	4	t	59.05511811	\N	3	1	\N	1	t	4	4	\N	\N	\N	\N	\N	\N	\N	(ME-HA222 ) Collected seeds from this tree for several years	2026-12-29	2026-12-29
10	2533da50-cbf4-11f1-a348-533e98592064	2026-10-19	2026-11-09	40	2026-06-16	\N	\N	\N	\N	\N	\N	\N	\N	1	cc-0010	\N	\N	18 Giles Road	352	-69.973896	44.389298	4	t	252.62467191500002	\N	2	2	\N	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	(ME-RD001) Tree is dying of blight in the crown.The crown was living when Mark visited last summer with the Wild Fed film crew	2026-12-29	2026-12-29
11	487acef0-cbf5-11f1-bdb0-fbadb999aaa9	2026-10-19	2026-11-09	40	2025-10-03	\N	\N	\N	\N	\N	\N	\N	\N	1	cc-0011	\N	\N	Camp Pondicherry Road	52	-70.716516	43.997666	4	t	715.22309711	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	2	\N	HKR Comment: Woman admiring tree Picture	2026-12-29	2026-12-29
\.


--
-- TOC entry 5370 (class 0 OID 1441804)
-- Dependencies: 374
-- Data for Name: cc_tree_access_level_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_access_level_type (id, access_level) FROM stdin;
1	easy
2	moderate
3	difficult
\.


--
-- TOC entry 5368 (class 0 OID 1441793)
-- Dependencies: 372
-- Data for Name: cc_tree_access_path_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_access_path_type (id, access_path) FROM stdin;
1	wheelchair accessible trail
2	hiking trail
3	auto road
4	logging road
5	bushwack
\.


--
-- TOC entry 5400 (class 0 OID 1515595)
-- Dependencies: 404
-- Data for Name: cc_tree_blight; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_blight (id, health_assessment_id, blight_id, date_created, date_updated) FROM stdin;
1	4	1	2026-12-29	2026-12-29
2	5	1	2026-12-29	2026-12-29
3	6	1	2026-12-29	2026-12-29
4	7	1	2026-12-29	2026-12-29
5	8	1	2026-12-29	2026-12-29
6	9	1	2026-12-29	2026-12-29
7	10	4	2026-12-29	2026-12-29
\.


--
-- TOC entry 5388 (class 0 OID 1450007)
-- Dependencies: 392
-- Data for Name: cc_tree_blight_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_blight_type (id, blight) FROM stdin;
1	none visible
2	sunken canker(s)
3	swollen canker(s)
4	top of tree missing
\.


--
-- TOC entry 5390 (class 0 OID 1490956)
-- Dependencies: 394
-- Data for Name: cc_tree_classification_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_classification_type (id, classification) FROM stdin;
1	American
2	Hybrid
3	Meadowview Hybrid
\.


--
-- TOC entry 5402 (class 0 OID 1515618)
-- Dependencies: 406
-- Data for Name: cc_tree_damage; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_damage (id, health_assessment_id, damage_id, date_created, date_updated) FROM stdin;
\.


--
-- TOC entry 5384 (class 0 OID 1449985)
-- Dependencies: 388
-- Data for Name: cc_tree_damage_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_damage_type (id, damage) FROM stdin;
1	none
2	branches
3	trunk
\.


--
-- TOC entry 5380 (class 0 OID 1441881)
-- Dependencies: 384
-- Data for Name: cc_tree_density_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_density_type (id, density) FROM stdin;
1	isolated chestnut tree
2	grove of chestnut trees
\.


--
-- TOC entry 5372 (class 0 OID 1441815)
-- Dependencies: 376
-- Data for Name: cc_tree_form_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_form_type (id, form) FROM stdin;
1	straight
2	branching
\.


--
-- TOC entry 5376 (class 0 OID 1441849)
-- Dependencies: 380
-- Data for Name: cc_tree_harvest_method_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_harvest_method_type (id, harvest_method) FROM stdin;
1	pole
2	ladder
3	scissor lift
4	bucket truck
\.


--
-- TOC entry 5396 (class 0 OID 1515521)
-- Dependencies: 400
-- Data for Name: cc_tree_health_assessment; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_health_assessment (id, epicollect_uuid, epicollect_created_at, epicollect_uploaded_at, volunteer_id, date, health_id, peeling_bark, live_crown_ratio, diameter_in_inches, height_in_inches, nuts_present_id, last_years_nuts, catkins, blossoms, note, date_created, date_updated, cc_tree_id) FROM stdin;
1	1c06c63a-4f38-4062-a0c9-ff8b9ef24283	2026-09-19	2026-11-15	41	2026-09-19	1	\N	100	4	20	2	f	\N	\N	3 stems of equal size. Planted near 001 and 002.	2026-12-29	2026-12-29	1
2	1d52b042-82e0-4217-84dc-434ad883b24e	2026-10-03	2026-11-09	41	2026-10-03	2	\N	\N	18	30	3	t	\N	\N	BH 001 metal tag	2026-12-29	2026-12-29	2
3	755ff1fd-1e9a-4b5e-9f27-8fb9438b7276	2026-10-03	2026-11-09	41	2026-10-03	2	\N	\N	17	45	3	t	\N	\N	BH 002 metal tag	2026-12-29	2026-12-29	3
4	0453a5c2-c61b-4a34-9e74-9c8f5687834b	2026-10-16	2026-11-09	37	2026-10-16	1	f	95	26	81	3	t	t	t	HKR Comment: Big Trunk Picture	2026-12-29	2026-12-29	4
5	c67f4d90-cbef-11f1-9736-2fd5db82cf53	2026-10-19	2026-11-09	40	2026-04-26	1	\N	\N	\N	70	2	\N	\N	\N	(ME-BR004)	2026-12-29	2026-12-29	5
6	47b86620-cbf1-11f1-9c11-6774255617a7	2026-10-19	2026-11-09	40	2026-06-07	1	\N	\N	9	35	1	\N	\N	\N	(ME-FP002)	2026-12-29	2026-12-29	6
7	36dca4f0-cbf2-11f1-a348-533e98592064	2026-10-19	2026-11-09	40	2026-06-07	1	\N	\N	15	45	1	\N	\N	\N	(ME-FP001)	2026-12-29	2026-12-29	7
8	ebeeb590-cbf2-11f1-a348-533e98592064	2026-10-19	2026-11-09	40	2026-06-15	1	\N	\N	28	40	1	\N	t	\N	(ME-HA111) Leaf sample collected 6.15.2026 for genetic analysis	2026-12-29	2026-12-29	8
9	9df226a0-cbf3-11f1-a348-533e98592064	2026-10-19	2026-11-09	40	2026-06-15	1	\N	\N	24	75	1	\N	t	\N	(ME-HA222 ) Collected seeds from this tree for several years	2026-12-29	2026-12-29	9
10	2533da50-cbf4-11f1-a348-533e98592064	2026-10-19	2026-11-09	40	2026-06-16	2	\N	\N	28	95	2	\N	t	\N	(ME-RD001) Tree is dying of blight in the crown.The crown was living when Mark visited last summer with the Wild Fed film crew	2026-12-29	2026-12-29	10
11	487acef0-cbf5-11f1-bdb0-fbadb999aaa9	2026-10-19	2026-11-09	40	2025-10-03	1	\N	\N	\N	\N	1	\N	\N	\N	HKR Comment: Woman admiring tree Picture	2026-12-29	2026-12-29	11
\.


--
-- TOC entry 5364 (class 0 OID 1425409)
-- Dependencies: 368
-- Data for Name: cc_tree_health_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_health_type (id, health) FROM stdin;
1	good
2	poor
3	dead
4	unknown
\.


--
-- TOC entry 5392 (class 0 OID 1499158)
-- Dependencies: 396
-- Data for Name: cc_tree_nuts_present_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_nuts_present_type (id, nuts_present) FROM stdin;
1	none
2	some
3	many
\.


--
-- TOC entry 5398 (class 0 OID 1515565)
-- Dependencies: 402
-- Data for Name: cc_tree_photo; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_photo (id, epicollect_uuid, epicollect_created_at, epicollect_uploaded_at, volunteer_id, date, filename, cc_tree_id, date_created, date_updated, note) FROM stdin;
1	1c06c63a-4f38-4062-a0c9-ff8b9ef24283	2026-09-19	2026-11-15	41	2026-09-19	1c06c63a-4f38-4062-a0c9-ff8b9ef24283_1789843639.jpg	1	2026-12-29	2026-12-29	3 stems of equal size. Planted near 001 and 002.
2	1c06c63a-4f38-4062-a0c9-ff8b9ef24283	2026-09-19	2026-11-15	41	2026-09-19	1c06c63a-4f38-4062-a0c9-ff8b9ef24283_1789843667.jpg	1	2026-12-29	2026-12-29	3 stems of equal size. Planted near 001 and 002.
3	1d52b042-82e0-4217-84dc-434ad883b24e	2026-10-03	2026-11-09	41	2026-10-03	1d52b042-82e0-4217-84dc-434ad883b24e_1791034706.jpg	2	2026-12-29	2026-12-29	BH 001 metal tag
4	1d52b042-82e0-4217-84dc-434ad883b24e	2026-10-03	2026-11-09	41	2026-10-03	1d52b042-82e0-4217-84dc-434ad883b24e_1791034737.jpg	2	2026-12-29	2026-12-29	BH 001 metal tag
5	755ff1fd-1e9a-4b5e-9f27-8fb9438b7276	2026-10-03	2026-11-09	41	2026-10-03	755ff1fd-1e9a-4b5e-9f27-8fb9438b7276_1791035752.jpg	3	2026-12-29	2026-12-29	BH 002 metal tag
6	755ff1fd-1e9a-4b5e-9f27-8fb9438b7276	2026-10-03	2026-11-09	41	2026-10-03	755ff1fd-1e9a-4b5e-9f27-8fb9438b7276_1791035761.jpg	3	2026-12-29	2026-12-29	BH 002 metal tag
7	0453a5c2-c61b-4a34-9e74-9c8f5687834b	2026-10-16	2026-11-09	37	2026-10-16	0453a5c2-c61b-4a34-9e74-9c8f5687834b_1792184702.jpg	4	2026-12-29	2026-12-29	HKR Comment: Big Trunk Picture
8	0453a5c2-c61b-4a34-9e74-9c8f5687834b	2026-10-16	2026-11-09	37	2026-10-16	0453a5c2-c61b-4a34-9e74-9c8f5687834b_1792184765.jpg	4	2026-12-29	2026-12-29	HKR Comment: Big Trunk Picture
9	c67f4d90-cbef-11f1-9736-2fd5db82cf53	2026-10-19	2026-11-09	40	2026-04-26	c67f4d90-cbef-11f1-9736-2fd5db82cf53_1792437056.jpg	5	2026-12-29	2026-12-29	(ME-BR004)
10	47b86620-cbf1-11f1-9c11-6774255617a7	2026-10-19	2026-11-09	40	2026-06-07	47b86620-cbf1-11f1-9c11-6774255617a7_1792437572.jpg	6	2026-12-29	2026-12-29	(ME-FP002)
11	36dca4f0-cbf2-11f1-a348-533e98592064	2026-10-19	2026-11-09	40	2026-06-07	36dca4f0-cbf2-11f1-a348-533e98592064_1792437910.jpg	7	2026-12-29	2026-12-29	(ME-FP001)
12	36dca4f0-cbf2-11f1-a348-533e98592064	2026-10-19	2026-11-09	40	2026-06-07	36dca4f0-cbf2-11f1-a348-533e98592064_1792437917.jpg	7	2026-12-29	2026-12-29	(ME-FP001)
13	ebeeb590-cbf2-11f1-a348-533e98592064	2026-10-19	2026-11-09	40	2026-06-15	ebeeb590-cbf2-11f1-a348-533e98592064_1792438189.jpg	8	2026-12-29	2026-12-29	(ME-HA111) Leaf sample collected 6.15.2026 for genetic analysis
14	ebeeb590-cbf2-11f1-a348-533e98592064	2026-10-19	2026-11-09	40	2026-06-15	ebeeb590-cbf2-11f1-a348-533e98592064_1792438199.jpg	8	2026-12-29	2026-12-29	(ME-HA111) Leaf sample collected 6.15.2026 for genetic analysis
15	9df226a0-cbf3-11f1-a348-533e98592064	2026-10-19	2026-11-09	40	2026-06-15	9df226a0-cbf3-11f1-a348-533e98592064_1792438443.jpg	9	2026-12-29	2026-12-29	(ME-HA222 ) Collected seeds from this tree for several years
16	9df226a0-cbf3-11f1-a348-533e98592064	2026-10-19	2026-11-09	40	2026-06-15	9df226a0-cbf3-11f1-a348-533e98592064_1792438453.jpg	9	2026-12-29	2026-12-29	(ME-HA222 ) Collected seeds from this tree for several years
17	2533da50-cbf4-11f1-a348-533e98592064	2026-10-19	2026-11-09	40	2026-06-16	2533da50-cbf4-11f1-a348-533e98592064_1792438719.jpg	10	2026-12-29	2026-12-29	(ME-RD001) Tree is dying of blight in the crown.The crown was living when Mark visited last summer with the Wild Fed film crew
18	2533da50-cbf4-11f1-a348-533e98592064	2026-10-19	2026-11-09	40	2026-06-16	2533da50-cbf4-11f1-a348-533e98592064_1792438731.jpg	10	2026-12-29	2026-12-29	(ME-RD001) Tree is dying of blight in the crown.The crown was living when Mark visited last summer with the Wild Fed film crew
19	487acef0-cbf5-11f1-bdb0-fbadb999aaa9	2026-10-19	2026-11-09	40	2025-10-03	487acef0-cbf5-11f1-bdb0-fbadb999aaa9_1792439320.jpg	11	2026-12-29	2026-12-29	HKR Comment: Woman admiring tree Picture
20	487acef0-cbf5-11f1-bdb0-fbadb999aaa9	2026-10-19	2026-11-09	40	2025-10-03	487acef0-cbf5-11f1-bdb0-fbadb999aaa9_1792439342.jpg	11	2026-12-29	2026-12-29	HKR Comment: Woman admiring tree Picture
\.


--
-- TOC entry 5382 (class 0 OID 1441892)
-- Dependencies: 386
-- Data for Name: cc_tree_planted_or_wild_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_planted_or_wild_type (id, planted_or_wild) FROM stdin;
1	planted
2	wild
3	unknown
\.


--
-- TOC entry 5374 (class 0 OID 1441838)
-- Dependencies: 378
-- Data for Name: cc_tree_pollination_method_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_pollination_method_type (id, pollination_method) FROM stdin;
1	pole
2	ladder
3	scissor lift
4	bucket truck
5	drone
\.


--
-- TOC entry 5404 (class 0 OID 1515642)
-- Dependencies: 408
-- Data for Name: cc_tree_sprouting; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_sprouting (id, health_assessment_id, sprouting_id, date_created, date_updated) FROM stdin;
1	4	1	2026-12-29	2026-12-29
2	5	1	2026-12-29	2026-12-29
3	6	1	2026-12-29	2026-12-29
4	7	1	2026-12-29	2026-12-29
5	8	1	2026-12-29	2026-12-29
6	9	1	2026-12-29	2026-12-29
7	10	1	2026-12-29	2026-12-29
\.


--
-- TOC entry 5386 (class 0 OID 1449996)
-- Dependencies: 390
-- Data for Name: cc_tree_sprouting_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_sprouting_type (id, sprouting) FROM stdin;
1	none
2	stump
3	trunk
4	branches
\.


--
-- TOC entry 5378 (class 0 OID 1441860)
-- Dependencies: 382
-- Data for Name: cc_tree_sun_availability_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_sun_availability_type (id, sun_availability) FROM stdin;
1	full sun
2	partial shade
3	full shade
\.


--
-- TOC entry 5366 (class 0 OID 1433611)
-- Dependencies: 370
-- Data for Name: cc_tree_viewing_restriction_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.cc_tree_viewing_restriction_type (id, viewing_restriction) FROM stdin;
1	none
4	no visitation allowed
3	owner permission
2	advance notice
\.


--
-- TOC entry 5331 (class 0 OID 763438)
-- Dependencies: 280
-- Data for Name: docs_web_link; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.docs_web_link (id, title, link) FROM stdin;
4	CAM Entity-Relationship Diagram	https://lucid.app/lucidchart/5a1f7696-34a1-4a90-a2ef-036157778e62/edit?viewport_loc=-1916%2C-384%2C3785%2C1995%2C0_0&invitationId=inv_8475560f-e5e1-4e1d-8bf8-0ff64d2bca96
1	CAM Tree Locations in Google Maps	https://www.google.com/maps/d/u/0/viewer?mid=1BnudQOUMWyFeMCpp1HV90hQPCFrWSx0&ll=43.835071076301965%2C-70.31670421000621&z=9
5	Google Groups	https://groups.google.com
\.


--
-- TOC entry 5333 (class 0 OID 763447)
-- Dependencies: 282
-- Data for Name: epicollect_import_date; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.epicollect_import_date (epicollect_project, date) FROM stdin;
tag	2026-12-28
maint	2026-12-28
rain	2026-12-28
chase	2026-12-28
\.


--
-- TOC entry 5313 (class 0 OID 763077)
-- Dependencies: 242
-- Data for Name: epicollect_record_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.epicollect_record_type (id, record_type) FROM stdin;
1	all
2	one
3	plant
4	rain
7	wildcam
8	wildtacf
\.


--
-- TOC entry 5305 (class 0 OID 762973)
-- Dependencies: 229
-- Data for Name: hub; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.hub (id, name, captain_id, lieutenant_id, date_created, date_updated, longitude, latitude) FROM stdin;
14	Sanford	42	\N	2026-02-01	2026-08-29	-70.67962524072189	43.39885070258357
2	Bethel	55	\N	2026-02-01	2026-08-29	-70.75914998355786	44.44287582660856
5	Farmington	\N	\N	2026-02-01	2026-08-29	-70.32139051406519	44.87251975385488
7	Hartland	\N	\N	2026-02-01	2026-08-29	-69.58716703748492	44.832410354884715
17	Warren	\N	\N	2026-02-01	2026-08-29	-69.27906772113514	43.99436629783834
12	Orono	\N	\N	2026-02-01	2026-08-29	-68.80531345750981	44.952806660203926
8	Lincoln	90	\N	2026-02-01	2026-08-29	-68.57342971354787	45.42688109438034
4	Ellsworth	\N	\N	2026-02-01	2026-08-29	-68.26943146648092	44.51239558814957
9	Machias	\N	\N	2026-02-01	2026-08-29	-67.44682765358912	44.717079160057345
13	Princeton	\N	\N	2026-02-01	2026-08-29	-67.850214774583	45.05912230295809
18	Danforth	\N	\N	2026-03-19	2026-08-29	-68.01704407791256	45.71827412550028
16	Smyrna Mills	\N	\N	2026-02-01	2026-08-29	-68.17332863042489	46.22426859107942
11	New Sweden	\N	\N	2026-02-01	2026-08-29	-68.24212212756733	46.87890270014688
3	Bridgton	41	46	2026-02-01	2026-08-29	-70.658227080842	43.965489986535104
19	Manchester NH	\N	\N	2026-03-28	2026-09-01	-71.4500040129	43.0124023091
6	Freeport	80	119	2026-02-01	2026-09-03	-70.0671898429698	43.83025515192756
15	Searsport	114	\N	2026-02-01	2026-09-03	-69.05398318130756	44.42810795231932
1	Winthrop	117	\N	2026-02-01	2026-09-03	-69.94379442339829	44.358672992949614
10	Monson	\N	\N	2026-02-01	2026-09-04	-69.39089650743418	45.362971322771145
\.


--
-- TOC entry 5307 (class 0 OID 762999)
-- Dependencies: 232
-- Data for Name: organization; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.organization (id, code, name, volunteer_id, date_created, date_updated) FROM stdin;
1	BHSSEC	Bangor High School Student Environmental Club	33	2026-02-01	2026-02-01
2	BBA	Beaver Brook Association	28	2026-02-01	2026-02-01
3	BLTBrewer	Brewer Land Trust City of Brewer	43	2026-02-01	2026-02-01
5	FBCLT	Frenchman’s Bay Conservancy Land Trust	27	2026-02-01	2026-02-01
6	GPMLT	Great Pond Mountain Land Trust	45	2026-02-01	2026-02-01
7	GWRLT	Great Works Regional Land Trust	26	2026-02-01	2026-02-01
8	HSS	Hebron Station School	58	2026-02-01	2026-02-01
9	LELT	Loon Echo Land Trust	44	2026-02-01	2026-02-01
10	MAFP	Maine Audubon Fields Pond	50	2026-02-01	2026-02-01
11	MYFGC	Maine Youth Fish and Game Club	51	2026-02-01	2026-02-01
12	PVT KLC	Private Land KLC	41	2026-02-01	2026-02-01
13	SSMWLT	Sanford Springvale Mousam Way Land Trust	25	2026-02-01	2026-02-01
16	BC4H	Blueberry Cove 4-H Camp	67	2026-03-11	2026-03-11
17	CSMS	Cornerspring Montessori School	68	2026-03-11	2026-03-11
18	MCHT	Maine Coast Heritage Trust	60	2026-03-11	2026-03-11
20	NHCP	North Haven Conservation Partners	63	2026-03-11	2026-03-11
21	WNC	Wolfe’s Neck Center for Agriculture & the Environment	66	2026-03-11	2026-03-27
22	NHCS	North Haven Community School	62	2026-03-27	2026-03-27
19	CC	Cultivating Community	61	2026-03-11	2026-03-27
24	MJCO	Mt Joy Community Orchard	73	2026-03-27	2026-03-27
25	POND	Camp Pondicherry	77	2026-04-14	2026-04-14
26	FTPTSP	Fort Point State Park	47	2026-04-14	2026-04-14
27	PVT FAR	Private Land FAR	90	2026-04-29	2026-04-29
15	WildTACF	The American Chestnut Foundation	34	2026-02-01	2026-05-07
4	WildCAM	Chestnuts Across Maine	37	2026-02-01	2026-05-07
14	SLSP	Sebago Lake State Park	103	2026-02-01	2026-05-08
30	FLT	Falmouth Land Trust	104	2026-05-09	2026-05-11
31	CAUB	City of Auburn	109	2026-05-11	2026-05-11
32	CLEW	City of Lewiston	110	2026-05-11	2026-05-11
33	UMG	University of Southern Maine	111	2026-05-11	2026-05-11
34	WFLT	Western Foothills Land Trust	106	2026-05-11	2026-05-11
35	EGP	Ethan's Group Project	105	2026-05-11	2026-05-11
36	MLLT	Meddybemps Lake Land Trust	112	2026-05-20	2026-05-20
37	ORONO	City of Orono	120	2026-05-20	2026-05-20
40	CORINNA	Town of Corinna	121	2026-05-20	2026-05-20
41	PVT RWB	Private Land RWB	55	2026-05-27	2026-05-27
42	Arundel	Town of Arundel	105	2026-06-09	2026-06-09
\.


--
-- TOC entry 5328 (class 0 OID 763256)
-- Dependencies: 258
-- Data for Name: phone_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.phone_type (id, label) FROM stdin;
2	home
3	work
1	cell
\.


--
-- TOC entry 5308 (class 0 OID 763014)
-- Dependencies: 234
-- Data for Name: site; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.site (id, name, organization_id, town_id, location, location_note, volunteer_id, date_created, date_updated, url, primary_caretaker_id, secondary_caretaker_id) FROM stdin;
34	Wolfe's Neck Center for Ag & Env	21	153	184 Burnett Road	\N	66	2026-03-11	2026-03-27	https://www.wolfesneck.org	\N	\N
24	PVT KLC Log Landing	12	371	\N	\N	41	2026-02-01	2026-02-01	\N	\N	\N
37	PVT FAR Moosehorn	27	224	\N	\N	90	2026-04-29	2026-04-29	\N	\N	\N
42	Shepard’s Farm Preserve	34	307	\N	\N	106	2026-05-11	2026-05-22	https://www.wfltmaine.org/witt-shephards	\N	\N
44	Brewer Public Safety	3	50	\N	\N	43	2026-05-15	2026-05-22	https://www.wbrcae.com/project/brewer-public-safety-building/	\N	\N
7	Wild tree KNOWN to TACF	15	\N		\N	34	2026-02-01	2026-05-22	https://tacf.org/find-wild-american-chestnuts/	\N	\N
43	Biddeford Community Garden at Rotary Park	35	38	550 Main Street	\N	105	2026-05-11	2026-05-22	https://biddefordcommunitygardens.org/our-gardens/rotary-park/	105	\N
46	Murray Point Road	36	23	Murray Point Road	\N	112	2026-05-20	2026-05-22	https://www.meddybempsme.org/post/our-first-trails	\N	\N
16	Hackers Hill	9	79	\N	\N	53	2026-02-01	2026-05-22	https://www.lelt.org/hackers-hill-preserve	41	\N
14	Hebron Station School	8	190	\N	\N	58	2026-02-01	2026-05-22	https://www.msad17.org/o/hebron-station-school	58	\N
5	Indian Trail Park	3	50	14 Indian Trail Lane	\N	43	2026-02-01	2026-05-22	https://www.brewerlandtrust.org/nature-areas/view/indian-trail-park	47	\N
31	Cousins River Fields & Marsh Preserve	18	481	Granite Street	Grove near parking & kiosk, open field next to woods	60	2026-03-11	2026-05-20	https://www.mcht.org/preserve/cousins-river-fields-marsh/	65	\N
22	Maine Youth Fish and Game Club	11	269	Stud Mill Road	\N	51	2026-02-01	2026-05-22	https://www.maineyouthfishandgame.org	47	\N
20	Mary Snow School	10	25	Milford Street Extension	\N	50	2026-02-01	2026-05-22	https://marysnow.bangorschools.net	47	\N
17	Mayberry Hill	9	79	\N	\N	46	2026-02-01	2026-05-22	https://www.lelt.org/mayberry-hill-preserve	41	\N
39	Chestnut Street Park	31	19	24 Chestnut Street	\N	109	2026-05-11	2026-05-22	https://www.auburnmaine.gov/departments/parks/chestnut_street_park.php	109	\N
18	Peabody Fitch Woods	9	52	\N	\N	46	2026-02-01	2026-05-22	https://www.lelt.org/peabody-fitch-woods	46	\N
9	Tidal Falls Preserve	5	181	72 Tidal Falls Road	\N	27	2026-02-01	2026-05-22	https://frenchmanbay.org/preserve/tidal-falls/	47	\N
1	BBA Chestnut Orchard	2	483	\N	\N	41	2026-02-01	2026-05-22	https://www.beaverbrook.org	28	\N
19	Field NE of Main Building	10	196	216 Fields Pond Road	\N	50	2026-02-01	2026-05-22	https://maineaudubon.org/visit/fields-pond/	47	\N
33	North Shore Preserve	20	303	\N	\N	63	2026-03-11	2026-05-20	https://northhavenconservation.org/caring-for-land/conservation-properties/	74	\N
45	Orono High School	37	315	14 Goodridge Drive	\N	120	2026-05-20	2026-05-22	https://www.oronoschools.org	\N	\N
23	PVT KLC House	12	371	\N	\N	41	2026-02-01	2026-05-24	\N	41	\N
13	Tidal Waters Preserve	7	385	Adjacent to 174 Oldfields Road	\N	42	2026-02-01	2026-05-22	https://gwrlt.org/salmon-falls-tidal-waters/	\N	\N
40	Franklin Pasture	32	227	156 East Avenue	\N	110	2026-05-11	2026-05-22	https://lewistonme.myrec.com/info/facilities/details.aspx?FacilityID=14698	110	\N
38	Hurricane Valley Farm	30	144	459 Gray Road	\N	104	2026-05-09	2026-05-22	https://falmouthlandtrust.org/hvf	80	\N
2	Bangor High School	1	25	885 Broadway	In front of main entrance	33	2026-02-01	2026-05-22	https://www.bangor.k12.pa.us	47	\N
29	Blueberry Cove 4-H Camp	16	395	22 Blueberry Cove Road	\N	67	2026-03-11	2026-05-21	https://extension.umaine.edu/tanglewood/blueberry-cove-tenants-harbor/	115	\N
35	Camp Pondicherry	25	52	85 Camp Pondicherry Road	\N	77	2026-04-14	2026-05-21	https://www.girlscoutsofmaine.org/en/members/for-girl-scouts/camp-and-outdoors/camp-properties-and-rentals/camp-pondicherry.html	\N	\N
12	Chadbourne Field	7	385	46 Vine Street	\N	42	2026-02-01	2026-05-22	https://gwrlt.org	\N	\N
48	Erickson Fields Preserve	18	358	90 Beech Hill Road	\N	122	2026-05-20	2026-05-22	https://www.mcht.org/preserve/erickson-fields/	\N	\N
21	West of Main Building	10	196	216 Fields Pond Road	\N	50	2026-02-01	2026-05-22	https://maineaudubon.org/visit/fields-pond/	47	\N
36	Fort Point State Park	26	403	207 Lighthouse Road	\N	78	2026-04-14	2026-05-21	https://www.maine.gov/dacf/parksearch/PropertyGuides/PDF_GUIDE/fort-point.pdf	\N	\N
3	Brewer Community School	3	50	92 Pendleton Street	\N	43	2026-02-01	2026-05-22	https://www.breweredu.org/o/brewer-community-school	47	\N
4	Brewer Municipal Pool and Playground	3	50	318 Wilson Street	\N	43	2026-02-01	2026-05-22	https://brewerme.myrec.com/info/facilities/details.aspx?FacilityID=14703	47	\N
32	Mt Joy Community Orchard	24	343	151-223 Washington Avenue	\N	73	2026-03-11	2026-05-21	https://mountjoyorchard.wixsite.com/mtjoy	73	\N
41	Campus	33	166	\N	\N	111	2026-05-11	2026-05-22	https://usm.maine.edu	\N	\N
6	Wild tree UNKNOWN to TACF	4	\N		\N	37	2026-02-01	2026-05-22	https://tacf.org/find-wild-american-chestnuts/	\N	\N
49	PVT RWB Parkland	41	412	\N	\N	55	2026-05-27	2026-05-27	\N	\N	\N
15	Crooked River Forest	9	186	\N	\N	46	2026-02-01	2026-05-22	https://www.lelt.org/crooked-river-forest	44	\N
10	Dead River Trailhead Capstone Trail	6	314	24 Don Fish Trail	\N	45	2026-02-01	2026-05-22	https://www.greatpondtrust.org/wildland-maps-guidelines/	47	\N
11	Dead River Trailhead Log Landing	6	314	70 Don Fish Trail	\N	45	2026-02-01	2026-05-22	https://www.greatpondtrust.org/wildland-maps-guidelines/	47	\N
30	Cornerspring Montessori School	17	32	256 Congress Street	\N	68	2026-03-11	2026-05-29	https://cornerspringmontessori.com	69	\N
8	Jordan Homestead Preserve	5	137	Bayside Road	\N	48	2026-02-01	2026-05-22	https://frenchmanbay.org/preserve/jordan-homestead/	\N	\N
27	Lowd Environmental Reserve	13	310	102 Oak Street	\N	42	2026-02-01	2026-05-22	https://mousamwaylandtrust.org/2022/12/12/lowd-environmental-reserve/	\N	\N
28	Virginia Morin Field	13	366	346 School Street	\N	42	2026-02-01	2026-05-22	https://www.sweatmorinhomestead.org/about/virginia-h-morin-preserve	\N	\N
50	Arundel Municipal Building	42	16	257 Limerick Rd	\N	105	2026-06-09	2026-06-09	https://arundelmaine.org/	105	\N
47	Corinna Village Green	40	98	Main Street (ME-7) and Levi Stewart Drive	\N	121	2026-05-20	2026-06-14	https://corinna.govoffice.com	\N	\N
51	BaldPate	9	52	\N	\N	35	2026-06-24	2026-06-24	https://www.lelt.org/bald-pate-mountain	35	\N
26	SLSP New Gate	14	79	\N	\N	21	2026-02-01	2026-10-07	https://www.maine.gov/dacf/parks/trail_activities/sebago_lake_trail_conditions.shtml	21	127
25	SLSP Boat Ramp	14	79	\N	\N	21	2026-02-01	2026-10-07	https://www.maine.gov/dacf/parks/trail_activities/sebago_lake_trail_conditions.shtml	21	127
\.


--
-- TOC entry 5311 (class 0 OID 763054)
-- Dependencies: 238
-- Data for Name: site_hub; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.site_hub (id, site_id, hub_id) FROM stdin;
1	2	12
2	3	12
3	4	12
4	12	14
5	15	3
6	10	4
8	11	4
10	19	12
11	16	3
12	14	3
13	5	12
14	8	4
15	27	14
16	22	12
17	20	12
18	17	3
19	18	3
20	23	3
21	24	3
22	25	3
23	26	3
24	9	4
25	13	14
26	28	14
27	21	12
28	29	17
29	30	15
30	31	6
31	32	6
32	33	17
33	34	6
34	1	19
35	36	15
36	35	3
37	37	8
38	38	6
39	39	6
40	40	6
41	41	14
42	42	2
43	43	14
44	44	12
45	45	12
46	46	13
47	47	7
48	48	15
49	49	3
50	50	14
51	51	3
\.


--
-- TOC entry 4810 (class 0 OID 762179)
-- Dependencies: 222
-- Data for Name: spatial_ref_sys; Type: TABLE DATA; Schema: public; Owner: cloud_admin
--

COPY public.spatial_ref_sys (srid, auth_name, auth_srid, srtext, proj4text) FROM stdin;
\.


--
-- TOC entry 5312 (class 0 OID 763065)
-- Dependencies: 240
-- Data for Name: state; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.state (code, name) FROM stdin;
AL	Alabama
AK	Alaska
AZ	Arizona
AR	Arkansas
CA	California
CO	Colorado
CT	Connecticut
DE	Delaware
FL	Florida
GA	Georgia
HI	Hawaii
ID	Idaho
IL	Illinois
IN	Indiana
IA	Iowa
KS	Kansas
KY	Kentucky
LA	Louisiana
ME	Maine
MD	Maryland
MA	Massachusetts
MI	Michigan
MN	Minnesota
MS	Mississippi
MO	Missouri
MT	Montana
NE	Nebraska
NV	Nevada
NH	New Hampshire
NJ	New Jersey
NM	New Mexico
NY	New York
NC	North Carolina
ND	North Dakota
OH	Ohio
OK	Oklahoma
OR	Oregon
PA	Pennsylvania
RI	Rhode Island
SC	South Carolina
SD	South Dakota
TN	Tennessee
TX	Texas
UT	Utah
VT	Vermont
VA	Virginia
WA	Washington
WV	West Virginia
WI	Wisconsin
WY	Wyoming
DC	District of Columbia
\.


--
-- TOC entry 5309 (class 0 OID 763024)
-- Dependencies: 235
-- Data for Name: town; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.town (id, name, state_code) FROM stdin;
1	Abbot	ME
2	Acton	ME
3	Addison	ME
4	Albion	ME
5	Alexander	ME
6	Alfred	ME
7	Allagash	ME
8	Alna	ME
9	Alton	ME
10	Amherst	ME
11	Amity	ME
12	Andover	ME
13	Anson	ME
14	Appleton	ME
15	Arrowsic	ME
16	Arundel	ME
17	Ashland	ME
18	Athens	ME
19	Auburn	ME
20	Augusta	ME
21	Aurora	ME
22	Avon	ME
23	Baileyville	ME
24	Baldwin	ME
25	Bangor	ME
26	Bar Harbor	ME
27	Baring Plantation	ME
28	Bath	ME
29	Beals	ME
30	Beaver Cove	ME
31	Beddington	ME
32	Belfast	ME
33	Belgrade	ME
34	Belmont	ME
35	Benton	ME
36	Berwick	ME
37	Bethel	ME
38	Biddeford	ME
39	Bingham	ME
40	Blaine	ME
41	Blue Hill	ME
42	Boothbay	ME
43	Boothbay Harbor	ME
44	Bowdoin	ME
45	Bowdoinham	ME
46	Bowerbank	ME
47	Bradford	ME
48	Bradley	ME
49	Bremen	ME
50	Brewer	ME
51	Bridgewater	ME
52	Bridgton	ME
53	Brighton Plantation	ME
54	Bristol	ME
55	Brooklin	ME
56	Brooks	ME
57	Brooksville	ME
58	Brownfield	ME
59	Brownville	ME
60	Brunswick	ME
61	Buckfield	ME
62	Bucksport	ME
63	Burlington	ME
64	Burnham	ME
65	Buxton	ME
66	Byron	ME
67	Calais	ME
68	Cambridge	ME
69	Camden	ME
70	Canaan	ME
71	Canton	ME
72	Cape Elizabeth	ME
73	Caratunk	ME
74	Caribou	ME
75	Carmel	ME
76	Carrabassett Valley	ME
77	Carroll Plantation	ME
78	Carthage	ME
79	Casco	ME
80	Castine	ME
81	Castle Hill	ME
82	Caswell	ME
83	Chapman	ME
84	Charleston	ME
85	Charlotte	ME
86	Chebeague Island	ME
87	Chelsea	ME
88	Cherryfield	ME
89	Chester	ME
90	Chesterville	ME
91	China	ME
92	Clifton	ME
93	Clinton	ME
94	Columbia	ME
95	Columbia Falls	ME
96	Cooper	ME
97	Coplin Plantation	ME
98	Corinna	ME
99	Corinth	ME
100	Cornish	ME
101	Cornville	ME
102	Cranberry Isles	ME
103	Crawford	ME
104	Crystal	ME
105	Cumberland	ME
106	Cushing	ME
107	Cutler	ME
108	Cyr Plantation	ME
109	Dallas Plantation	ME
110	Damariscotta	ME
111	Danforth	ME
112	Dayton	ME
113	Deblois	ME
114	Dedham	ME
115	Deer Isle	ME
116	Denmark	ME
117	Dennistown Plantation	ME
118	Dennysville	ME
119	Detroit	ME
120	Dexter	ME
121	Dixfield	ME
122	Dixmont	ME
123	Dover-Foxcroft	ME
124	Dresden	ME
125	Durham	ME
126	Dyer Brook	ME
127	Eagle Lake	ME
128	East Machias	ME
129	East Millinocket	ME
130	Eastbrook	ME
131	Easton	ME
132	Eastport	ME
133	Eddington	ME
134	Edgecomb	ME
135	Edinburg	ME
136	Eliot	ME
137	Ellsworth	ME
138	Embden	ME
139	Enfield	ME
140	Etna	ME
141	Eustis	ME
142	Exeter	ME
143	Fairfield	ME
144	Falmouth	ME
145	Farmingdale	ME
146	Farmington	ME
147	Fayette	ME
148	Fort Fairfield	ME
149	Fort Kent	ME
150	Frankfort	ME
151	Franklin	ME
152	Freedom	ME
153	Freeport	ME
154	Frenchboro	ME
155	Frenchville	ME
156	Friendship	ME
157	Frye Island	ME
158	Fryeburg	ME
159	Gardiner	ME
160	Garfield Plantation	ME
161	Garland	ME
162	Georgetown	ME
163	Gilead	ME
164	Glenburn	ME
165	Glenwood Plantation	ME
166	Gorham	ME
167	Gouldsboro	ME
168	Grand Isle	ME
169	Grand Lake Stream	ME
170	Gray	ME
171	Great Pond	ME
172	Greenbush	ME
173	Greene	ME
174	Greenville	ME
175	Greenwood	ME
176	Guilford	ME
177	Hallowell	ME
178	Hamlin	ME
179	Hammond	ME
180	Hampden	ME
181	Hancock	ME
182	Hanover	ME
183	Harmony	ME
184	Harpswell	ME
185	Harrington	ME
186	Harrison	ME
187	Hartford	ME
188	Hartland	ME
189	Haynesville	ME
190	Hebron	ME
191	Hermon	ME
192	Hersey	ME
193	Highland Plantation	ME
194	Hiram	ME
195	Hodgdon	ME
196	Holden	ME
197	Hollis	ME
198	Hope	ME
199	Houlton	ME
200	Howland	ME
201	Hudson	ME
202	Industry	ME
203	Island Falls	ME
204	Isle au Haut	ME
205	Islesboro	ME
206	Jackman	ME
207	Jackson	ME
208	Jay	ME
209	Jefferson	ME
210	Jonesboro	ME
211	Jonesport	ME
212	Kenduskeag	ME
213	Kennebunk	ME
214	Kennebunkport	ME
215	Kingfield	ME
216	Kingsbury Plantation	ME
217	Kittery	ME
218	Knox	ME
219	LaGrange	ME
220	Lake View Plantation	ME
221	Lakeville	ME
222	Lamoine	ME
223	Lebanon	ME
224	Lee	ME
225	Leeds	ME
226	Levant	ME
227	Lewiston	ME
228	Liberty	ME
229	Limerick	ME
230	Limestone	ME
231	Limington	ME
232	Lincoln	ME
233	Lincoln Plantation	ME
234	Lincolnville	ME
235	Linneus	ME
236	Lisbon	ME
237	Litchfield	ME
238	Littleton	ME
239	Livermore	ME
240	Livermore Falls	ME
241	Long Island	ME
242	Lovell	ME
243	Lowell	ME
244	Lubec	ME
245	Ludlow	ME
246	Lyman	ME
247	Machias	ME
248	Machiasport	ME
249	Macwahoc Plantation	ME
250	Madawaska	ME
251	Madison	ME
252	Manchester	ME
253	Mapleton	ME
254	Mariaville	ME
255	Mars Hill	ME
256	Marshfield	ME
257	Masardis	ME
258	Matinicus Isle	ME
259	Mattawamkeag	ME
260	Maxfield	ME
261	Mechanic Falls	ME
262	Meddybemps	ME
263	Medford	ME
264	Medway	ME
265	Mercer	ME
266	Merrill	ME
267	Mexico	ME
268	Milbridge	ME
269	Milford	ME
270	Millinocket	ME
271	Milo	ME
272	Minot	ME
273	Monhegan	ME
274	Monmouth	ME
275	Monroe	ME
276	Monson	ME
277	Monticello	ME
278	Montville	ME
279	Moose River	ME
280	Moro Plantation	ME
281	Morrill	ME
282	Moscow	ME
283	Mount Chase	ME
284	Mount Desert	ME
285	Mount Vernon	ME
286	Naples	ME
287	Nashville Plantation	ME
288	New Canada	ME
289	New Gloucester	ME
290	New Limerick	ME
291	New Portland	ME
292	New Sharon	ME
293	New Sweden	ME
294	New Vineyard	ME
295	Newburgh	ME
296	Newcastle	ME
297	Newfield	ME
298	Newport	ME
299	Newry	ME
300	Nobleboro	ME
301	Norridgewock	ME
302	North Berwick	ME
303	North Haven	ME
304	North Yarmouth	ME
305	Northfield	ME
306	Northport	ME
307	Norway	ME
308	Oakfield	ME
309	Oakland	ME
310	Ogunquit	ME
311	Old Orchard Beach	ME
312	Old Town	ME
313	Orient	ME
314	Orland	ME
315	Orono	ME
316	Orrington	ME
317	Osborn	ME
318	Otis	ME
319	Otisfield	ME
320	Owls Head	ME
321	Oxford	ME
322	Palermo	ME
323	Palmyra	ME
324	Paris	ME
325	Parkman	ME
326	Parsonsfield	ME
327	Passadumkeag	ME
328	Patten	ME
329	Pembroke	ME
330	Penobscot	ME
331	Perham	ME
332	Perry	ME
333	Peru	ME
334	Phillips	ME
335	Phippsburg	ME
336	Pittsfield	ME
337	Pittston	ME
338	Pleasant Ridge Plantation	ME
339	Plymouth	ME
340	Poland	ME
341	Portage Lake	ME
342	Porter	ME
343	Portland	ME
344	Pownal	ME
345	Presque Isle	ME
346	Princeton	ME
347	Prospect	ME
348	Randolph	ME
349	Rangeley	ME
350	Rangeley Plantation	ME
351	Raymond	ME
352	Readfield	ME
353	Reed Plantation	ME
354	Richmond	ME
355	Ripley	ME
356	Robbinston	ME
357	Rockland	ME
358	Rockport	ME
359	Rome	ME
360	Roque Bluffs	ME
361	Roxbury	ME
362	Rumford	ME
363	Sabattus	ME
364	Saco	ME
365	Sandy River Plantation	ME
366	Sanford	ME
367	Sangerville	ME
368	Scarborough	ME
369	Searsmont	ME
370	Searsport	ME
371	Sebago	ME
372	Sebec	ME
373	Seboeis Plantation	ME
374	Sedgwick	ME
375	Shapleigh	ME
376	Sherman	ME
377	Shirley	ME
378	Sidney	ME
379	Skowhegan	ME
380	Smithfield	ME
381	Smyrna	ME
382	Solon	ME
383	Somerville	ME
384	Sorrento	ME
385	South Berwick	ME
386	South Bristol	ME
387	South Portland	ME
388	South Thomaston	ME
389	Southport	ME
390	Southwest Harbor	ME
391	Springfield	ME
392	St. Agatha	ME
393	St. Albans	ME
394	St. Francis	ME
395	St. George	ME
396	St. John Plantation	ME
397	Stacyville	ME
398	Standish	ME
399	Starks	ME
400	Stetson	ME
401	Steuben	ME
402	Stockholm	ME
403	Stockton Springs	ME
404	Stoneham	ME
405	Stonington	ME
406	Stow	ME
407	Strong	ME
408	Sullivan	ME
409	Sumner	ME
410	Surry	ME
411	Swan's Island	ME
412	Swanville	ME
413	Sweden	ME
414	Talmadge	ME
415	Temple	ME
416	The Forks	ME
417	Thomaston	ME
418	Thorndike	ME
419	Topsfield	ME
420	Topsham	ME
421	Tremont	ME
422	Trenton	ME
423	Troy	ME
424	Turner	ME
425	Union	ME
426	Unity	ME
427	Upton	ME
428	Van Buren	ME
429	Vanceboro	ME
430	Vassalboro	ME
431	Veazie	ME
432	Verona Island	ME
433	Vienna	ME
434	Vinalhaven	ME
435	Wade	ME
436	Waite	ME
437	Waldo	ME
438	Waldoboro	ME
439	Wales	ME
440	Wallagrass	ME
441	Waltham	ME
442	Warren	ME
443	Washburn	ME
444	Washington	ME
445	Waterboro	ME
446	Waterford	ME
447	Waterville	ME
448	Wayne	ME
449	Webster Plantation	ME
450	Weld	ME
451	Wellington	ME
452	Wells	ME
453	Wesley	ME
454	West Bath	ME
455	West Forks	ME
456	West Gardiner	ME
457	West Paris	ME
458	Westbrook	ME
459	Westfield	ME
460	Westmanland	ME
461	Weston	ME
462	Westport Island	ME
463	Whitefield	ME
464	Whiting	ME
465	Whitneyville	ME
466	Willimantic	ME
467	Wilton	ME
468	Windham	ME
469	Windsor	ME
470	Winn	ME
471	Winslow	ME
472	Winter Harbor	ME
473	Winterport	ME
474	Winterville Plantation	ME
475	Winthrop	ME
476	Wiscasset	ME
477	Woodland	ME
478	Woodstock	ME
479	Woodville	ME
480	Woolwich	ME
481	Yarmouth	ME
482	York	ME
483	Hollis	NH
484	Carnegie	PA
485	State College	PA
486	Burlington	VT
\.


--
-- TOC entry 5310 (class 0 OID 763033)
-- Dependencies: 236
-- Data for Name: tree; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.tree (id, epicollect_record_type_id, site_id, tag_id, date, volunteer_id, primary_caretaker_id, secondary_caretaker_id, longitude, latitude, gps_locked, form_id, planting_method_id, wire_fence, tag_info, classification, note, date_created, date_updated, elevation_in_feet, access_path_id, access_level_id, access_method_id, access_note, mother_tree_id, mother_tree_other, father_tree_id, father_tree_other, parent_tree_note) FROM stdin;
147	3	31	005	2024-06-14	37	\N	\N	-70.156428	43.821492	t	\N	2	f	\N	American	\N	2026-03-11	2026-05-28	55.774278215	1	1	\N	\N	10	\N	1	\N	\N
252	3	45	003	2026-05-21	37	\N	\N	-68.67747	44.883275	t	\N	2	f	\N	\N	\N	2026-05-22	2026-05-24	154.199475065	1	1	\N	\N	8	\N	1	\N	\N
253	3	45	004	2026-05-21	37	\N	\N	-68.677511	44.883355	t	\N	2	f	\N	\N	\N	2026-05-22	2026-05-24	154.199475065	1	1	\N	\N	32	\N	55	\N	\N
255	3	45	006	2026-05-21	37	\N	\N	-68.677381	44.88332	t	\N	2	f	\N	\N	\N	2026-05-22	2026-05-24	154.199475065	1	1	\N	\N	33	\N	55	\N	Father likely to be the other tree at Fort Point
256	3	45	007	2026-05-21	37	\N	\N	-68.677404	44.883253	t	\N	1	t	\N	\N	\N	2026-05-22	2026-05-24	154.199475065	1	1	\N	\N	41	\N	1	\N	\N
257	3	45	008	2026-05-21	37	\N	\N	-68.677347	44.883197	t	\N	1	t	\N	\N	\N	2026-05-22	2026-05-24	154.199475065	1	1	\N	\N	49	\N	55	\N	Father is likely to be the other mature tree on site
258	3	45	009	2026-05-21	37	\N	\N	-68.677392	44.883148	t	\N	2	f	\N	\N	\N	2026-05-22	2026-05-24	154.199475065	1	1	\N	\N	41	\N	1	\N	\N
259	3	45	010	2026-05-21	37	\N	\N	-68.677391	44.883087	t	\N	1	t	\N	\N	\N	2026-05-22	2026-05-24	154.199475065	1	1	\N	\N	13	\N	55	\N	Help needed to understand parentage
260	3	45	002	2026-05-21	37	\N	\N	-68.677486	44.883201	t	\N	1	t	\N	\N	\N	2026-05-22	2026-05-24	154.199475065	1	1	\N	Ease for bucket truck	41	\N	1	\N	\N
261	3	45	001	2026-05-21	37	\N	\N	-68.677491	44.883166	t	\N	2	f	\N	\N	\N	2026-05-22	2026-05-24	154.199475065	1	1	\N	\N	33	\N	52	\N	Tag has mother-father order crossed
265	3	46	007	2026-05-22	37	\N	\N	-67.395894	45.10152	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	2	\N	\N	33	\N	52	\N	Tag has mother and father order backwards
266	3	46	021	2026-05-22	37	\N	\N	-67.395924	45.101633	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	1	\N	\N	56	\N	1	\N	\N
267	3	46	010	2026-05-22	37	\N	\N	-67.395799	45.101549	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	2	\N	\N	33	\N	1	\N	\N
268	3	46	025	2026-05-22	37	\N	\N	-67.395838	45.101603	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	2	\N	\N	56	\N	1	\N	\N
269	3	46	030	2026-05-22	37	\N	\N	-67.395871	45.101605	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	1	\N	\N	56	\N	1	\N	\N
270	3	46	009	2026-05-22	37	\N	\N	-67.395812	45.101524	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	2	\N	\N	33	\N	1	\N	\N
271	3	46	012	2026-05-22	37	\N	\N	-67.395643	45.101518	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	2	\N	\N	54	\N	1	\N	\N
272	3	46	019	2026-05-22	37	\N	\N	-67.395711	45.101574	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	2	\N	\N	49	\N	1	\N	Probably the other of the 2 trees
273	3	46	017	2026-05-22	37	\N	\N	-67.395765	45.10163	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	1	\N	\N	49	\N	1	\N	Probably other hybrid nearby
274	3	46	008	2026-05-22	37	\N	\N	-67.39564	45.101512	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	2	\N	\N	33	\N	1	\N	\N
275	3	46	029	2026-05-22	37	\N	\N	-67.395731	45.101644	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	2	\N	\N	56	\N	1	\N	\N
160	3	32	003	2024-09-14	37	\N	\N	-70.25414	43.670775	t	\N	2	f	\N	\N	\N	2026-03-11	2026-05-21	98.42519685	\N	\N	\N	\N	\N	\N	\N	\N	Monmouth fire American (I think "fire" is an error; needs field check)
276	3	46	018	2026-05-22	37	\N	\N	-67.395653	45.101664	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	1	\N	\N	49	\N	1	\N	Probable father is the nearby hybrid
277	3	46	022	2026-05-22	37	\N	\N	-67.395612	45.101633	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	2	\N	\N	32	\N	1	\N	\N
278	3	46	011	2026-05-22	37	\N	\N	-67.395568	45.101529	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	2	\N	\N	4	\N	1	\N	\N
99	3	4	005	2025-07-01	47	\N	\N	-68.754578	44.786437	t	\N	1	t	\N	\N	\N	2026-02-01	2026-05-21	109.71020876991292	\N	\N	\N	\N	\N	\N	\N	\N	\N
279	3	46	004	2026-05-22	37	\N	\N	-67.395656	45.101617	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	2	\N	\N	32	\N	1	\N	\N
100	3	4	006	2025-07-01	47	\N	\N	-68.754662	44.786499	t	\N	2	f	\N	\N	\N	2026-02-01	2026-05-21	108.58930349454263	\N	\N	\N	\N	\N	\N	\N	\N	\N
95	3	3	007	2025-07-01	47	\N	\N	-68.768581	44.776417	t	1	2	f	\N	\N	\N	2026-02-01	2026-05-21	87.08550514237912	\N	\N	1	\N	\N	\N	\N	\N	\N
280	3	46	020	2026-05-22	37	\N	\N	-67.395547	45.101626	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	2	\N	\N	49	\N	1	\N	\N
281	3	46	003	2026-05-22	37	\N	\N	-67.395719	45.101591	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	1	\N	\N	32	\N	1	\N	\N
282	3	46	005	2026-05-22	37	\N	\N	-67.395453	45.101636	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	1	\N	\N	32	\N	1	\N	\N
283	3	46	015	2026-05-22	37	\N	\N	-67.395861	45.101661	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	1	\N	\N	49	\N	1	\N	\N
284	3	46	006	2026-05-22	37	\N	\N	-67.395959	45.101756	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	1	\N	\N	32	\N	1	\N	\N
285	3	46	014	2026-05-22	37	\N	\N	-67.395844	45.10169	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	1	\N	\N	49	\N	1	\N	\N
286	3	46	013	2026-05-22	37	\N	\N	-67.39567	45.101764	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	1	\N	\N	49	\N	1	\N	\N
288	3	46	028	2026-05-22	37	\N	\N	-67.395605	45.101696	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	1	\N	\N	56	\N	1	\N	\N
150	3	31	008	2024-06-14	37	\N	\N	-70.156373	43.821701	t	\N	2	f	\N	American	\N	2026-03-11	2026-05-28	55.774278215	1	1	\N	\N	54	\N	1	\N	\N
289	3	46	027	2026-05-22	37	\N	\N	-67.395751	45.101713	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	1	\N	\N	56	\N	1	\N	\N
290	3	46	001	2026-05-22	37	\N	\N	-67.395736	45.101619	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	1	\N	\N	32	\N	1	\N	\N
361	3	38	006	2026-06-03	80	\N	\N	-70.304629	43.785472	t	\N	1	t	\N	\N	\N	2026-06-08	2026-06-08	91.86351706	2	1	\N	Near road, behind barn	41	\N	1	\N	Hybrid
254	3	45	005	2026-05-21	37	\N	\N	-68.677438	44.883318	t	\N	1	t	\N	\N	\N	2026-05-22	2026-06-28	154.199475065	1	1	\N	\N	49	\N	1	\N	Only 2 trees here. Father is likely the other tree in this site.
264	3	46	016	2026-05-22	37	\N	\N	-67.39584	45.101515	t	\N	1	t	\N	\N	\N	2026-05-24	2026-06-13	311.679790025	4	2	\N	Some trees adjacent to road; others on slope with wild veg	49	\N	55	\N	\N
17	3	15	030	2025-06-21	41	\N	\N	-70.613804	44.082716	t	1	1	t	\N	\N	\N	2026-02-01	2026-09-15	382.7139208459264	\N	\N	3	\N	22	\N	1	\N	\N
250	3	42	002	2026-05-20	106	\N	\N	-70.564304	44.220948	t	1	2	f	\N	\N	In field with yarrow and mullein	2026-05-22	2026-09-05	449.475065615	1	2	3	Resurfacing occurring trail may have access issues until June 2026	41	\N	1	\N	\N
251	3	42	003	2026-05-20	106	\N	\N	-70.56428	44.221057	t	1	1	t	\N	\N	In a yarrow patch in mowed field with mullien	2026-05-22	2026-09-05	449.475065615	1	2	3	Trail undergoing resurfacing in June, May not be fully wheelchair accessible until then	13	\N	55	\N	\N
362	3	36	001	2026-06-07	47	\N	\N	-68.812878	44.467632	t	\N	2	f	\N	\N	\N	2026-06-08	2026-06-08	49.212598425	2	1	\N	\N	20	\N	1	\N	\N
113	3	19	006	2021-06-01	47	\N	\N	-68.725929	44.739823	t	\N	2	f	Meadowview origin	Hybrid	\N	2026-02-01	2026-06-03	137.3162401126235	2	1	\N	\N	54	\N	1	\N	Orono High School B3F4 
317	3	19	018	2026-05-30	47	\N	\N	-68.725778	44.740168	t	\N	2	f	\N	\N	Replaces Monroe x Perkins planted in 2025	2026-06-03	2026-06-07	131.23359580000002	2	1	\N	\N	20	\N	1	\N	\N
359	3	38	004	2026-06-03	80	\N	\N	-70.303984	43.78706	t	\N	1	t	\N	\N	\N	2026-06-08	2026-06-08	72.17847769000001	2	1	\N	Near road, behind barn	41	\N	1	\N	Hybrid
360	3	38	005	2026-06-03	80	\N	\N	-70.304003	43.787056	t	\N	2	f	\N	\N	\N	2026-06-08	2026-06-08	72.17847769000001	2	1	\N	Near road, behind barn	41	\N	1	\N	Hybrid
363	3	36	002	2026-06-07	47	\N	\N	-68.812787	44.467723	t	\N	1	t	\N	\N	\N	2026-06-08	2026-06-08	49.212598425	2	1	\N	\N	49	\N	1	\N	\N
364	3	36	003	2026-06-07	47	\N	\N	-68.812419	44.467807	t	\N	1	t	\N	\N	\N	2026-06-08	2026-06-08	49.212598425	2	1	\N	\N	8	\N	1	\N	\N
365	3	36	004	2026-06-07	47	\N	\N	-68.812367	44.467739	t	\N	2	f	\N	\N	\N	2026-06-08	2026-06-08	49.212598425	2	1	\N	\N	18	\N	1	\N	\N
366	3	36	005	2026-06-07	47	\N	\N	-68.812117	44.466796	t	\N	1	t	\N	\N	\N	2026-06-08	2026-06-08	13.12335958	2	1	\N	\N	11	\N	1	\N	\N
367	3	36	006	2026-06-07	47	\N	\N	-68.812049	44.46676	t	\N	2	f	\N	\N	\N	2026-06-08	2026-06-08	6.56167979	2	1	\N	\N	32	\N	1	\N	\N
368	3	36	007	2026-06-07	47	\N	\N	-68.811717	44.468619	t	\N	1	t	\N	\N	\N	2026-06-08	2026-06-08	55.774278215	1	1	\N	Nextto parking lot	8	\N	1	\N	\N
369	3	36	008	2026-06-07	47	\N	\N	-68.811874	44.468657	t	\N	2	f	\N	\N	\N	2026-06-08	2026-06-08	55.774278215	1	1	\N	Next to parking lot	52	\N	1	\N	\N
370	3	36	009	2026-06-07	47	\N	\N	-68.812495	44.46893	t	\N	1	t	\N	\N	\N	2026-06-08	2026-06-08	59.05511811	1	1	\N	Next to park road	18	\N	1	\N	\N
371	3	36	010	2026-06-07	47	\N	\N	-68.811223	44.468087	t	\N	2	f	\N	\N	\N	2026-06-08	2026-06-08	45.93175853	2	1	\N	\N	41	\N	1	\N	\N
372	8	7	ME-FP002	2026-06-07	47	\N	\N	-68.810491	44.467946	t	\N	\N	\N	\N	\N	\N	2026-06-08	2026-06-08	45.93175853	2	1	\N	\N	\N	\N	\N	\N	\N
373	8	7	ME-FP001	2026-06-07	47	\N	\N	-68.812141	44.467647	t	\N	\N	\N	\N	\N	\N	2026-06-08	2026-06-08	49.212598425	2	1	\N	Near Lighthouse Road parking lot	\N	\N	\N	\N	\N
356	3	38	001	2026-05-21	80	\N	\N	-70.303896	43.787119	t	\N	2	f	\N	\N	Planted on 5/21/26	2026-06-08	2026-06-10	72.17847769000001	2	1	\N	Very close to road, behind barn	42	\N	1	\N	100% American Chestnut
357	3	38	002	2026-05-21	80	\N	\N	-70.303946	43.787132	t	\N	1	t	\N	\N	Planted 5/21/26	2026-06-08	2026-06-10	72.17847769000001	2	1	\N	Close to road, behind barn	32	\N	1	\N	Hybrid
358	3	38	003	2026-05-21	80	\N	\N	-70.30468	43.785937	t	\N	2	f	\N	\N	Planted on 5/21/26	2026-06-08	2026-06-10	91.86351706	2	1	\N	Near road, behind barn	13	\N	55	\N	A hybrid from Virginia, apparently it was sequenced
118	3	5	002	2025-07-01	47	\N	\N	-68.751434	44.803388	t	\N	1	t	\N	\N	\N	2026-02-01	2026-05-21	96.36647114803144	\N	\N	\N	\N	\N	\N	\N	\N	\N
119	3	5	003	2025-07-01	47	\N	\N	-68.751691	44.80314	t	\N	2	f	\N	\N	\N	2026-02-01	2026-05-21	97.34468821673596	\N	\N	\N	\N	\N	\N	\N	\N	\N
120	3	5	004	2025-07-01	47	\N	\N	-68.751728	44.803096	t	\N	1	t	\N	\N	\N	2026-02-01	2026-05-21	97.29754266076536	\N	\N	\N	\N	\N	\N	\N	\N	\N
311	3	21	012	2026-05-29	47	\N	\N	-68.728273	44.738468	t	\N	1	t	\N	\N	\N	2026-05-30	2026-05-30	124.67191601	1	1	\N	\N	41	\N	1	\N	\N
27	3	27	010	2024-06-09	42	\N	\N	-70.8025	43.458888	f	\N	4	f	\N	\N	\N	2026-02-01	2026-05-24	421.7641569938279	\N	\N	\N	\N	\N	\N	\N	\N	Which one? - Chris Leo, Mercer
287	3	46	024	2026-05-22	37	\N	\N	-67.395757	45.101802	t	\N	1	t	\N	\N	\N	2026-05-24	2026-05-24	311.679790025	4	1	\N	\N	56	\N	1	\N	\N
375	3	40	005	2026-06-05	85	\N	\N	-70.207205	44.092899	t	1	1	t	\N	\N	Dave recorded this in the field as tree number 200 but has since found a tag on the tree as being 005.	2026-06-10	2026-09-12	160.761154855	1	1	3	\N	13	\N	1	\N	Tag found upon revisit to tree
338	3	39	001	2026-06-03	85	\N	\N	-70.23151	44.103168	t	1	2	t	\N	\N	\N	2026-06-07	2026-09-12	160.761154855	1	1	3	\N	41	\N	1	\N	\N
291	3	37	001	2023-07-29	90	\N	\N	-68.233151	45.338346	t	\N	3	t	\N	\N	moose stepped on this one within past 12 hours!	2026-05-24	2026-06-13	341.20734908000003	1	1	\N	First tree on left shoulder of Moosehorn Bend	\N	\N	\N	\N	\N
296	3	37	007	2023-07-29	90	\N	\N	-68.233032	45.338884	t	\N	3	t	\N	\N	\N	2026-05-24	2026-06-13	344.488188975	1	1	\N	First tree on right shoulder of Moosehorn Bend Road in small clearing with two others on this side. All three on this side form large triangle.	\N	\N	\N	\N	\N
294	3	37	004	2023-07-29	90	\N	\N	-68.233232	45.338579	t	\N	3	t	\N	\N	\N	2026-05-24	2026-06-13	341.20734908000003	1	1	\N	Fourth tree on left shoulder of Moosehorn Bend Road	\N	\N	\N	\N	\N
292	3	37	002	2023-07-29	90	\N	\N	-68.233208	45.338458	t	\N	3	t	\N	\N	\N	2026-05-24	2026-06-13	341.20734908000003	1	1	\N	Second tree on left shoulder of Moosehorn Bend	\N	\N	\N	\N	\N
262	3	37	006	2026-05-21	90	\N	\N	-68.233253	45.338772	t	\N	3	f	\N	\N	Seedling received April 2026; planted here May 19, 2026 near eight others.	2026-05-24	2026-06-13	344.488188975	1	1	\N	Sixth tree on left shoulder of Moosehorn Bend Road	56	\N	1	\N	\N
293	3	37	003	2023-07-29	90	\N	\N	-68.233239	45.338556	t	\N	3	t	\N	\N	\N	2026-05-24	2026-06-13	341.20734908000003	1	1	\N	Third tree on left shoulder of Moosehorn Bend Road	\N	\N	\N	\N	\N
295	3	37	005	2023-07-29	90	\N	\N	-68.233225	45.338663	t	\N	3	t	\N	\N	\N	2026-05-24	2026-06-13	341.20734908000003	1	1	\N	Fifth tree on left shoulder of Moosehorn Bend Road	\N	\N	\N	\N	\N
29	3	17	008	2024-07-25	41	\N	\N	-70.50735	44.02597	t	2	2	f	\N	\N	\N	2026-02-01	2026-09-09	612.5744192152416	\N	\N	3	\N	54	\N	1	\N	Pure C dentata, Brownville, ME
132	3	20	002	2024-06-13	47	\N	\N	-68.771389	44.817316	t	1	2	f	Meadowview origin	Hybrid	KR - Tree renumbered as '002' since on 6/10/2026 Mark reports Mary Snow School tree tags are lost; He renumbered trees as 001, 002, 003.	2026-02-01	2026-06-15	143.8322638939709	\N	\N	1	\N	\N	\N	\N	\N	Orono High School; Advanced hybrid B3F4
53	3	23	005	2025-05-30	41	\N	\N	-70.61258	43.91176	t	2	2	f	\N	\N	Needs tag	2026-02-01	2026-07-20	380.81453195312497	\N	\N	\N	\N	\N	\N	\N	\N	\N
374	3	40	006	2026-06-05	85	\N	\N	-70.207232	44.092989	t	1	2	f	\N	\N	Dave recorded this in the field as tree number 100. We have reassigned it to be 006.	2026-06-10	2026-09-12	157.48031496000002	1	1	\N	\N	55	\N	55	\N	No Tag
22	3	14	002	2025-05-27	58	\N	\N	-70.348	44.231041	t	2	1	t	\N	\N	\N	2026-02-01	2026-09-27	347.12875155431396	\N	\N	3	\N	23	\N	1	\N	\N
308	3	49	006	2023-11-01	55	\N	\N	-70.795241	44.124282	t	\N	3	t	\N	\N	\N	2026-05-28	2026-05-29	833.3333333300001	2	1	\N	\N	\N	\N	\N	\N	\N
309	3	21	014	2026-05-29	47	\N	\N	-68.728314	44.738681	t	\N	1	t	\N	\N	\N	2026-05-30	2026-05-30	124.67191601	1	1	\N	\N	41	\N	1	\N	\N
310	3	21	013	2026-05-29	47	\N	\N	-68.728232	44.738615	t	\N	1	t	\N	\N	\N	2026-05-30	2026-05-30	124.67191601	1	1	\N	\N	42	\N	1	\N	\N
321	3	19	022	2025-06-01	47	\N	\N	-68.726127	44.739986	t	\N	1	t	\N	\N	MOFGA #5! planted in 2025	2026-06-03	2026-06-07	131.23359580000002	2	1	\N	\N	63	\N	1	\N	\N
312	3	19	032	2026-05-30	47	\N	\N	-68.725853	44.740411	t	\N	1	t	\N	\N	Replaces Faust Winterport from 2025	2026-06-03	2026-06-07	131.23359580000002	2	1	\N	\N	20	\N	1	\N	\N
314	3	19	015	2026-05-30	47	\N	\N	-68.72592	44.739759	t	\N	2	f	\N	\N	Replaces Monroe x Perkins planted in 2025	2026-06-03	2026-06-07	131.23359580000002	2	1	\N	\N	20	\N	1	\N	\N
315	3	19	016	2026-05-30	47	\N	\N	-68.725623	44.740138	t	\N	1	t	\N	\N	\N	2026-06-03	2026-06-07	131.23359580000002	2	1	\N	\N	20	\N	1	\N	\N
316	3	19	017	2026-05-30	47	\N	\N	-68.725701	44.74015	t	\N	1	t	\N	\N	\N	2026-06-03	2026-06-07	131.23359580000002	2	1	\N	\N	13	\N	1	\N	\N
318	3	19	019	2026-05-30	47	\N	\N	-68.725958	44.740128	t	\N	1	t	\N	\N	\N	2026-06-03	2026-06-07	131.23359580000002	2	1	\N	\N	50	\N	51	\N	\N
322	3	19	023	2026-05-30	47	\N	\N	-68.726196	44.739953	t	\N	1	t	\N	\N	\N	2026-06-03	2026-06-07	131.23359580000002	2	1	\N	\N	50	\N	1	\N	\N
323	3	19	025	2026-05-30	47	\N	\N	-68.726245	44.739888	t	\N	2	f	\N	\N	Replaces Orono HighSchool North planted in 2025	2026-06-03	2026-06-07	131.23359580000002	2	1	\N	\N	41	\N	1	\N	Rowe Orchard
327	3	19	029	2026-05-30	47	\N	\N	-68.726137	44.739679	t	\N	2	f	\N	\N	Replaces Monroe x Perkins planted in 2025	2026-06-03	2026-06-07	131.23359580000002	2	1	\N	\N	12	\N	1	\N	\N
328	3	19	030	2026-05-30	47	\N	\N	-68.72604	44.739698	t	\N	1	t	\N	\N	\N	2026-06-03	2026-06-07	131.23359580000002	2	1	\N	\N	14	\N	1	\N	\N
158	3	32	001	2024-09-14	37	\N	\N	-70.254222	43.67071	t	\N	2	f	\N	\N	\N	2026-03-11	2026-05-21	98.42519685	\N	\N	\N	\N	\N	\N	\N	\N	\N
177	3	30	002	2025-05-07	37	\N	\N	-69.0037	44.4063	t	\N	2	f	\N	American	\N	2026-03-11	2026-05-21	134.514435695	\N	\N	\N	\N	21	\N	1	\N	\N
320	3	19	021	2025-06-01	47	\N	\N	-68.726085	44.740038	t	\N	2	f	\N	\N	\N	2026-06-03	2026-06-13	131.23359580000002	2	1	\N	\N	63	\N	1	\N	\N
350	3	40	002	2026-06-05	85	\N	\N	-70.207317	44.09292	t	\N	1	t	\N	\N	\N	2026-06-07	2026-06-13	157.48031496000002	1	1	\N	\N	42	\N	55	\N	\N
325	3	19	027	2025-06-01	47	\N	\N	-68.726193	44.739784	t	\N	1	t	\N	\N	\N	2026-06-03	2026-06-13	131.23359580000002	2	1	\N	\N	58	\N	52	\N	\N
319	3	19	020	2025-06-01	47	\N	\N	-68.726023	44.740075	t	\N	2	f	\N	\N	\N	2026-06-03	2026-06-13	131.23359580000002	2	1	\N	\N	32	\N	1	\N	\N
326	3	19	028	2025-06-01	47	\N	\N	-68.726182	44.739737	t	\N	2	f	\N	\N	\N	2026-06-03	2026-06-13	131.23359580000002	2	1	\N	\N	32	\N	1	\N	\N
352	3	40	008	2026-06-05	85	\N	\N	-70.207231	44.092921	t	1	1	t	\N	\N	\N	2026-06-07	2026-09-12	157.48031496000002	1	1	3	\N	41	\N	1	\N	\N
351	3	40	007	2026-06-05	85	\N	\N	-70.207196	44.092926	t	1	2	f	\N	\N	\N	2026-06-07	2026-09-12	157.48031496000002	1	1	3	\N	49	\N	55	\N	\N
349	3	40	009	2026-06-05	85	\N	\N	-70.207302	44.092996	t	1	1	t	\N	\N	\N	2026-06-07	2026-09-12	157.48031496000002	1	1	3	\N	14	\N	55	\N	Black Oak
305	3	49	003	2023-11-01	55	\N	\N	-70.795474	44.123859	t	1	3	t	\N	\N	\N	2026-05-28	2026-06-13	816.929133855	2	1	\N	Along property line	\N	\N	\N	\N	\N
306	3	49	004	2023-11-01	55	\N	\N	-70.795614	44.123921	t	1	3	t	\N	\N	\N	2026-05-28	2026-06-13	816.929133855	2	1	\N	Next to chokecherry trees	\N	\N	\N	\N	\N
307	3	49	005	2023-11-01	55	\N	\N	-70.795888	44.123896	t	2	3	t	\N	\N	\N	2026-05-28	2026-06-13	816.929133855	2	1	\N	Over the stone bridge	\N	\N	\N	\N	\N
297	3	37	009	2023-07-29	90	\N	\N	-68.23309	45.338913	t	\N	3	t	\N	\N	BIG one	2026-05-24	2026-06-13	344.488188975	1	1	\N	Third tree on right shoulder of Moosehorn Bend Road in small clearing with two others on this side. All three on this side form large triangle.	\N	\N	\N	\N	\N
303	3	49	001	2023-11-01	55	\N	\N	-70.796294	44.123565	t	1	3	t	\N	\N	\N	2026-05-28	2026-06-13	816.929133855	2	1	\N	Up a slight hill from the driveway	\N	\N	\N	\N	Purchased from ACF at Fryeburg Fair 2023
299	3	35	002	2026-05-27	41	\N	\N	-70.714205	43.997016	t	1	1	t	\N	\N	\N	2026-05-28	2026-09-23	636.48293963	1	2	3	\N	41	\N	1	\N	\N
304	3	49	002	2023-11-01	55	\N	\N	-70.79597	44.123825	t	2	3	t	\N	\N	\N	2026-05-28	2026-06-13	816.929133855	2	1	\N	About 50 feet from 001	\N	\N	\N	\N	\N
105	3	11	005	2025-06-29	47	\N	\N	-68.690482	44.596558	t	\N	2	f	\N	American	\N	2026-02-01	2026-06-26	158.34178079528328	2	1	\N	\N	37	\N	1	\N	\N
298	3	35	001	2026-05-27	41	\N	\N	-70.714028	43.997138	t	1	2	f	\N	\N	\N	2026-05-28	2026-09-23	646.325459315	1	2	\N	Very straight and robust trunk	\N	\N	\N	\N	\N
300	3	35	003	2026-05-27	41	\N	\N	-70.713432	43.996691	t	1	2	f	\N	\N	\N	2026-05-28	2026-09-23	623.35958005	2	1	\N	\N	32	\N	1	\N	\N
301	3	35	004	2026-05-27	41	\N	\N	-70.7134	43.996647	t	1	2	f	\N	\N	\N	2026-05-28	2026-09-23	623.35958005	2	1	\N	\N	11	\N	1	\N	\N
141	3	21	003	2024-05-17	47	\N	\N	-68.728303	44.738511	t	1	2	f	Meadowview origin	Hybrid	\N	2026-02-01	2026-06-28	137.640063869705	\N	\N	1	\N	20	\N	1	\N	Orono High School B3F4
138	3	9	006	2024-06-14	47	\N	\N	-68.222332	44.519838	t	1	2	f	Meadowview origin	Hybrid	\N	2026-02-01	2026-06-28	20.44474111354928	1	1	1	\N	\N	\N	\N	\N	Orono High School B3F4
52	3	23	004	2025-05-30	41	\N	\N	-70.61263	43.91182	t	2	2	f	\N	\N	\N	2026-02-01	2026-07-20	383.1767407590307	\N	\N	\N	\N	\N	\N	\N	\N	\N
51	3	23	003	2025-05-30	41	\N	\N	-70.61175	43.9124	t	1	2	t	\N	\N	\N	2026-02-01	2026-07-20	345.1806276501104	\N	\N	\N	\N	\N	\N	\N	\N	\N
50	3	23	002	2025-05-30	41	\N	\N	-70.611784	43.912445	t	1	2	t	\N	\N	\N	2026-02-01	2026-07-20	345.4007987660798	\N	\N	\N	\N	\N	\N	\N	\N	\N
54	3	23	006	2025-05-30	41	\N	\N	-70.60935	43.912625	t	1	2	f	\N	\N	In shade	2026-02-01	2026-07-20	265.58398798687637	\N	\N	\N	\N	\N	\N	\N	\N	\N
55	3	23	007	2025-05-30	41	\N	\N	-70.60949	43.9126	t	1	2	f	\N	\N	\N	2026-02-01	2026-07-20	274.74934913974795	\N	\N	\N	\N	\N	\N	\N	\N	\N
56	3	23	008	2025-05-30	41	\N	\N	-70.60954	43.91282	t	1	2	f	\N	\N	In dense shade	2026-02-01	2026-07-20	262.8280944013124	\N	\N	\N	\N	\N	\N	\N	\N	\N
11	3	12	007	2025-06-13	42	\N	\N	-70.81019	43.2211	t	1	2	f	\N	\N	Could compare to #6 which has same Perkins parent (Tall vs Short tube)	2026-02-01	2026-09-05	77.17909396579392	\N	\N	\N	South; Closest to gravel road up into field	58	\N	52	\N	\N
166	3	33	001	2025-06-05	37	\N	\N	-68.87044318838167	44.164813933217665	f	\N	2	f	\N	\N	\N	2026-03-11	2026-09-11	88.582677165	\N	\N	\N	\N	\N	\N	\N	\N	\N
302	3	35	005	2026-05-27	41	\N	\N	-70.7134	43.996602	t	1	1	t	\N	\N	\N	2026-05-28	2026-09-23	623.35958005	2	1	\N	\N	41	\N	1	\N	\N
43	3	18	002	2024-07-24	46	\N	\N	-70.72356	43.982575	t	1	2	f	\N	American	\N	2026-02-01	2026-12-25	889.5964419054054	\N	\N	\N	\N	54	\N	1	\N	Pure Cidentatr, Schoodic Lake Rd, Brownville, ME
179	3	34	002	2025-07-02	37	\N	\N	-70.073799	43.829804	t	\N	1	t	\N	\N	\N	2026-03-11	2026-05-28	45.93175853	\N	\N	\N	\N	22	\N	1	\N	\N
180	3	34	003	2025-07-02	37	\N	\N	-70.07379	43.829755	t	\N	1	t	\N	\N	\N	2026-03-11	2026-05-28	45.93175853	\N	\N	\N	\N	2	\N	1	\N	\N
181	3	34	004	2025-07-02	37	\N	\N	-70.073806	43.829696	t	\N	1	t	\N	\N	\N	2026-03-11	2026-05-28	45.93175853	\N	\N	\N	\N	58	\N	52	\N	\N
182	3	34	005	2025-07-02	37	\N	\N	-70.073813	43.829638	t	\N	1	t	\N	\N	\N	2026-03-11	2026-05-28	45.93175853	\N	\N	\N	\N	33	\N	52	\N	\N
162	3	32	005	2024-09-14	37	\N	\N	-70.254035	43.67085	t	\N	2	f	\N	\N	\N	2026-03-11	2026-05-21	98.42519685	\N	\N	\N	\N	\N	\N	\N	\N	Pure C. dentata
165	3	32	008	2024-09-14	37	\N	\N	-70.25416	43.670703	t	\N	2	f	\N	\N	\N	2026-03-11	2026-05-21	98.42519685	\N	\N	\N	\N	20	\N	1	\N	\N
163	3	32	006	2024-09-14	37	\N	\N	-70.254064	43.670788	t	\N	2	f	\N	\N	\N	2026-03-11	2026-05-21	98.42519685	\N	\N	\N	\N	54	\N	1	\N	\N
6	3	12	002	2025-06-13	42	\N	\N	-70.81022	43.22131	t	2	2	f	\N	\N	\N	2026-02-01	2026-05-21	79.80566580509355	\N	\N	\N	\N	10	\N	1	\N	\N
344	3	19	033	2026-06-05	47	\N	\N	-68.725958	44.739807	t	\N	2	f	\N	\N	\N	2026-06-07	2026-06-07	131.23359580000002	2	1	\N	\N	18	\N	1	\N	Meadowview
345	3	19	034	2026-06-05	47	\N	\N	-68.725849	44.740214	t	\N	1	t	\N	\N	\N	2026-06-07	2026-06-07	131.23359580000002	2	1	\N	\N	20	\N	1	\N	\N
346	3	19	035	2026-06-05	47	\N	\N	-68.725854	44.740191	t	\N	1	t	\N	\N	\N	2026-06-07	2026-06-07	131.23359580000002	2	1	\N	\N	49	\N	1	\N	\N
348	3	19	036	2026-06-05	47	\N	\N	-68.725927	44.740198	t	\N	1	t	\N	\N	\N	2026-06-07	2026-06-07	131.23359580000002	2	1	\N	\N	32	\N	1	\N	\N
149	3	31	007	2024-06-14	37	\N	\N	-70.156393	43.821634	t	\N	2	f	\N	Hybrid	\N	2026-03-11	2026-05-29	55.774278215	1	1	\N	\N	49	\N	1	\N	\N
330	3	39	009	2026-06-03	85	\N	\N	-70.23167	44.103337	t	1	2	t	\N	\N	\N	2026-06-07	2026-09-12	160.761154855	1	1	3	\N	8	\N	55	\N	\N
339	3	41	001	2026-06-05	111	\N	\N	-70.452469	43.680226	t	2	1	t	\N	\N	Planted on June 5th, 2026	2026-06-07	2026-07-22	269.02887139	3	1	3	17 feet from the Parking lot. You have to step over the curb and walk down about a 12 inch decline over grass	8	\N	55	\N	\N
340	3	41	002	2026-06-05	111	\N	\N	-70.452336	43.679994	t	1	1	t	\N	\N	Planted on June 5th, 2026	2026-06-07	2026-07-22	269.02887139	3	1	3	28 feet from parking lot. You have to step over the curb and go down an incline of approximately 3 feet over grass	42	\N	55	\N	\N
332	3	39	007	2026-06-03	85	\N	\N	-70.231735	44.103337	t	1	2	t	\N	\N	\N	2026-06-07	2026-09-12	160.761154855	1	1	3	\N	12	\N	55	\N	\N
336	3	39	003	2026-06-03	85	\N	\N	-70.231613	44.103269	t	2	2	t	\N	\N	\N	2026-06-07	2026-09-12	160.761154855	1	1	3	\N	8	\N	55	\N	\N
334	3	39	006	2026-06-03	85	\N	\N	-70.231716	44.103457	t	1	2	t	\N	\N	\N	2026-06-07	2026-09-12	160.761154855	1	1	3	\N	41	\N	1	\N	\N
335	3	39	004	2026-06-03	85	\N	\N	-70.231634	44.103311	t	2	2	t	\N	\N	\N	2026-06-07	2026-09-12	160.761154855	1	1	3	\N	49	\N	55	\N	\N
234	3	5	011	2026-05-15	47	\N	\N	-68.751907	44.802788	t	\N	1	t	\N	\N	Planted 5/15/2026 with City of Brewer	2026-05-16	2026-06-13	88.582677165	1	1	\N	15 yards from parking lot	42	\N	1	\N	\N
243	3	44	021	2026-05-15	47	\N	\N	-68.761882	44.78031	t	\N	2	f	\N	\N	Planted 5/15/2026 by City of Brewer	2026-05-16	2026-06-13	101.706036745	1	1	\N	30 feet from parking lot	41	\N	1	\N	\N
242	3	44	020	2026-05-15	47	\N	\N	-68.761906	44.780191	t	\N	1	t	\N	\N	Planted 5/15/2026 by City of Brewer	2026-05-16	2026-06-13	101.706036745	1	1	\N	30 feet from parking lot	41	\N	1	\N	Rowe Orchard, Hope
240	3	44	018	2026-05-15	47	\N	\N	-68.760282	44.780352	t	\N	2	f	\N	\N	Planted 5/15/2026 by City of Brewer	2026-05-16	2026-06-13	111.54855643	1	1	\N	30 feet from parking lot	32	\N	1	\N	\N
241	3	44	019	2026-05-15	47	\N	\N	-68.760313	44.78043	t	\N	1	t	\N	\N	Planted 5/15/2026 by City of Brewer	2026-05-16	2026-06-13	82.02099737500001	1	1	\N	30 feet from parking lot	41	\N	1	\N	Rowe orchard, Hope
239	3	4	017	2026-05-15	47	\N	\N	-68.754509	44.786582	t	\N	2	f	\N	\N	Planted 5/15/2026 by City of Brewer	2026-05-16	2026-06-13	101.706036745	2	1	\N	Walk from pool playground	8	\N	1	\N	\N
237	3	4	014	2026-05-15	47	\N	\N	-68.754515	44.786474	t	\N	1	t	\N	\N	Planted 5/15/2026 by City of Brewer	2026-05-16	2026-06-13	101.706036745	2	1	\N	Walk from pool playground	49	\N	1	\N	\N
236	3	4	013	2026-05-15	47	\N	\N	-68.754591	44.786539	t	\N	2	f	\N	\N	Planted 5/15/2026 by City of Brewer	2026-05-16	2026-06-13	91.86351706	2	1	\N	Walk from pool playground	8	\N	1	\N	\N
238	3	4	015	2026-05-15	47	\N	\N	-68.754438	44.786515	t	\N	1	t	\N	\N	Planted 5/15/2026 by City of Brewer	2026-05-16	2026-06-13	101.706036745	2	1	\N	Walk from pool playground	13	\N	1	\N	\N
90	3	2	001	2024-06-10	47	\N	\N	-68.781597	44.830207	t	1	2	f	Meadowview origin	Hybrid	\N	2026-02-01	2026-06-15	226.3493247398973	\N	\N	1	\N	32	\N	1	\N	Orono High School; Advanced hybrid B3F4
235	3	5	012	2026-05-15	47	\N	\N	-68.751788	44.802731	t	\N	2	f	\N	\N	Planted 5/15/2026 with City of Brewer	2026-05-16	2026-06-13	88.582677165	1	1	\N	15 yards from parking lot	8	\N	1	\N	\N
7	3	12	003	2025-06-13	42	\N	\N	-70.81014	43.22127	t	1	2	f	\N	\N	Could compare to #6 which has same Fort Point  parent (Tall vs Short tube)	2026-02-01	2026-09-05	79.78643587665668	\N	\N	\N	\N	33	\N	1	\N	\N
94	3	2	005	2024-06-10	47	\N	\N	-68.71349	44.830109	t	1	2	f	Meadowview origin	Hybrid	\N	2026-02-01	2026-06-15	120.7201287974272	\N	\N	1	\N	49	\N	1	\N	What is the "Advanced hybrid B3F4" part? - Faust, Winterport; Advanced hybrid B3F4
49	3	23	001	2025-05-30	41	\N	\N	-70.6119	43.9125	t	1	2	t	\N	\N	\N	2026-02-01	2026-07-20	350.54713592551326	\N	\N	\N	\N	\N	\N	\N	\N	\N
146	3	31	004	2024-06-14	37	\N	\N	-70.156526	43.821488	t	2	2	f	\N	American	\N	2026-03-11	2026-06-15	55.774278215	1	1	1	\N	39	\N	1	\N	\N
15	3	15	027	2025-06-21	41	\N	\N	-70.612588	44.080647	t	1	2	f	\N	\N	\N	2026-02-01	2026-09-15	380.36585445517153	\N	\N	3	\N	58	\N	52	\N	\N
91	3	2	002	2024-06-10	47	\N	\N	-68.781484	44.830137	t	2	2	f	Meadowview origin	Hybrid	\N	2026-02-01	2026-07-26	224.9604394756367	\N	\N	1	\N	16	\N	1	\N	Orono High School; Advanced hybrid B3F4
342	3	41	004	2026-06-05	111	\N	\N	-70.452095	43.679612	t	1	1	t	\N	\N	Planted on June 5th, 2026	2026-06-07	2026-07-22	269.02887139	3	1	3	38 feet from the small parking lot behind the farmhouse. No curb. Fairly flat. Across grass. Doable in a wheel chair on a dry day. One foot incline.	13	\N	55	\N	White tag says “Fort Point Stockton springs OA (spelling unclear)”
9	3	12	005	2025-06-13	42	\N	\N	-70.8101	43.22117	t	2	2	f	\N	\N	\N	2026-02-01	2026-09-05	79.68258299275597	\N	\N	\N	\N	36	\N	1	\N	\N
5	3	12	001	2025-06-13	42	\N	\N	-70.81036	43.22125	t	2	2	f	\N	\N	\N	2026-02-01	2026-09-05	75.33077420848495	\N	\N	\N	North; Furthest from gravel road up into field	22	\N	1	\N	\N
98	3	3	010	2025-07-01	47	\N	\N	-68.768644	44.776192	t	2	1	t	\N	\N	\N	2026-02-01	2026-05-21	88.66876725669181	\N	\N	1	\N	\N	\N	\N	\N	\N
121	3	22	001	2025-07-10	47	\N	\N	-68.453169	44.971438	t	2	2	f	\N	American	Seedling survived 2025 drought	2026-02-01	2026-06-10	268.2356782587383	\N	\N	1	\N	26	\N	1	\N	\N
130	3	22	010	2025-07-10	47	\N	\N	-68.452159	44.972124	t	1	1	t	Meadowview origin	Hybrid	I missed this tree when numbering in 6.8.2025. it is now tree #010	2026-02-01	2026-06-10	269.0370400494737	\N	\N	1	\N	32	\N	1	\N	Faust Winterport B3F4
97	3	3	009	2025-07-01	47	\N	\N	-68.768644	44.776205	t	1	2	f	\N	\N	\N	2026-02-01	2026-05-21	88.5375306547232	\N	\N	1	\N	\N	\N	\N	\N	\N
24	3	27	007	2024-06-09	42	\N	\N	-70.8025	43.459166	f	\N	4	f	\N	\N	\N	2026-02-01	2026-05-24	415.8306755506757	\N	\N	\N	\N	54	\N	1	\N	\N
96	3	3	008	2025-07-01	47	\N	\N	-68.76858	44.776389	t	1	1	t	\N	\N	\N	2026-02-01	2026-05-21	86.95427479369157	\N	\N	1	\N	\N	\N	\N	\N	\N
125	3	22	005	2025-07-10	47	\N	\N	-68.452394	44.971286	t	1	1	t	\N	American	Correct designation should be Fort Point #1 (mother) X Perkins (father)	2026-02-01	2026-06-10	260.6427033307237	\N	\N	1	\N	33	\N	52	\N	\N
26	3	27	009	2024-06-09	42	\N	\N	-70.8025	43.459166	f	\N	4	f	\N	\N	\N	2026-02-01	2026-05-24	415.8306755506757	\N	\N	\N	\N	54	\N	1	\N	\N
151	3	31	009	2024-06-14	37	\N	\N	-70.156447	43.821704	t	\N	2	f	\N	American	\N	2026-03-11	2026-05-28	55.774278215	1	1	\N	\N	54	\N	1	\N	\N
145	3	31	003	2024-06-14	37	\N	\N	-70.156554	43.821545	t	\N	2	f	\N	American	\N	2026-03-11	2026-05-29	55.774278215	1	1	\N	\N	20	\N	1	\N	\N
144	3	31	002	2024-06-14	37	\N	\N	-70.156623	43.821483	t	\N	2	f	\N	Hybrid	\N	2026-03-11	2026-05-29	55.774278215	1	1	\N	\N	32	\N	1	\N	\N
111	3	19	004	2024-05-17	47	\N	\N	-68.725901	44.739708	t	\N	2	f	\N	American	\N	2026-02-01	2026-06-03	136.09635045088362	2	1	\N	\N	54	\N	1	\N	\N
152	3	31	010	2024-06-14	37	\N	\N	-70.156474	43.821625	t	\N	2	f	\N	American	\N	2026-03-11	2026-05-28	55.774278215	1	1	\N	\N	10	\N	1	\N	\N
148	3	31	006	2024-06-14	37	\N	\N	-70.156458	43.821425	t	\N	2	f	\N	Hybrid	\N	2026-03-11	2026-05-29	55.774278215	1	1	\N	\N	16	\N	1	\N	\N
143	3	31	001	2024-06-14	37	\N	\N	-70.156688	43.821519	t	\N	2	f	\N	American	\N	2026-03-11	2026-05-29	55.774278215	1	1	\N	\N	19	\N	1	\N	\N
129	3	22	009	2025-07-10	47	\N	\N	-68.451997	44.972137	t	1	1	t	\N	American	\N	2026-02-01	2026-06-13	271.23907661928274	\N	\N	1	\N	32	\N	1	\N	Correct designation is Faust, Winterport Mix
245	8	7	ME-BR004	2026-04-26	41	\N	\N	-70.711121	44.000898	t	\N	\N	\N	\N	\N	Burrs	2026-05-16	2026-06-13	872.70341207	2	2	\N	\N	\N	\N	\N	\N	\N
354	3	40	003	2026-06-05	85	\N	\N	-70.207029	44.092938	t	1	2	f	\N	\N	\N	2026-06-07	2026-09-12	183.72703412	1	1	3	\N	32	\N	55	\N	\N
353	3	40	004	2026-06-05	85	\N	\N	-70.207169	44.092807	t	1	2	f	\N	\N	\N	2026-06-07	2026-09-12	160.761154855	1	1	3	\N	49	\N	55	\N	\N
92	3	2	003	2024-06-10	47	\N	\N	-68.781415	44.830018	t	1	2	f	Meadowview origin	Hybrid	\N	2026-02-01	2026-06-15	224.4587967561721	\N	\N	1	\N	16	\N	1	\N	\N
4	7	6	-70.716516 43.997666	2025-10-03	41	\N	\N	-70.716516	43.997666	t	\N	\N	\N	\N	\N	\N	2026-02-01	2026-06-13	679.9673062733888	\N	\N	\N	Wild Tree	\N	\N	\N	\N	\N
93	3	2	004	2024-06-10	47	\N	\N	-68.781417	44.830117	t	2	2	f	Meadowview origin	Hybrid	\N	2026-02-01	2026-06-15	224.4933392933667	\N	\N	1	\N	49	\N	1	\N	\N
75	3	26	016	2025-05-31	41	\N	\N	-70.57	43.91599	t	1	2	f	\N	American	\N	2026-02-01	2026-12-25	274.3401202191723	\N	\N	3	\N	20	\N	1	\N	\N
30	3	17	009	2024-07-25	41	\N	\N	-70.50686	44.02586	t	1	2	f	\N	\N	\N	2026-02-01	2026-06-25	608.8328618907874	\N	\N	3	\N	\N	\N	\N	\N	Orono high school, Meadowview, Advanced hybrid B3F4
106	3	11	006	2025-06-29	47	\N	\N	-68.69043	44.596655	t	1	1	t	\N	American	\N	2026-02-01	2026-06-26	159.04852607708548	2	1	1	\N	58	\N	52	\N	\N
104	3	11	004	2025-06-29	47	\N	\N	-68.690625	44.596508	t	\N	2	f	\N	American	\N	2026-02-01	2026-06-26	156.74045893957904	2	1	\N	\N	57	\N	1	\N	Which one? - Buxton School
23	3	14	003	2025-05-27	58	\N	\N	-70.348	44.230962	t	2	1	t	\N	\N	\N	2026-02-01	2026-09-27	347.7672628116229	\N	\N	3	\N	33	\N	52	\N	\N
101	3	11	001	2025-06-29	47	\N	\N	-68.691242	44.596314	t	1	1	t	Meadowview origin	Hybrid	\N	2026-02-01	2026-06-26	135.8915232297622	2	1	1	\N	32	\N	1	\N	Faust Winterport B3F4
103	3	11	002	2025-06-29	47	\N	\N	-68.690636	44.596651	t	1	2	f	Meadowview origin	Hybrid	\N	2026-02-01	2026-06-26	156.54267789650464	2	1	1	\N	32	\N	1	\N	Faust Winterport B3F4
102	3	11	003	2025-06-29	47	\N	\N	-68.690755	44.596663	t	1	1	t	\N	American	\N	2026-02-01	2026-06-26	154.79184693496623	2	1	1	\N	33	\N	52	\N	hand pollination
107	3	10	007	2025-06-29	47	\N	\N	-68.688195	44.595476	t	1	1	t	\N	American	\N	2026-02-01	2026-06-26	192.24192516092776	2	1	1	\N	40	\N	52	\N	hand pollination
110	3	10	009	2025-06-29	47	\N	\N	-68.687953	44.595424	t	1	1	t	Meadowview origin	Hybrid	\N	2026-02-01	2026-06-26	194.0716657903456	2	1	1	\N	17	\N	1	\N	\N
19	3	16	023	2025-06-21	41	\N	\N	-70.52979	43.96591	t	1	1	t	\N	\N	\N	2026-02-01	2026-08-31	697.6785657771569	\N	\N	\N	\N	33	\N	52	\N	\N
20	3	16	025	2025-06-21	41	\N	\N	-70.52979	43.96575	t	1	1	t	\N	\N	\N	2026-02-01	2026-08-31	688.5133798408264	\N	\N	\N	\N	26	\N	1	\N	\N
3	3	1	003	2025-07-16	41	\N	\N	-71.607069	42.720331	t	\N	1	t	\N	\N	\N	2026-02-01	2026-06-28	384.0749718310811	\N	\N	\N	\N	44	\N	\N	\N	\N
12	3	15	016	2025-06-21	41	\N	\N	-70.612179	44.080578	t	1	2	f	\N	\N	\N	2026-02-01	2026-09-15	381.52015084709586	\N	\N	3	\N	3	\N	1	\N	\N
16	3	15	029	2025-06-21	41	\N	\N	-70.612525	44.080892	t	2	2	f	\N	\N	\N	2026-02-01	2026-07-11	380.7731059413007	\N	\N	3	\N	25	\N	1	\N	\N
18	3	16	011	2025-06-21	41	\N	\N	-70.5298	43.96585	t	2	2	f	\N	Meadowview hybrid	\N	2026-02-01	2026-08-31	693.6039483272153	\N	\N	3	\N	17	\N	1	\N	TACF Meadowview Research Farms, Meadowview VA - Blight level 1 mother
8	3	12	004	2025-06-13	42	\N	\N	-70.81012	43.22122	t	2	1	t	\N	\N	\N	2026-02-01	2026-09-05	79.89653395104595	\N	\N	\N	\N	21	\N	1	\N	\N
10	3	12	006	2025-06-13	42	\N	\N	-70.81009	43.22111	t	1	1	t	\N	\N	\N	2026-02-01	2026-09-05	78.50147858816273	\N	\N	\N	\N	33	\N	52	\N	\N
153	3	29	001	2024-05-24	37	\N	\N	-69.2082546	43.95999864215249	f	\N	2	f	\N	American	\N	2026-03-11	2026-09-11	72.17847769000001	\N	\N	\N	\N	20	\N	1	\N	\N
154	3	29	002	2024-05-24	37	\N	\N	-69.2082546	43.95999864215249	f	\N	2	f	\N	American	\N	2026-03-11	2026-09-11	72.17847769000001	\N	\N	\N	\N	20	\N	1	\N	\N
157	3	29	005	2024-05-24	37	\N	\N	-69.2082546	43.95999864215249	f	\N	2	f	\N	American	\N	2026-03-11	2026-09-11	72.17847769000001	\N	\N	\N	\N	54	\N	1	\N	\N
156	3	29	004	2024-05-24	37	\N	\N	-69.2082546	43.95999864215249	f	\N	2	f	\N	American	\N	2026-03-11	2026-09-11	72.17847769000001	\N	\N	\N	\N	10	\N	1	\N	\N
355	3	40	001	2026-06-05	85	\N	\N	-70.207221	44.092848	t	2	1	t	\N	\N	\N	2026-06-07	2026-09-12	160.761154855	1	1	3	\N	8	\N	55	\N	\N
114	3	19	007	2024-05-17	47	\N	\N	-68.725962	44.73986	t	\N	2	f	\N	American	\N	2026-02-01	2026-06-03	137.57966449441264	2	1	\N	\N	54	\N	1	\N	\N
116	3	19	009	2024-05-17	47	\N	\N	-68.725876	44.740012	t	\N	2	f	\N	American	\N	2026-02-01	2026-06-03	138.1489655264098	2	1	\N	\N	54	\N	1	\N	\N
115	3	19	008	2024-05-17	47	\N	\N	-68.725851	44.739922	t	\N	2	f	\N	American	\N	2026-02-01	2026-06-06	137.3023980682173	2	1	\N	\N	63	\N	1	\N	\N
122	3	22	002	2025-07-10	47	\N	\N	-68.453151	44.97144	t	1	2	f	Meadowview origin	Hybrid	\N	2026-02-01	2026-06-10	268.36691486070686	\N	\N	1	\N	17	\N	1	\N	\N
123	3	22	003	2025-07-10	47	\N	\N	-68.453109	44.971383	t	1	1	t	\N	American	\N	2026-02-01	2026-06-10	267.7992658628833	\N	\N	1	\N	34	\N	1	\N	\N
31	3	17	010	2024-07-25	41	\N	\N	-70.50671	44.02588	t	1	2	f	\N	\N	\N	2026-02-01	2026-05-21	607.6184664943153	\N	\N	\N	\N	16	\N	1	\N	Where does 'Meadowview' and 'B3F3' go? - D3-27-116xop, Meadowview, VA, B3F3
337	3	39	002	2026-06-03	85	\N	\N	-70.231554	44.103253	t	1	2	t	\N	\N	\N	2026-06-07	2026-09-12	160.761154855	1	1	3	\N	32	\N	55	\N	\N
333	3	39	005	2026-06-03	85	\N	\N	-70.231817	44.103413	t	1	2	t	\N	\N	\N	2026-06-07	2026-09-12	160.761154855	1	1	3	\N	32	\N	55	\N	\N
127	3	22	007	2025-07-10	47	\N	\N	-68.451921	44.971924	t	1	1	t	\N	American	Correct designation is Fort Point #1 ( mother) X Perkins (father)	2026-02-01	2026-06-24	588.3914404886305	\N	\N	1	\N	33	\N	52	\N	hand pollination
46	3	18	005	2024-07-24	46	\N	\N	-70.723734	43.982485	t	1	2	f	\N	American	\N	2026-02-01	2026-12-25	891.3884485703612	\N	\N	3	\N	19	\N	1	\N	Where does 'Pure American go' and what is 'Eddington'? - Cornville Pure American, Peppard/Eddington
45	3	18	004	2024-07-24	46	\N	\N	-70.723654	43.982513	t	1	2	f	\N	American	\N	2026-02-01	2026-12-25	890.8733142362917	\N	\N	3	\N	20	\N	1	\N	\N
44	3	18	003	2024-07-24	46	\N	\N	-70.723605	43.982545	t	2	2	f	\N	American	\N	2026-02-01	2026-12-25	890.1213883231223	\N	\N	3	\N	54	\N	1	\N	\N
64	3	26	003	2025-05-31	41	\N	\N	-70.56946	43.91628	t	1	1	t	\N	American	\N	2026-02-01	2026-12-25	274.85124961873055	\N	\N	3	\N	22	\N	1	\N	\N
48	3	18	021	2025-06-21	46	\N	\N	-70.723109	43.982071	t	2	1	t	\N	Meadowview hybrid	\N	2026-02-01	2026-09-09	900.267482138611	\N	\N	3	\N	17	\N	1	\N	TACF Meadowview Research Farms, Meadowview VA - Blight level 1 mother
39	3	17	020	2025-06-21	41	\N	\N	-70.50864	44.02656	t	1	1	t	\N	\N	\N	2026-02-01	2026-09-09	600.8582420096153	\N	\N	3	\N	58	\N	52	\N	\N
33	3	17	013	2025-06-21	41	\N	\N	-70.50709	44.02565	t	1	2	f	\N	American	\N	2026-02-01	2026-12-25	610.7404108330627	\N	\N	3	\N	20	\N	1	\N	\N
36	3	17	017	2025-06-21	41	\N	\N	-70.50745	44.02584	t	1	2	f	\N	\N	\N	2026-02-01	2026-09-09	613.6100444747597	\N	\N	3	\N	34	\N	1	\N	\N
41	3	17	028	2025-06-21	41	\N	\N	-70.50752	44.02588	t	2	1	t	\N	Meadowview hybrid	\N	2026-02-01	2026-09-09	613.6100444747597	\N	\N	3	\N	17	\N	1	\N	TACF Meadowview Research Farms, Meadowview VA - Blight level 1 mother
167	3	33	002	2025-06-05	37	\N	\N	-68.87044318838167	44.164813933217665	f	\N	2	f	\N	\N	\N	2026-03-11	2026-09-11	88.582677165	\N	\N	\N	\N	\N	\N	\N	\N	\N
71	3	26	010	2025-05-31	41	\N	\N	-70.56945	43.91635	t	1	2	f	\N	American	\N	2026-02-01	2026-12-25	274.5401415215047	\N	\N	3	\N	33	\N	52	\N	\N
35	3	17	015	2025-06-21	41	\N	\N	-70.50679	44.02588	t	1	2	f	\N	Meadowview hybrid	\N	2026-02-01	2026-09-09	608.4463859893126	\N	\N	3	\N	17	\N	1	\N	TACF Meadowview Research Farms, Meadowview VA - Blight level 1 mother
32	3	17	012	2025-06-21	41	\N	\N	-70.506251	44.02616	t	1	1	t	\N	\N	\N	2026-02-01	2026-09-09	598.0542391836668	\N	\N	3	\N	25	\N	1	\N	\N
108	3	10	008	2025-06-29	47	\N	\N	-68.688168	44.59538	t	1	2	f	\N	American	\N	2026-02-01	2026-06-26	192.9443776538787	2	1	1	\N	3	\N	1	\N	We don't have any "Grove Cemetary" - Grove Cemetary, Belfast
124	3	22	004	2025-07-10	47	\N	\N	-68.452886	44.971194	t	1	1	t	\N	\N	lost tag	2026-02-01	2026-06-28	264.21320000994024	\N	\N	1	\N	23	\N	1	\N	\N
57	3	23	009	2025-05-30	41	\N	\N	-70.60991	43.91261	t	1	2	f	\N	\N	\N	2026-02-01	2026-07-20	285.60449107503894	\N	\N	\N	\N	\N	\N	\N	\N	\N
37	3	17	018	2025-06-21	41	\N	\N	-70.50871	44.02644	t	1	1	t	\N	\N	\N	2026-02-01	2026-09-09	601.429094951111	\N	\N	3	\N	33	\N	52	\N	\N
68	3	26	007	2025-05-31	41	\N	\N	-70.5692	43.9164	t	2	1	t	\N	American	\N	2026-02-01	2026-12-25	273.22649891385134	\N	\N	3	\N	34	\N	1	\N	\N
58	3	25	013	2025-05-31	41	\N	\N	-70.5719	43.91648	t	2	1	t	\N	American	\N	2026-02-01	2026-12-25	274.70982547050414	\N	\N	3	\N	23	\N	1	\N	\N
59	3	25	014	2025-05-31	41	\N	\N	-70.571795	43.916515	t	1	2	f	\N	American	\N	2026-02-01	2026-12-25	276.2650906121362	\N	\N	3	\N	23	\N	1	\N	\N
66	3	26	005	2025-05-31	41	\N	\N	-70.56921	43.91595	t	2	1	t	\N	Meadowview hybrid	\N	2026-02-01	2026-09-23	273.9861092924896	\N	\N	3	\N	17	\N	1	\N	TACF Meadowview Research Farms, Meadowview VA - Blight level 1 mother
63	3	26	002	2025-05-31	41	\N	\N	-70.56943	43.91621	t	1	2	f	\N	American	\N	2026-02-01	2026-12-25	274.41478716381886	\N	\N	3	\N	23	\N	1	\N	\N
69	3	26	008	2025-05-31	41	\N	\N	-70.56947	43.91602	t	1	2	f	\N	American	\N	2026-02-01	2026-12-25	273.8797032654625	\N	\N	3	\N	40	\N	52	\N	\N
47	3	18	006	2024-07-24	46	\N	\N	-70.723804	43.98246	t	1	2	f	\N	American	\N	2026-02-01	2026-12-25	891.7165525933278	\N	\N	3	\N	20	\N	1	\N	\N
61	3	25	020	2025-05-31	41	\N	\N	-70.57174	43.91649	t	1	2	f	\N	American	\N	2026-02-01	2026-12-25	276.4504939153132	\N	\N	3	\N	36	\N	1	\N	\N
67	3	26	006	2025-05-31	41	\N	\N	-70.56946	43.91599	t	1	2	f	\N	American	\N	2026-02-01	2026-12-25	273.0923086733368	\N	\N	3	\N	\N	\N	\N	\N	Which one? - Buxton Elementary
65	3	26	004	2025-05-31	41	\N	\N	-70.56945	43.91645	t	1	2	f	\N	American	\N	2026-02-01	2026-12-25	275.0864642620841	\N	\N	3	\N	58	\N	52	\N	\N
168	3	33	003	2025-06-05	37	\N	\N	-68.87044318838167	44.164813933217665	f	\N	2	f	\N	\N	\N	2026-03-11	2026-09-11	88.582677165	\N	\N	\N	\N	\N	\N	\N	\N	\N
169	3	33	004	2025-06-05	37	\N	\N	-68.87044318838167	44.164813933217665	f	\N	2	f	\N	\N	\N	2026-03-11	2026-09-11	88.582677165	\N	\N	\N	\N	\N	\N	\N	\N	\N
170	3	33	005	2025-06-05	37	\N	\N	-68.87044318838167	44.164813933217665	f	\N	2	f	\N	\N	\N	2026-03-11	2026-09-11	88.582677165	\N	\N	\N	\N	\N	\N	\N	\N	\N
171	3	33	006	2025-06-05	37	\N	\N	-68.87044318838167	44.164813933217665	f	\N	2	f	\N	\N	\N	2026-03-11	2026-09-11	88.582677165	\N	\N	\N	\N	\N	\N	\N	\N	\N
172	3	33	007	2025-06-05	37	\N	\N	-68.87044318838167	44.164813933217665	f	\N	2	f	\N	\N	\N	2026-03-11	2026-09-11	88.582677165	\N	\N	\N	\N	\N	\N	\N	\N	\N
173	3	33	008	2025-06-05	37	\N	\N	-68.87044318838167	44.164813933217665	f	\N	2	f	\N	\N	\N	2026-03-11	2026-09-11	88.582677165	\N	\N	\N	\N	\N	\N	\N	\N	\N
175	3	33	010	2025-06-05	37	\N	\N	-68.87044318838167	44.164813933217665	f	\N	2	f	\N	\N	\N	2026-03-11	2026-09-11	88.582677165	\N	\N	\N	\N	\N	\N	\N	\N	\N
21	3	14	001	2025-05-27	58	\N	\N	-70.348	44.230916	t	1	1	t	\N	\N	\N	2026-02-01	2026-09-27	348.0584964331471	\N	\N	3	\N	\N	\N	\N	\N	Which one? - Buxton Elementary
40	3	17	022	2025-06-21	41	\N	\N	-70.50701	44.02562	t	1	1	t	\N	\N	\N	2026-02-01	2026-05-27	609.749490620907	\N	\N	\N	\N	36	\N	1	\N	\N
128	3	22	008	2025-07-10	47	\N	\N	-68.451965	44.972029	t	1	2	f	\N	\N	Correct designation is Monroe (mother) X Perkins (father)	2026-02-01	2026-06-10	269.76986744497145	\N	\N	1	\N	58	\N	52	\N	\N
112	3	19	005	2024-05-17	47	\N	\N	-68.725935	44.739778	t	\N	2	f	\N	American	\N	2026-02-01	2026-06-03	137.05376690540544	2	1	\N	\N	19	\N	1	\N	\N
25	3	27	008	2024-06-09	42	\N	\N	-70.8025	43.459166	f	\N	4	f	\N	\N	\N	2026-02-01	2026-05-24	415.8306755506757	\N	\N	\N	\N	\N	\N	\N	\N	??? - B3F4 (B3F3 Meadowview x Faust tree, Winterport)
2	3	1	002	2025-07-16	41	\N	\N	-71.60692	42.720859	t	\N	1	t	\N	\N	\N	2026-02-01	2026-05-21	377.4735428862396	\N	\N	\N	\N	28	\N	1	\N	\N
159	3	32	002	2024-09-14	37	\N	\N	-70.254195	43.670733	t	\N	2	f	\N	\N	\N	2026-03-11	2026-05-21	98.42519685	\N	\N	\N	\N	16	\N	1	\N	\N
1	3	1	001	2025-07-16	41	\N	\N	-71.607087	42.72077	t	\N	1	t	\N	\N	\N	2026-02-01	2026-05-21	379.68847032916455	\N	\N	\N	\N	17	\N	1	\N	genetically tested - enhanced resistance to blight Mother
176	3	30	001	2025-05-07	37	\N	\N	-69.0027	44.4066	t	\N	2	f	\N	American	\N	2026-03-11	2026-05-21	124.67191601	\N	\N	\N	\N	21	\N	1	\N	\N
161	3	32	004	2024-09-14	37	\N	\N	-70.254084	43.670822	t	\N	2	f	\N	\N	\N	2026-03-11	2026-05-21	98.42519685	\N	\N	\N	\N	16	\N	1	\N	\N
117	3	5	001	2025-07-01	47	\N	\N	-68.751496	44.803393	t	\N	2	f	\N	\N	\N	2026-02-01	2026-05-21	96.23524080262472	\N	\N	\N	\N	\N	\N	\N	\N	\N
87	3	28	011	2025-05-17	42	\N	\N	-70.746111	43.408333	f	\N	1	t	\N	\N	Replacement for Tree ID SSMWLT 002	2026-02-01	2026-05-21	241.8218024233368	\N	\N	\N	\N	\N	\N	\N	\N	\N
140	3	21	002	2024-05-17	47	\N	\N	-68.728289	44.738595	t	\N	2	f	Meadowview origin	Hybrid	\N	2026-02-01	2026-05-27	137.86835748593427	\N	\N	\N	\N	15	\N	1	\N	\N
164	3	32	007	2024-09-14	37	\N	\N	-70.254096	43.670737	t	\N	2	f	\N	\N	\N	2026-03-11	2026-05-27	98.42519685	\N	\N	\N	\N	32	\N	1	\N	Faust Winterport B3F4
178	3	34	001	2025-07-02	37	\N	\N	-70.073759	43.829871	t	\N	1	t	\N	\N	\N	2026-03-11	2026-05-28	45.93175853	\N	\N	\N	\N	21	\N	1	\N	\N
139	3	21	001	2024-05-17	47	\N	\N	-68.728359	44.738636	t	1	2	f	\N	American	\N	2026-02-01	2026-05-30	137.08868490521047	\N	\N	1	\N	20	\N	1	\N	\N
136	3	9	004	2024-06-14	47	\N	\N	-68.22245	44.519866	t	1	2	f	Meadowview origin	Hybrid	\N	2026-02-01	2026-06-28	22.49715750796676	1	1	1	\N	32	\N	1	\N	Faust Winterport B3F4
324	3	19	026	2025-06-01	47	\N	\N	-68.726339	44.73987	t	\N	1	t	\N	\N	\N	2026-06-03	2026-06-13	131.23359580000002	2	1	\N	\N	63	\N	1	\N	\N
313	3	19	031	2025-06-01	47	\N	\N	-68.72572	44.740354	t	\N	2	f	\N	\N	Planted 2025	2026-06-03	2026-06-13	131.23359580000002	2	1	\N	\N	63	\N	1	\N	\N
329	3	39	010	2026-06-03	85	\N	\N	-70.231603	44.103169	t	1	2	t	\N	\N	\N	2026-06-07	2026-09-12	160.761154855	1	1	3	\N	14	\N	55	\N	\N
347	3	40	010	2026-06-05	85	\N	\N	-70.207265	44.09302	t	1	2	f	\N	\N	\N	2026-06-07	2026-09-12	157.48031496000002	1	1	3	\N	41	\N	1	\N	\N
85	3	28	005	2024-06-09	42	\N	\N	-70.746111	43.408333	f	\N	2	f	\N	\N	\N	2026-02-01	2026-06-13	241.8218024233368	\N	\N	\N	2 parallel rows of 3 each	\N	\N	\N	\N	??? - B3F4 (Mt Agamenticus Summit tree presumed B3F3 x Buxton Elementary)
82	3	28	002	2024-06-09	42	\N	\N	-70.746111	43.408333	f	\N	2	f	\N	\N	\N	2026-02-01	2026-06-13	241.8218024233368	\N	\N	\N	2 parallel rows of 3 each	16	\N	1	\N	What is "B3F3 Meadowview" part? B3F3 Meadowview D3-27-116 x OP
84	3	28	004	2024-06-09	42	\N	\N	-70.746111	43.408333	f	2	2	f	\N	\N	\N	2026-02-01	2026-06-13	241.8218024233368	\N	\N	\N	2 parallel rows of 3 each; Closest to parking lot	54	\N	1	\N	\N
76	3	26	017	2025-05-31	41	\N	\N	-70.56925	43.91596	t	1	1	t	\N	Meadowview hybrid	\N	2026-02-01	2026-09-23	273.98328080814713	\N	\N	3	\N	17	\N	1	\N	TACF Meadowview Research Farms, Meadowview VA - Blight level 1 mother
89	3	28	013	2025-05-17	42	\N	\N	-70.798611	43.444166	f	\N	1	t	\N	\N	\N	2026-02-01	2026-06-13	507.0068741900987	\N	\N	\N	Seedling aligned with middle of barn	\N	\N	\N	\N	Which one? - Buxton Elementary
42	3	18	001	2024-07-24	46	\N	\N	-70.723473	43.982604	t	1	2	f	\N	American	\N	2026-02-01	2026-12-25	889.6316853054833	\N	\N	3	\N	10	\N	1	\N	\N
83	3	28	003	2024-06-09	42	\N	\N	-70.746111	43.408333	f	2	2	f	\N	\N	\N	2026-02-01	2026-06-13	241.8218024233368	\N	\N	\N	2 parallel rows of 3 each	54	\N	1	\N	\N
60	3	25	018	2025-05-31	41	\N	\N	-70.57079	43.9161	t	1	2	f	\N	American	\N	2026-02-01	2026-12-25	274.8144793419633	\N	\N	3	\N	40	\N	52	\N	\N
34	3	17	014	2025-06-21	41	\N	\N	-70.506	44.02604	t	1	2	f	\N	\N	\N	2026-02-01	2026-09-09	595.3124629804444	\N	\N	3	\N	36	\N	1	\N	\N
79	3	13	009	2025-06-13	42	\N	\N	-70.81128	43.19592	t	2	1	t	\N	\N	\N	2026-02-01	2026-09-05	91.81791384040413	\N	\N	3	On hill rise behind entry meadow, about 15’ in front or forest tree line.  Looking from parking – center chestnut	17	\N	1	\N	TACF Meadowview Research Farms, Meadowview VA - Blight level 1 mother
134	3	9	002	2024-06-14	47	\N	\N	-68.22261	44.519901	t	2	2	f	\N	American	\N	2026-02-01	2026-06-28	25.420788894173878	1	1	1	\N	54	\N	1	\N	\N
72	3	26	011	2025-05-31	41	\N	\N	-70.56995	43.91607	t	1	1	t	\N	American	\N	2026-02-01	2026-12-25	274.23328866719726	\N	\N	3	\N	33	\N	52	\N	\N
133	3	9	001	2024-06-14	47	\N	\N	-68.222698	44.519957	t	1	2	f	Meadowview origin	Hybrid	\N	2026-02-01	2026-06-28	22.95100230595436	1	1	1	\N	16	\N	1	\N	\N
135	3	9	003	2024-06-14	47	\N	\N	-68.22254	44.519876	t	\N	2	f	\N	American	\N	2026-02-01	2026-06-28	25.33711085343844	1	1	\N	\N	39	\N	1	\N	\N
137	3	9	005	2024-06-14	47	\N	\N	-68.222369	44.519863	t	1	2	f	\N	American	\N	2026-02-01	2026-06-28	19.0011713265414	1	1	1	\N	20	\N	1	\N	\N
109	3	10	010	2025-06-29	47	\N	\N	-68.688007	44.595575	t	1	2	f	\N	American	\N	2026-02-01	2026-07-26	194.88683207955427	2	1	1	\N	40	\N	52	\N	hand pollination
73	3	26	012	2025-05-31	41	\N	\N	-70.57002	43.91602	t	1	2	f	\N	American	\N	2026-02-01	2026-12-25	274.23328866719726	\N	\N	3	\N	58	\N	52	\N	\N
77	3	26	019	2025-05-31	41	\N	\N	-70.56989	43.91603	t	1	1	t	\N	American	\N	2026-02-01	2026-12-25	274.0091626790541	\N	\N	3	\N	\N	\N	\N	\N	We don't have any "Grove Cemetary" - Grove cemetery Belfast #2
74	3	26	015	2025-05-31	41	\N	\N	-70.56922	43.91564	t	2	1	t	\N	Meadowview hybrid	\N	2026-02-01	2026-09-23	274.37113340914107	\N	\N	3	\N	17	\N	1	\N	TACF Meadowview Research Farms, Meadowview VA - Blight level 1 mother
341	3	41	003	2026-06-05	111	\N	\N	-70.452295	43.679797	t	2	1	t	\N	\N	Planted on June 5th, 2026	2026-06-07	2026-07-22	269.02887139	3	1	3	33 feet from parking lot. There is a curb up until the corner of the lot. With a wheel chair on a dry day, it’s possible to go around the curb and make it to the tree without too much difficulty. Incline is about 4 feet	33	\N	55	\N	\N
126	3	22	006	2025-07-10	47	\N	\N	-68.452251	44.971441	t	1	2	f	\N	American	\N	2026-02-01	2026-06-13	262.446124047882	\N	\N	1	\N	40	\N	52	\N	hand pollination - Correct designation should be Orono Main Street (mother) X Perkins (father)
86	3	28	006	2024-06-09	42	\N	\N	-70.746111	43.408333	f	2	2	f	\N	\N	\N	2026-02-01	2026-06-13	241.8218024233368	\N	\N	\N	2 parallel rows of 3 each	54	\N	1	\N	\N
81	3	28	001	2024-06-09	42	\N	\N	-70.746111	43.408333	f	2	2	f	\N	\N	\N	2026-02-01	2026-06-13	241.8218024233368	\N	\N	\N	2 parallel rows of 3 each; Closest to trail path; Closest to parking lot	20	\N	1	\N	\N
78	3	13	008	2025-06-14	42	\N	\N	-70.81076	43.19583	t	2	1	t	\N	\N	\N	2026-02-01	2026-09-05	86.68372914855117	\N	\N	\N	On hill rise behind entry meadow, about 15’ in front or forest tree line.  Looking from parking - furthest left chestnut (west end)	34	\N	1	\N	Presumed open pollinated by Fort Point State Park Tree #1
263	3	37	008	2026-05-21	90	\N	\N	-68.232952	45.338868	t	\N	3	t	\N	\N	\N	2026-05-24	2026-06-13	344.488188975	1	1	\N	Second tree on right shoulder of Moosehorn Bend in small clearing with two others on this side. This tree sits back further from road; All three on this side form large triangle.	56	\N	1	\N	\N
88	3	28	012	2025-05-17	42	\N	\N	-70.798611	43.444166	f	\N	1	t	\N	\N	\N	2026-02-01	2026-06-13	507.0068741900987	\N	\N	\N	Seedling aligned w/ front of barn	\N	\N	\N	\N	Anytime Fitness, Westborough MA
131	3	20	001	2024-06-13	47	\N	\N	-68.771242	44.817278	t	1	2	f	Meadowview origin	Hybrid	KR - Tree renumbered as '001' since on 6/10/2026 Mark reports Mary Snow School tree tags are lost; He renumbered trees as 001, 002, 003.	2026-02-01	2026-06-15	143.26426446306525	\N	\N	1	\N	32	\N	1	\N	\N
379	3	20	003	2024-06-13	47	\N	\N	\N	\N	f	1	2	f	\N	\N	KR - Generated FAKE PLANT record for this tree	2026-06-15	2026-06-15	\N	\N	\N	1	\N	17	\N	1	\N	\N
380	3	48	002	2026-06-12	37	\N	\N	-69.101123	44.176347	t	\N	2	f	\N	\N	\N	2026-06-15	2026-06-15	324.80314960500004	2	1	\N	\N	22	\N	1	\N	\N
331	3	39	008	2026-06-03	85	\N	\N	-70.231731	44.103336	t	2	2	t	\N	\N	\N	2026-06-07	2026-09-12	160.761154855	1	1	3	\N	42	\N	55	\N	\N
382	3	48	003	2026-06-12	37	\N	\N	-69.101063	44.176321	t	\N	2	f	\N	\N	\N	2026-06-15	2026-06-15	324.80314960500004	2	1	\N	About 500’ from Beech Hill Rd trailhead of Erickson Fields Preserve, 0.5 mi from parking lot of Beech Hill Preserve on Beech Hill Rd	8	\N	1	\N	\N
383	3	48	005	2026-06-12	37	\N	\N	-69.100934	44.176138	t	\N	1	t	\N	\N	\N	2026-06-15	2026-06-15	337.92650918500004	2	1	\N	\N	18	\N	1	\N	\N
384	3	48	004	2026-06-12	37	\N	\N	-69.10095	44.176309	t	\N	1	t	\N	\N	\N	2026-06-15	2026-06-15	324.80314960500004	2	1	\N	Site is 500’ from Erickson Fields Preserve trailhead on Beech Hill Rd	32	\N	1	\N	\N
385	3	50	001	2026-06-14	105	\N	\N	-70.530968	43.423529	t	1	1	t	\N	\N	\N	2026-06-18	2026-10-21	75.45931758500001	3	1	3	\N	6	\N	6	\N	Started 2/9/26
387	3	50	003	2026-06-14	105	\N	\N	-70.530904	43.423443	t	1	1	t	\N	\N	\N	2026-06-18	2026-10-21	75.45931758500001	3	1	3	\N	6	\N	5	\N	\N
388	3	50	004	2026-06-14	105	\N	\N	-70.530907	43.42345	t	1	1	t	\N	\N	\N	2026-06-18	2026-10-21	75.45931758500001	3	1	3	\N	6	\N	56	\N	\N
389	3	43	001	2026-06-14	105	\N	\N	-70.477758	43.499015	t	\N	3	t	\N	\N	Mowed a path to all five trees.	2026-06-18	2026-06-18	88.582677165	2	2	\N	Short uphillon a mowed path.	55	\N	55	\N	\N
390	8	7	ME-HA111	2026-06-15	47	\N	\N	-68.844174	44.70203	t	\N	\N	\N	\N	\N	Leaf sample collected 6.15.2026 for genetic analysis	2026-06-18	2026-06-18	49.212598425	3	1	\N	50;feet off Rt. 1A	\N	\N	\N	\N	\N
391	8	7	ME-HA222	2026-06-15	47	\N	\N	-68.82766	44.747681	t	\N	\N	\N	\N	\N	Collectedseedsfrom this tree for several years	2026-06-18	2026-06-18	59.05511811	3	1	\N	Tom Frey property at end of Dudley Street	\N	\N	\N	\N	\N
392	8	7	ME-RD001	2026-06-16	47	\N	\N	-69.973896	44.389298	t	\N	\N	\N	\N	\N	Tree is dying of blight in the crown.The crown was living when Mark visited last summer with the Wild Fed film crew	2026-06-18	2026-06-18	252.62467191500002	2	2	\N	\N	\N	\N	\N	\N	\N
393	3	43	002	2026-06-17	105	\N	\N	-70.47778	43.499054	t	\N	3	t	\N	\N	Mowed a path to all five trees.	2026-06-18	2026-06-18	88.582677165	2	2	\N	Short uphillon a mowed path.	55	\N	55	\N	\N
394	3	43	004	2026-06-17	105	\N	\N	-70.477883	43.499045	t	\N	3	t	\N	\N	\N	2026-06-18	2026-06-18	88.582677165	2	2	\N	Short uphillon a mowed path.	55	\N	55	\N	\N
395	3	43	005	2026-06-17	105	\N	\N	-70.477897	43.499058	t	\N	3	t	\N	\N	\N	2026-06-18	2026-06-18	88.582677165	2	2	\N	Short uphillon a mowed path.ik	55	\N	55	\N	\N
396	3	47	006	2026-06-17	37	\N	\N	-69.261105	44.92223	t	\N	1	t	\N	\N	\N	2026-06-18	2026-06-18	219.81627296500002	1	1	\N	\N	8	\N	1	\N	\N
397	3	47	005	2026-06-17	37	\N	\N	-69.261137	44.922183	t	\N	1	t	\N	\N	\N	2026-06-18	2026-06-18	219.81627296500002	1	1	\N	\N	32	\N	1	\N	\N
398	3	47	003	2026-06-17	37	\N	\N	-69.261092	44.922094	t	\N	1	t	\N	\N	\N	2026-06-18	2026-06-18	219.81627296500002	1	1	\N	\N	34	\N	1	\N	\N
399	3	47	001	2026-06-17	37	\N	\N	-69.261109	44.922051	t	\N	1	t	\N	\N	\N	2026-06-18	2026-06-18	223.09711286	1	1	\N	\N	21	\N	1	\N	\N
400	3	47	004	2026-06-17	37	\N	\N	-69.261091	44.921994	t	\N	1	t	\N	\N	\N	2026-06-18	2026-06-18	223.09711286	1	1	\N	\N	33	\N	1	\N	\N
401	3	47	002	2026-06-17	37	\N	\N	-69.261048	44.921859	t	\N	1	t	\N	\N	\N	2026-06-18	2026-06-18	223.09711286	1	1	\N	\N	33	\N	1	\N	\N
402	3	11	011	2026-06-25	47	\N	\N	-68.690556	44.596553	t	\N	2	f	\N	\N	Replaces dead 005	2026-06-26	2026-06-26	147.637795275	2	1	\N	\N	18	\N	1	\N	Meadowview
403	3	11	012	2026-06-25	47	\N	\N	-68.690747	44.596507	t	\N	2	f	\N	\N	New tree - not a replacement	2026-06-26	2026-06-26	147.637795275	2	1	\N	\N	12	\N	1	\N	Meadowview
404	3	10	013	2026-06-25	47	\N	\N	-68.688183	44.595656	t	\N	2	f	\N	\N	New tree	2026-06-26	2026-06-26	187.007874015	2	1	\N	\N	20	\N	1	\N	\N
14	3	15	026	2025-06-21	41	\N	\N	-70.613788	44.082736	t	1	2	f	\N	\N	\N	2026-02-01	2026-09-15	382.77406991281185	\N	\N	3	\N	40	\N	52	\N	\N
405	3	51	036	2026-06-26	41	\N	\N	-70.707618	43.954104	t	1	2	f	\N	\N	\N	2026-06-28	2026-10-04	639.763779525	2	1	3	\N	33	\N	1	\N	\N
406	3	51	034	2026-06-26	35	\N	\N	-70.707684	43.954249	t	1	1	t	\N	\N	\N	2026-06-28	2026-10-04	639.763779525	2	1	3	\N	21	\N	1	\N	\N
408	3	51	032	2026-06-26	35	\N	\N	-70.707956	43.954169	t	1	2	f	\N	\N	\N	2026-06-28	2026-10-04	639.763779525	2	1	3	\N	58	\N	52	\N	\N
409	3	51	031	2026-06-26	35	\N	\N	-70.70759	43.954305	t	1	2	f	\N	\N	\N	2026-06-28	2026-10-04	639.763779525	2	1	3	\N	21	\N	1	\N	\N
386	3	50	002	2026-06-14	105	\N	\N	\N	\N	f	1	1	t	\N	\N	\N	2026-06-18	2026-10-21	\N	3	1	3	\N	6	\N	64	Chadbourne, South Berwick (Seamus tree,Canton,MA)	\N
381	3	48	001	2026-06-12	37	\N	\N	-69.101058	44.176243	t	\N	2	f	\N	\N	\N	2026-06-15	2026-07-26	337.92650918500004	2	1	\N	Overgrown pasture, bittersweet	57	\N	5	\N	Father is Bill Hills East, N Berwick
419	3	31	013	2026-07-17	37	\N	\N	-70.157307	43.821426	t	\N	1	t	\N	\N	\N	2026-07-20	2026-07-26	45.93175853	1	1	\N	12’ to the right of the kiosk	57	\N	5	\N	Lea’s Buxton x Bill Hills Keag Brook Berwick
420	3	31	011	2026-07-17	37	\N	\N	-70.156477	43.82163	t	\N	1	t	\N	\N	\N	2026-07-26	2026-08-03	55.774278215	1	1	\N	Tree replaced Schoodic Lake Rd 010 planted in 2024	41	\N	1	\N	\N
414	3	9	007	2026-06-26	47	\N	\N	-68.22252	44.519902	t	\N	2	f	\N	\N	007 replaces 003	2026-06-28	2026-06-28	19.685039370000002	1	1	\N	30 feet from parking lot	52	\N	1	\N	\N
415	3	9	008	2026-06-26	47	\N	\N	-68.222708	44.520124	t	\N	2	f	\N	\N	New tree	2026-06-28	2026-06-28	19.685039370000002	1	1	\N	\N	20	\N	1	\N	\N
410	3	23	010	2026-06-26	41	\N	\N	-70.61234	43.912412	t	1	2	f	\N	\N	\N	2026-06-28	2026-07-20	390.41994750500004	5	3	\N	\N	55	\N	55	\N	Maybe viles. From annual seed sale
411	3	23	011	2026-06-26	41	\N	\N	-70.61245	43.912516	t	1	2	f	\N	\N	\N	2026-06-28	2026-07-20	390.41994750500004	5	3	\N	\N	55	\N	55	\N	Maybe viles. From annual seed sale
412	3	23	012	2026-06-26	41	\N	\N	-70.612578	43.912587	t	1	2	f	\N	\N	\N	2026-06-28	2026-07-20	390.41994750500004	5	3	\N	\N	55	\N	55	\N	Maybe viles. From annual seed sale
413	3	23	013	2026-06-26	41	\N	\N	-70.612678	43.912687	t	1	2	f	\N	\N	\N	2026-06-28	2026-07-20	390.41994750500004	5	3	\N	\N	55	\N	55	\N	Maybe viles. From annual seed sale
418	3	31	012	2026-07-17	37	\N	\N	-70.157211	43.821515	t	\N	1	t	\N	\N	\N	2026-07-20	2026-07-22	45.93175853	1	1	\N	Near parking and path	41	\N	1	\N	\N
38	3	17	019	2025-06-21	41	\N	\N	-70.50714	44.0257	t	1	2	f	\N	\N	\N	2026-02-01	2026-09-11	611.1580751410473	\N	\N	3	\N	22	\N	1	\N	\N
343	3	41	005	2026-06-05	111	\N	\N	-70.452134	43.679558	t	1	1	t	\N	\N	Planted on June 5th, 2026	2026-06-07	2026-07-22	265.748031495	3	1	3	57 feet from the small parking lot behind the farmhouse. Over grass. No curb. Incline is approximately 4 feet. Wheelchair not recommended	41	\N	1	\N	\N
155	3	29	003	2024-05-24	37	\N	\N	-69.2082546	43.95999864215249	f	\N	2	f	\N	American	\N	2026-03-11	2026-09-11	72.17847769000001	\N	\N	\N	\N	\N	\N	\N	\N	Orono High School
174	3	33	009	2025-06-05	37	\N	\N	-68.87044318838167	44.164813933217665	f	\N	2	f	\N	\N	\N	2026-03-11	2026-09-11	88.582677165	\N	\N	\N	\N	\N	\N	\N	\N	\N
13	3	15	024	2025-06-21	41	\N	\N	-70.612808	44.080788	t	1	1	t	\N	\N	\N	2026-02-01	2026-09-15	381.26751475305355	\N	\N	3	\N	3	\N	33	\N	We don't have any "Grove" - Grove x Fort Point #1
80	3	13	010	2025-06-14	42	\N	\N	-70.8111	43.19591	t	2	1	t	\N	\N	\N	2026-02-01	2026-09-05	90.28123408650596	\N	\N	\N	On hill rise behind entry meadow, about 15’ in front or forest tree line.  Looking from parking - furthest right chestnut (east end)	25	\N	1	\N	\N
249	3	42	001	2026-05-20	106	\N	\N	-70.56432	44.220851	t	1	1	t	\N	\N	\N	2026-05-22	2026-09-05	465.87926509000005	1	2	3	Wheelchair accessible trail is being resurfaced June 2026, which may cause access challenges until then	41	\N	1	\N	\N
421	3	12	222	2026-06-13	42	\N	\N	-70.810242	43.221264	t	\N	1	t	\N	\N	Entered by Kenster as proxy for K. Lea Sewell	2026-08-31	2026-09-05	85.30183727000001	3	1	\N	Nut was from fall 2024 (not 2025)	48	\N	65	\N	father tree planted in Mass orchard (Brian McClain)\n
70	3	26	009	2025-05-31	41	\N	\N	-70.56935	43.91606	t	2	1	t	\N	Meadowview hybrid	\N	2026-02-01	2026-09-23	274.0432796913007	\N	\N	3	\N	17	\N	1	\N	TACF Meadowview Research Farms, Meadowview VA - Blight level 1 mother
422	3	12	000	2022-06-06	42	\N	\N	-70.810275	43.221224	t	\N	1	t	\N	\N		2026-09-05	2026-09-05	85.30183727000001	3	1	\N	orig CENTER tree Chadbourne, located between trees 1 & 7	\N	Seamus tree, Canton MA	\N	Open Pollination	planted 06 Jun 2022
407	3	51	035	2026-06-26	35	\N	\N	-70.707842	43.954143	t	1	2	f	\N	\N	\N	2026-06-28	2026-10-04	639.763779525	2	1	3	\N	52	\N	33	\N	\N
423	3	1	HKR-0001	2025-11-01	40	\N	\N	-71.607069	42.720331	t	\N	1	t	\N	\N	\N	2026-11-14	2026-11-14	383.858267715	\N	\N	\N	\N	\N	\N	\N	\N	\N
28	3	17	007	2024-07-25	41	\N	\N	-70.5074	44.02598	t	1	2	f	\N	American	\N	2026-02-01	2026-12-25	612.5744192152416	\N	\N	3	\N	54	\N	1	\N	\N
62	3	26	001	2025-05-31	41	\N	\N	-70.56958	43.91626	t	1	1	t	\N	American	\N	2026-02-01	2026-12-25	274.3118353888708	\N	\N	3	\N	\N	\N	\N	\N	We don't have any "Grove Cemetary" - Grove cemetery Belfast #2
\.


--
-- TOC entry 5320 (class 0 OID 763192)
-- Dependencies: 249
-- Data for Name: tree_access_level_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.tree_access_level_type (id, access_level) FROM stdin;
1	easy
2	moderate
3	difficult
\.


--
-- TOC entry 5321 (class 0 OID 763199)
-- Dependencies: 250
-- Data for Name: tree_access_method_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.tree_access_method_type (id, access_method) FROM stdin;
1	bucket truck
2	ladder
3	n/a
\.


--
-- TOC entry 5322 (class 0 OID 763206)
-- Dependencies: 251
-- Data for Name: tree_access_path_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.tree_access_path_type (id, access_path) FROM stdin;
1	wheelchair accessible trail
2	hiking trail
3	auto road
4	logging road
5	bushwack
\.


--
-- TOC entry 5314 (class 0 OID 763084)
-- Dependencies: 243
-- Data for Name: tree_care_action; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.tree_care_action (id, epicollect_record_type_id, date, volunteer_id, care_action_id, date_created, date_updated, note, tree_id) FROM stdin;
3252	2	2026-04-28	41	3	2026-05-16	2026-05-16	Manure	52
3253	2	2026-04-28	41	3	2026-05-16	2026-05-16	Manure	53
3254	2	2026-04-28	41	3	2026-05-16	2026-05-16	Manure	49
3255	2	2026-04-28	41	3	2026-05-16	2026-05-16	Manure	50
3256	2	2026-04-28	41	3	2026-05-16	2026-05-16	Manure	51
3257	2	2026-05-01	41	3	2026-05-16	2026-05-16	Manure	57
3258	2	2026-05-01	41	3	2026-05-16	2026-05-16	Manure	55
3259	2	2026-05-01	41	3	2026-05-16	2026-05-16	Manure	54
3260	2	2026-05-01	41	3	2026-05-16	2026-05-16	Manure	56
3261	3	2026-05-20	106	1	2026-05-22	2026-05-22	\N	249
3262	3	2026-05-20	106	2	2026-05-22	2026-05-22	\N	249
3263	3	2026-05-20	106	3	2026-05-22	2026-05-22	\N	249
3270	3	2026-05-21	37	1	2026-05-22	2026-05-22	\N	252
3271	3	2026-05-21	37	1	2026-05-22	2026-05-22	\N	253
3272	3	2026-05-21	37	1	2026-05-22	2026-05-22	\N	254
3273	3	2026-05-21	37	1	2026-05-22	2026-05-22	\N	255
3274	3	2026-05-21	37	1	2026-05-22	2026-05-22	\N	256
3275	3	2026-05-21	37	1	2026-05-22	2026-05-22	\N	257
3276	3	2026-05-21	37	1	2026-05-22	2026-05-22	\N	258
3277	3	2026-05-21	37	1	2026-05-22	2026-05-22	\N	259
3278	3	2026-05-21	37	1	2026-05-22	2026-05-22	\N	260
3279	3	2026-05-21	37	1	2026-05-22	2026-05-22	\N	261
3286	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	264
3287	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	265
3288	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	266
3289	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	267
3290	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	268
3291	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	269
3292	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	270
3293	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	271
3294	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	272
3295	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	273
3267	3	2026-05-20	106	1	2026-05-22	2026-06-10	\N	251
3269	3	2026-05-20	106	3	2026-05-22	2026-06-10	\N	251
3268	3	2026-05-20	106	2	2026-05-22	2026-06-10	\N	251
3266	3	2026-05-20	106	3	2026-05-22	2026-06-10	\N	250
3265	3	2026-05-20	106	2	2026-05-22	2026-06-10	\N	250
3264	3	2026-05-20	106	1	2026-05-22	2026-06-10	\N	250
3282	3	2026-05-21	90	3	2026-05-24	2026-06-10	\N	262
3280	3	2026-05-21	90	1	2026-05-24	2026-06-10	\N	262
3281	3	2026-05-21	90	2	2026-05-24	2026-06-10	\N	262
3285	3	2026-05-21	90	3	2026-05-24	2026-06-10	\N	263
3283	3	2026-05-21	90	1	2026-05-24	2026-06-10	\N	263
3284	3	2026-05-21	90	2	2026-05-24	2026-06-10	\N	263
3296	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	274
3297	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	275
3298	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	276
3299	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	277
3300	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	278
3301	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	279
3302	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	280
3303	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	281
3304	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	282
3305	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	283
3306	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	284
3307	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	285
3308	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	286
3309	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	287
3310	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	288
3311	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	289
3312	3	2026-05-22	37	1	2026-05-24	2026-05-24	\N	290
3313	3	2026-05-27	41	1	2026-05-28	2026-05-28	\N	298
3314	3	2026-05-27	41	1	2026-05-28	2026-05-28	\N	299
3315	3	2026-05-27	41	1	2026-05-28	2026-05-28	\N	300
3316	3	2026-05-27	41	1	2026-05-28	2026-05-28	\N	301
3317	3	2026-05-27	41	1	2026-05-28	2026-05-28	\N	302
3318	2	2026-05-27	55	1	2026-05-28	2026-05-28	\N	303
3319	2	2026-05-27	55	2	2026-05-28	2026-05-28	\N	303
3320	2	2026-05-27	55	3	2026-05-28	2026-05-28	\N	303
3321	2	2026-05-27	55	1	2026-05-28	2026-05-28	\N	304
3322	2	2026-05-27	55	2	2026-05-28	2026-05-28	\N	304
3323	2	2026-05-27	55	3	2026-05-28	2026-05-28	\N	304
3324	2	2026-05-27	55	1	2026-05-28	2026-05-28	\N	305
3325	2	2026-05-27	55	2	2026-05-28	2026-05-28	\N	305
3326	2	2026-05-27	55	3	2026-05-28	2026-05-28	\N	305
3327	2	2026-05-27	55	1	2026-05-28	2026-05-28	\N	306
3328	2	2026-05-27	55	2	2026-05-28	2026-05-28	\N	306
3329	2	2026-05-27	55	3	2026-05-28	2026-05-28	\N	306
3330	2	2026-05-27	55	1	2026-05-28	2026-05-28	\N	307
3331	2	2026-05-27	55	2	2026-05-28	2026-05-28	\N	307
3332	2	2026-05-27	55	3	2026-05-28	2026-05-28	\N	307
3333	2	2026-05-29	47	2	2026-05-30	2026-05-30	Tree survived die back from 2025 drought	139
3334	2	2026-05-29	47	4	2026-05-30	2026-05-30	Tree survived die back from 2025 drought	139
3338	2	2026-05-29	47	2	2026-05-30	2026-05-30	Tree survived die back from 2025 drought	140
3339	2	2026-05-29	47	2	2026-05-30	2026-05-30	Tree survived die back from 2025 drought	141
3340	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	17
3341	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	12
3342	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	16
3343	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	15
3344	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	14
3345	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	13
3346	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	20
3347	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	19
3348	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	18
3349	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	22
3350	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	23
3351	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	21
3352	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	29
3353	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	30
3354	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	28
3355	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	38
3356	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	33
3357	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	32
3358	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	36
3359	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	37
3360	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	35
3361	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	41
3362	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	31
3363	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	39
3364	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	40
3365	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	34
3366	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	42
3367	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	43
3368	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	44
3369	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	45
3370	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	46
3371	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	47
3372	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	48
3373	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	49
3374	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	50
3375	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	51
3376	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	52
3377	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	53
3378	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	54
3379	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	55
3380	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	56
3381	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	57
3382	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	303
3383	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	304
3384	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	305
3385	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	306
3386	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	307
3387	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	308
3388	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	58
3389	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	59
3390	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	60
3391	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	61
3392	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	62
3393	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	63
3394	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	64
3395	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	65
3396	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	66
3397	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	67
3398	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	68
3399	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	69
3400	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	70
3401	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	71
3402	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	72
3403	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	73
3404	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	74
3405	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	75
3406	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	76
3407	4	2026-04-30	41	1	2026-06-03	2026-06-03	\N	77
3408	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	12
3409	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	13
3410	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	14
3411	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	15
3412	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	16
3413	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	17
3414	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	18
3415	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	19
3416	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	20
3417	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	21
3418	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	22
3419	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	23
3420	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	28
3421	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	29
3422	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	30
3423	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	31
3424	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	32
3425	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	33
3426	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	34
3427	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	35
3428	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	36
3429	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	37
3430	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	38
3431	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	39
3432	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	40
3433	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	41
3434	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	42
3435	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	43
3436	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	44
3437	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	45
3438	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	46
3439	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	47
3440	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	48
3441	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	49
3442	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	50
3443	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	51
3444	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	52
3445	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	53
3446	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	54
3447	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	55
3448	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	56
3449	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	57
3450	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	303
3451	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	304
3452	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	305
3453	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	306
3454	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	307
3455	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	308
3456	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	58
3457	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	59
3458	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	60
3459	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	61
3460	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	62
3461	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	63
3462	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	64
3463	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	65
3464	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	66
3465	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	67
3466	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	68
3467	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	69
3468	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	70
3469	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	71
3470	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	72
3471	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	73
3472	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	74
3473	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	75
3474	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	76
3475	4	2026-05-02	41	1	2026-06-03	2026-06-03	\N	77
3476	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	12
3477	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	13
3478	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	14
3479	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	15
3480	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	16
3481	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	17
3482	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	18
3483	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	19
3484	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	20
3485	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	21
3486	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	22
3487	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	23
3488	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	28
3489	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	29
3490	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	30
3491	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	31
3492	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	32
3493	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	33
3494	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	34
3495	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	35
3496	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	36
3497	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	37
3498	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	38
3499	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	39
3500	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	40
3501	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	41
3502	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	42
3503	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	43
3504	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	44
3505	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	45
3506	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	46
3507	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	47
3508	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	48
3509	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	49
3510	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	50
3511	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	51
3512	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	52
3513	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	53
3514	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	54
3515	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	55
3516	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	56
3517	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	57
3518	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	303
3519	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	304
3520	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	305
3521	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	306
3522	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	307
3523	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	308
3524	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	58
3525	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	59
3526	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	60
3527	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	61
3528	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	62
3529	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	63
3530	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	64
3531	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	65
3532	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	66
3533	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	67
3534	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	68
3535	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	69
3536	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	70
3537	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	71
3538	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	72
3539	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	73
3540	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	74
3541	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	75
3542	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	76
3543	4	2026-05-06	41	1	2026-06-03	2026-06-03	\N	77
3544	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	12
3545	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	13
3546	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	14
3547	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	15
3548	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	16
3549	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	17
3550	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	18
3551	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	19
3552	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	20
3553	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	21
3554	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	22
3555	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	23
3556	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	28
3557	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	29
3558	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	30
3559	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	31
3560	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	32
3561	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	33
3562	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	34
3563	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	35
3564	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	36
3565	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	37
3566	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	38
3567	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	39
3568	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	40
3569	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	41
3570	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	42
3571	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	43
3572	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	44
3573	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	45
3574	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	46
3575	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	47
3576	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	48
3577	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	49
3578	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	50
3579	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	51
3580	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	52
3581	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	53
3582	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	54
3583	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	55
3584	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	56
3585	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	57
3586	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	303
3587	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	304
3588	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	305
3589	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	306
3590	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	307
3591	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	308
3592	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	58
3593	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	59
3594	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	60
3595	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	61
3596	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	62
3597	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	63
3598	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	64
3599	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	65
3600	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	66
3601	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	67
3602	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	68
3603	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	69
3604	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	70
3605	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	71
3606	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	72
3607	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	73
3608	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	74
3609	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	75
3610	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	76
3611	4	2026-05-09	41	1	2026-06-03	2026-06-03	\N	77
3612	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	143
3613	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	144
3614	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	145
3615	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	146
3616	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	147
3617	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	148
3618	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	149
3619	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	150
3620	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	151
3621	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	152
3622	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	158
3623	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	159
3624	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	160
3625	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	161
3626	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	162
3627	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	163
3628	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	164
3629	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	165
3630	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	178
3631	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	179
3632	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	180
3633	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	181
3634	4	2026-05-11	80	1	2026-06-03	2026-06-03	\N	182
3635	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	12
3636	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	13
3637	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	14
3638	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	15
3639	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	16
3640	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	17
3641	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	18
3642	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	19
3643	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	20
3644	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	21
3645	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	22
3646	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	23
3647	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	28
3648	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	29
3649	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	30
3650	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	31
3651	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	32
3652	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	33
3653	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	34
3654	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	35
3655	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	36
3656	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	37
3657	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	38
3658	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	39
3659	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	40
3660	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	41
3661	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	42
3662	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	43
3663	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	44
3664	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	45
3665	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	46
3666	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	47
3667	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	48
3668	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	49
3669	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	50
3670	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	51
3671	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	52
3672	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	53
3673	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	54
3674	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	55
3675	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	56
3676	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	57
3677	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	303
3678	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	304
3679	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	305
3680	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	306
3681	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	307
3682	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	308
3683	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	58
3684	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	59
3685	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	60
3686	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	61
3687	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	62
3688	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	63
3689	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	64
3690	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	65
3691	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	66
3692	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	67
3693	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	68
3694	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	69
3695	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	70
3696	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	71
3697	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	72
3698	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	73
3699	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	74
3700	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	75
3701	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	76
3702	4	2026-05-24	41	1	2026-06-03	2026-06-03	\N	77
3703	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	12
3704	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	13
3705	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	14
3706	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	15
3707	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	16
3708	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	17
3709	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	18
3710	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	19
3711	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	20
3712	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	21
3713	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	22
3714	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	23
3715	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	28
3716	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	29
3717	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	30
3718	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	31
3719	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	32
3720	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	33
3721	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	34
3722	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	35
3723	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	36
3724	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	37
3725	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	38
3726	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	39
3727	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	40
3728	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	41
3729	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	42
3730	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	43
3731	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	44
3732	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	45
3733	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	46
3734	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	47
3735	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	48
3736	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	49
3737	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	50
3738	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	51
3739	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	52
3740	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	53
3741	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	54
3742	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	55
3743	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	56
3744	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	57
3745	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	303
3746	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	304
3747	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	305
3748	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	306
3749	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	307
3750	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	308
3751	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	58
3752	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	59
3753	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	60
3754	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	61
3755	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	62
3756	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	63
3757	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	64
3758	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	65
3759	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	66
3760	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	67
3761	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	68
3762	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	69
3763	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	70
3764	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	71
3765	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	72
3766	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	73
3767	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	74
3768	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	75
3769	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	76
3770	4	2026-05-25	41	1	2026-06-03	2026-06-03	\N	77
3771	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	298
3772	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	299
3773	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	300
3774	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	301
3775	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	302
3776	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	12
3777	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	13
3778	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	14
3779	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	15
3780	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	16
3781	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	17
3782	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	18
3783	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	19
3784	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	20
3785	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	21
3786	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	22
3787	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	23
3788	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	28
3789	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	29
3790	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	30
3791	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	31
3792	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	32
3793	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	33
3794	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	34
3795	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	35
3796	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	36
3797	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	37
3798	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	38
3799	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	39
3800	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	40
3801	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	41
3802	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	42
3803	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	43
3804	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	44
3805	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	45
3806	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	46
3807	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	47
3808	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	48
3809	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	49
3810	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	50
3811	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	51
3812	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	52
3813	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	53
3814	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	54
3815	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	55
3816	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	56
3817	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	57
3818	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	303
3819	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	304
3820	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	305
3821	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	306
3822	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	307
3823	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	308
3824	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	58
3825	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	59
3826	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	60
3827	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	61
3828	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	62
3829	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	63
3830	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	64
3831	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	65
3832	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	66
3833	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	67
3834	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	68
3835	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	69
3836	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	70
3837	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	71
3838	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	72
3839	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	73
3840	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	74
3841	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	75
3842	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	76
3843	4	2026-05-29	41	1	2026-06-03	2026-06-03	\N	77
3850	3	2026-06-03	80	1	2026-06-08	2026-06-08	\N	359
3851	3	2026-06-03	80	2	2026-06-08	2026-06-08	\N	359
3852	3	2026-06-03	80	1	2026-06-08	2026-06-08	\N	360
3853	3	2026-06-03	80	2	2026-06-08	2026-06-08	\N	360
3854	3	2026-06-03	80	1	2026-06-08	2026-06-08	\N	361
3855	3	2026-06-03	80	2	2026-06-08	2026-06-08	\N	361
3856	2	2026-06-09	47	1	2026-06-10	2026-06-10	Seedling survived 2025 drought	121
3857	2	2026-06-09	47	3	2026-06-10	2026-06-10	Seedling survived 2025 drought	121
3860	2	2026-06-09	47	1	2026-06-10	2026-06-10	\N	123
3861	2	2026-06-09	47	3	2026-06-10	2026-06-10	\N	123
3862	2	2026-06-09	47	1	2026-06-10	2026-06-10	\N	124
3863	2	2026-06-09	47	3	2026-06-10	2026-06-10	\N	124
3858	2	2026-06-09	47	1	2026-06-10	2026-06-10	\N	122
3859	2	2026-06-09	47	3	2026-06-10	2026-06-10	\N	122
3868	2	2026-06-09	47	1	2026-06-10	2026-06-10	\N	129
3869	2	2026-06-09	47	3	2026-06-10	2026-06-10	\N	129
3870	2	2026-06-09	47	1	2026-06-10	2026-06-10	\N	127
3871	2	2026-06-09	47	3	2026-06-10	2026-06-10	\N	127
3873	2	2026-06-09	47	3	2026-06-10	2026-06-10	\N	128
3872	2	2026-06-09	47	1	2026-06-10	2026-06-10	\N	128
3866	2	2026-06-09	47	1	2026-06-10	2026-06-10	\N	126
3867	2	2026-06-09	47	3	2026-06-10	2026-06-10	\N	126
3865	2	2026-06-09	47	3	2026-06-10	2026-06-10	\N	125
3864	2	2026-06-09	47	1	2026-06-10	2026-06-10	\N	125
3874	2	2026-06-09	47	1	2026-06-10	2026-06-10	\N	130
3875	2	2026-06-09	47	3	2026-06-10	2026-06-10	\N	130
3844	3	2026-06-03	80	1	2026-06-08	2026-06-10	\N	356
3845	3	2026-06-03	80	2	2026-06-08	2026-06-10	\N	356
3847	3	2026-06-03	80	2	2026-06-08	2026-06-10	\N	357
3846	3	2026-06-03	80	1	2026-06-08	2026-06-10	\N	357
3848	3	2026-06-03	80	1	2026-06-08	2026-06-10	\N	358
3849	3	2026-06-03	80	2	2026-06-08	2026-06-10	\N	358
1215	3	2025-07-01	47	1	2026-02-01	2026-05-08	\N	99
1216	3	2025-07-01	47	1	2026-02-01	2026-05-08	\N	100
1217	3	2025-06-29	47	1	2026-02-01	2026-05-08	\N	101
1218	3	2025-06-29	47	1	2026-02-01	2026-05-08	\N	102
1219	3	2025-06-29	47	1	2026-02-01	2026-05-08	\N	103
1220	3	2025-06-29	47	1	2026-02-01	2026-05-08	\N	104
1227	3	2024-05-17	47	1	2026-02-01	2026-05-08	\N	111
1228	3	2024-05-17	47	1	2026-02-01	2026-05-08	\N	112
1230	3	2024-05-17	47	1	2026-02-01	2026-05-08	\N	114
1231	3	2024-05-17	47	1	2026-02-01	2026-05-08	\N	115
1232	3	2024-05-17	47	1	2026-02-01	2026-05-08	\N	116
1233	3	2025-07-01	47	1	2026-02-01	2026-05-08	\N	117
1234	3	2025-07-01	47	1	2026-02-01	2026-05-08	\N	118
1235	3	2025-07-01	47	1	2026-02-01	2026-05-08	\N	119
1236	3	2025-07-01	47	1	2026-02-01	2026-05-08	\N	120
1237	3	2024-06-13	47	1	2026-02-01	2026-05-08	\N	131
1238	3	2024-06-13	47	1	2026-02-01	2026-05-08	\N	132
1239	3	2024-05-17	47	1	2026-02-01	2026-05-08	\N	141
1229	3	2021-06-15	47	1	2026-02-01	2026-05-08	\N	113
1221	3	2025-06-29	47	1	2026-02-01	2026-05-08	\N	105
1222	3	2025-06-29	47	1	2026-02-01	2026-05-08	\N	106
1223	3	2025-06-29	47	1	2026-02-01	2026-05-08	\N	107
1224	3	2025-06-29	47	1	2026-02-01	2026-05-08	\N	108
1225	3	2025-06-29	47	1	2026-02-01	2026-05-08	\N	109
1226	3	2025-06-29	47	1	2026-02-01	2026-05-08	\N	110
1249	1	2025-06-30	59	1	2026-02-23	2026-05-08	\N	42
1250	1	2025-06-30	59	1	2026-02-23	2026-05-08	\N	43
1251	1	2025-06-30	59	1	2026-02-23	2026-05-08	\N	44
1252	1	2025-06-30	59	1	2026-02-23	2026-05-08	\N	45
1253	1	2025-06-30	59	1	2026-02-23	2026-05-08	\N	46
1254	1	2025-06-30	59	1	2026-02-23	2026-05-08	\N	47
1255	1	2025-06-30	59	1	2026-02-23	2026-05-08	\N	48
1256	1	2025-09-08	53	1	2026-02-23	2026-05-08	\N	18
1257	1	2025-09-08	53	1	2026-02-23	2026-05-08	\N	19
1258	1	2025-09-08	53	1	2026-02-23	2026-05-08	\N	20
1259	1	2025-09-22	53	1	2026-02-23	2026-05-08	\N	18
1260	1	2025-09-22	53	1	2026-02-23	2026-05-08	\N	19
1261	1	2025-09-22	53	1	2026-02-23	2026-05-08	\N	20
1262	1	2025-09-29	53	1	2026-02-23	2026-05-08	\N	18
1263	1	2025-09-29	53	1	2026-02-23	2026-05-08	\N	19
1264	1	2025-09-29	53	1	2026-02-23	2026-05-08	\N	20
1265	1	2025-09-01	22	1	2026-02-23	2026-05-08	\N	12
1266	1	2025-09-01	22	1	2026-02-23	2026-05-08	\N	13
1267	1	2025-09-01	22	1	2026-02-23	2026-05-08	\N	14
1268	1	2025-09-01	22	1	2026-02-23	2026-05-08	\N	15
1269	1	2025-09-01	22	1	2026-02-23	2026-05-08	\N	16
1270	1	2025-09-01	22	1	2026-02-23	2026-05-08	\N	17
1271	1	2025-09-08	22	1	2026-02-23	2026-05-08	\N	12
1272	1	2025-09-08	22	1	2026-02-23	2026-05-08	\N	13
1273	1	2025-09-08	22	1	2026-02-23	2026-05-08	\N	14
1274	1	2025-09-08	22	1	2026-02-23	2026-05-08	\N	15
1275	1	2025-09-08	22	1	2026-02-23	2026-05-08	\N	16
1276	1	2025-09-08	22	1	2026-02-23	2026-05-08	\N	17
1277	1	2025-09-12	22	1	2026-02-23	2026-05-08	\N	12
1278	1	2025-09-12	22	1	2026-02-23	2026-05-08	\N	13
1279	1	2025-09-12	22	1	2026-02-23	2026-05-08	\N	14
1280	1	2025-09-12	22	1	2026-02-23	2026-05-08	\N	15
1281	1	2025-09-12	22	1	2026-02-23	2026-05-08	\N	16
1282	1	2025-09-12	22	1	2026-02-23	2026-05-08	\N	17
1283	1	2025-09-22	22	1	2026-02-23	2026-05-08	\N	12
1284	1	2025-09-22	22	1	2026-02-23	2026-05-08	\N	13
1285	1	2025-09-22	22	1	2026-02-23	2026-05-08	\N	14
1286	1	2025-09-22	22	1	2026-02-23	2026-05-08	\N	15
1287	1	2025-09-22	22	1	2026-02-23	2026-05-08	\N	16
1288	1	2025-09-22	22	1	2026-02-23	2026-05-08	\N	17
1289	1	2025-09-29	22	1	2026-02-23	2026-05-08	\N	12
1290	1	2025-09-29	22	1	2026-02-23	2026-05-08	\N	13
1291	1	2025-09-29	22	1	2026-02-23	2026-05-08	\N	14
1292	1	2025-09-29	22	1	2026-02-23	2026-05-08	\N	15
1293	1	2025-09-29	22	1	2026-02-23	2026-05-08	\N	16
1294	1	2025-09-29	22	1	2026-02-23	2026-05-08	\N	17
2520	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	12
2521	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	13
2522	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	14
2523	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	15
2524	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	16
2525	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	17
2526	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	18
2527	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	19
2528	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	20
2529	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	21
2530	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	22
2531	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	23
2532	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	28
2533	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	29
2534	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	30
2535	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	31
2536	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	32
2537	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	33
2538	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	34
2539	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	35
2540	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	36
2541	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	37
2542	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	38
2543	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	39
2544	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	40
2545	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	41
2546	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	42
2547	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	43
2548	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	44
2549	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	45
2550	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	46
2551	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	47
2552	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	48
2553	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	49
2554	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	50
2555	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	51
2556	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	52
2557	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	53
2558	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	54
2559	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	55
2560	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	56
2561	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	57
2562	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	58
2563	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	59
2564	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	60
2565	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	61
2566	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	62
2567	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	63
2568	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	64
2569	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	65
2570	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	66
2571	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	67
2572	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	68
2573	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	69
2574	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	70
2575	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	71
2576	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	72
2577	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	73
2578	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	74
2579	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	75
2580	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	76
2581	4	2026-04-13	41	1	2026-04-16	2026-05-08	\N	77
2582	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	12
2583	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	13
2584	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	14
2585	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	15
2586	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	16
2587	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	17
2588	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	18
2589	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	19
2590	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	20
2591	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	21
2592	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	22
2593	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	23
2594	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	28
2595	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	29
2596	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	30
2597	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	31
2598	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	32
2599	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	33
2600	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	34
2601	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	35
2602	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	36
2603	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	37
2604	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	38
2605	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	39
2606	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	40
2607	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	41
2608	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	42
2609	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	43
2610	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	44
2611	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	45
2612	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	46
2613	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	47
2614	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	48
2615	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	49
2616	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	50
2617	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	51
2618	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	52
2619	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	53
2620	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	54
2621	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	55
2622	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	56
2623	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	57
2624	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	58
2625	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	59
2626	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	60
2627	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	61
2628	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	62
2629	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	63
2630	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	64
2631	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	65
2632	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	66
2633	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	67
2634	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	68
2635	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	69
2636	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	70
2637	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	71
2638	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	72
2639	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	73
2640	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	74
2641	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	75
2642	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	76
2643	4	2026-04-14	41	1	2026-04-16	2026-05-08	\N	77
207	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	1
208	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	1
209	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	1
210	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	1
211	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	1
343	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	19
344	1	2025-09-12	53	1	2026-02-01	2026-05-08	\N	19
345	1	2025-09-13	53	1	2026-02-01	2026-05-08	\N	19
346	1	2025-09-20	53	1	2026-02-01	2026-05-08	\N	19
479	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	32
480	1	2025-09-04	46	1	2026-02-01	2026-05-08	\N	32
481	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	32
482	1	2025-09-16	46	1	2026-02-01	2026-05-08	\N	32
483	1	2025-09-20	46	1	2026-02-01	2026-05-08	\N	32
615	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	39
212	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	2
213	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	2
214	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	2
215	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	2
216	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	2
217	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	3
218	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	3
219	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	3
220	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	3
221	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	3
223	2	2025-08-12	41	1	2026-02-01	2026-05-08	\N	12
224	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	12
225	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	12
226	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	12
227	1	2025-09-18	46	1	2026-02-01	2026-05-08	\N	12
228	2	2025-09-20	46	1	2026-02-01	2026-05-08	\N	12
229	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	12
230	1	2025-10-02	46	1	2026-02-01	2026-05-08	\N	12
231	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	12
232	1	2025-10-17	41	1	2026-02-01	2026-05-08	\N	12
233	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	12
234	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	12
235	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	12
237	2	2025-08-12	41	1	2026-02-01	2026-05-08	\N	13
238	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	13
239	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	13
240	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	13
241	1	2025-09-18	46	1	2026-02-01	2026-05-08	\N	13
242	2	2025-09-20	46	1	2026-02-01	2026-05-08	\N	13
243	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	13
244	1	2025-10-02	46	1	2026-02-01	2026-05-08	\N	13
245	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	13
246	1	2025-10-17	41	1	2026-02-01	2026-05-08	\N	13
247	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	13
248	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	13
249	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	13
251	2	2025-08-12	41	1	2026-02-01	2026-05-08	\N	14
252	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	14
253	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	14
254	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	14
255	1	2025-09-18	46	1	2026-02-01	2026-05-08	\N	14
256	2	2025-09-20	46	1	2026-02-01	2026-05-08	\N	14
257	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	14
258	1	2025-10-02	46	1	2026-02-01	2026-05-08	\N	14
259	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	14
260	1	2025-10-17	41	1	2026-02-01	2026-05-08	\N	14
261	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	14
262	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	14
263	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	14
265	2	2025-08-12	41	1	2026-02-01	2026-05-08	\N	15
266	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	15
267	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	15
268	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	15
269	1	2025-09-18	46	1	2026-02-01	2026-05-08	\N	15
270	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	15
271	1	2025-10-02	46	1	2026-02-01	2026-05-08	\N	15
272	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	15
273	1	2025-10-17	41	1	2026-02-01	2026-05-08	\N	15
274	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	15
275	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	15
276	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	15
278	2	2025-08-12	41	1	2026-02-01	2026-05-08	\N	16
279	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	16
280	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	16
281	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	16
282	1	2025-09-18	46	1	2026-02-01	2026-05-08	\N	16
283	2	2025-09-20	46	1	2026-02-01	2026-05-08	\N	16
284	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	16
285	1	2025-10-02	46	1	2026-02-01	2026-05-08	\N	16
286	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	16
287	1	2025-10-17	41	1	2026-02-01	2026-05-08	\N	16
288	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	16
289	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	16
290	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	16
292	2	2025-08-12	41	1	2026-02-01	2026-05-08	\N	17
293	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	17
294	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	17
295	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	17
296	1	2025-09-18	46	1	2026-02-01	2026-05-08	\N	17
297	2	2025-09-20	46	1	2026-02-01	2026-05-08	\N	17
298	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	17
299	1	2025-10-02	46	1	2026-02-01	2026-05-08	\N	17
300	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	17
301	1	2025-10-17	41	1	2026-02-01	2026-05-08	\N	17
302	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	17
303	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	17
304	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	17
305	1	2025-06-23	53	1	2026-02-01	2026-05-08	\N	18
306	1	2025-06-30	53	1	2026-02-01	2026-05-08	\N	18
307	1	2025-07-07	53	1	2026-02-01	2026-05-08	\N	18
308	1	2025-07-14	53	1	2026-02-01	2026-05-08	\N	18
309	1	2025-07-21	53	1	2026-02-01	2026-05-08	\N	18
310	1	2025-07-28	53	1	2026-02-01	2026-05-08	\N	18
311	1	2025-08-04	53	1	2026-02-01	2026-05-08	\N	18
312	1	2025-08-11	53	1	2026-02-01	2026-05-08	\N	18
313	1	2025-08-18	53	1	2026-02-01	2026-05-08	\N	18
314	1	2025-08-24	53	1	2026-02-01	2026-05-08	\N	18
315	1	2025-08-27	46	1	2026-02-01	2026-05-08	\N	18
316	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	18
317	1	2025-09-01	53	1	2026-02-01	2026-05-08	\N	18
318	1	2025-09-05	53	1	2026-02-01	2026-05-08	\N	18
319	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	18
320	1	2025-09-12	53	1	2026-02-01	2026-05-08	\N	18
321	1	2025-09-13	53	1	2026-02-01	2026-05-08	\N	18
322	1	2025-09-20	53	1	2026-02-01	2026-05-08	\N	18
324	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	18
325	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	18
326	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	18
327	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	18
328	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	18
329	1	2025-06-23	53	1	2026-02-01	2026-05-08	\N	19
330	1	2025-06-30	53	1	2026-02-01	2026-05-08	\N	19
331	1	2025-07-07	53	1	2026-02-01	2026-05-08	\N	19
332	1	2025-07-14	53	1	2026-02-01	2026-05-08	\N	19
333	1	2025-07-21	53	1	2026-02-01	2026-05-08	\N	19
334	1	2025-07-28	53	1	2026-02-01	2026-05-08	\N	19
335	1	2025-08-04	53	1	2026-02-01	2026-05-08	\N	19
336	1	2025-08-11	53	1	2026-02-01	2026-05-08	\N	19
337	1	2025-08-18	53	1	2026-02-01	2026-05-08	\N	19
338	1	2025-08-24	53	1	2026-02-01	2026-05-08	\N	19
339	1	2025-08-27	46	1	2026-02-01	2026-05-08	\N	19
340	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	19
341	1	2025-09-01	53	1	2026-02-01	2026-05-08	\N	19
342	1	2025-09-05	53	1	2026-02-01	2026-05-08	\N	19
347	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	19
348	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	19
349	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	19
350	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	19
351	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	19
352	1	2025-06-23	53	1	2026-02-01	2026-05-08	\N	20
353	1	2025-06-30	53	1	2026-02-01	2026-05-08	\N	20
354	1	2025-07-07	53	1	2026-02-01	2026-05-08	\N	20
355	1	2025-07-14	53	1	2026-02-01	2026-05-08	\N	20
356	1	2025-07-21	53	1	2026-02-01	2026-05-08	\N	20
357	1	2025-07-28	53	1	2026-02-01	2026-05-08	\N	20
358	1	2025-08-04	53	1	2026-02-01	2026-05-08	\N	20
359	1	2025-08-11	53	1	2026-02-01	2026-05-08	\N	20
360	1	2025-08-18	53	1	2026-02-01	2026-05-08	\N	20
361	1	2025-08-24	53	1	2026-02-01	2026-05-08	\N	20
362	1	2025-08-27	46	1	2026-02-01	2026-05-08	\N	20
363	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	20
364	1	2025-09-01	53	1	2026-02-01	2026-05-08	\N	20
365	1	2025-09-05	53	1	2026-02-01	2026-05-08	\N	20
366	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	20
367	1	2025-09-12	53	1	2026-02-01	2026-05-08	\N	20
368	1	2025-09-13	53	1	2026-02-01	2026-05-08	\N	20
369	1	2025-09-20	53	1	2026-02-01	2026-05-08	\N	20
371	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	20
372	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	20
373	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	20
374	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	20
375	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	20
376	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	21
377	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	21
378	2	2025-09-07	58	2	2026-02-01	2026-05-08	\N	21
379	2	2025-09-14	58	2	2026-02-01	2026-05-08	\N	21
380	2	2025-09-21	58	1	2026-02-01	2026-05-08	\N	21
381	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	21
382	1	2025-10-05	58	1	2026-02-01	2026-05-08	\N	21
383	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	21
384	1	2025-10-19	58	1	2026-02-01	2026-05-08	\N	21
385	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	21
386	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	21
387	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	21
388	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	22
389	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	22
390	2	2025-09-07	58	2	2026-02-01	2026-05-08	\N	22
391	2	2025-09-14	58	1	2026-02-01	2026-05-08	\N	22
392	2	2025-09-21	58	1	2026-02-01	2026-05-08	\N	22
393	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	22
394	1	2025-10-05	58	1	2026-02-01	2026-05-08	\N	22
395	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	22
396	1	2025-10-19	58	1	2026-02-01	2026-05-08	\N	22
397	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	22
398	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	22
399	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	22
400	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	23
401	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	23
402	2	2025-09-14	58	1	2026-02-01	2026-05-08	\N	23
403	2	2025-09-21	58	1	2026-02-01	2026-05-08	\N	23
404	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	23
405	1	2025-10-05	58	1	2026-02-01	2026-05-08	\N	23
406	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	23
407	1	2025-10-19	58	1	2026-02-01	2026-05-08	\N	23
408	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	23
409	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	23
410	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	23
412	1	2025-07-21	24	1	2026-02-01	2026-05-08	\N	28
413	1	2025-08-18	23	1	2026-02-01	2026-05-08	\N	28
414	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	28
415	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	28
416	1	2025-09-04	46	1	2026-02-01	2026-05-08	\N	28
417	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	28
418	1	2025-09-16	46	1	2026-02-01	2026-05-08	\N	28
419	1	2025-09-20	46	1	2026-02-01	2026-05-08	\N	28
420	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	28
421	1	2025-10-03	46	1	2026-02-01	2026-05-08	\N	28
422	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	28
423	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	28
424	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	28
425	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	28
427	1	2025-07-21	24	1	2026-02-01	2026-05-08	\N	29
428	2	2025-08-14	46	1	2026-02-01	2026-05-08	\N	29
429	1	2025-08-18	23	1	2026-02-01	2026-05-08	\N	29
430	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	29
431	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	29
432	1	2025-09-04	46	1	2026-02-01	2026-05-08	\N	29
433	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	29
434	1	2025-09-16	46	1	2026-02-01	2026-05-08	\N	29
435	1	2025-09-20	46	1	2026-02-01	2026-05-08	\N	29
436	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	29
437	1	2025-10-03	46	1	2026-02-01	2026-05-08	\N	29
438	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	29
439	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	29
440	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	29
441	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	29
443	1	2025-07-21	24	1	2026-02-01	2026-05-08	\N	30
444	1	2025-08-18	23	1	2026-02-01	2026-05-08	\N	30
445	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	30
446	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	30
447	1	2025-09-04	46	1	2026-02-01	2026-05-08	\N	30
448	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	30
449	1	2025-09-16	46	1	2026-02-01	2026-05-08	\N	30
450	1	2025-09-20	46	1	2026-02-01	2026-05-08	\N	30
451	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	30
452	1	2025-10-03	46	1	2026-02-01	2026-05-08	\N	30
453	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	30
454	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	30
455	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	30
456	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	30
458	1	2025-07-21	24	1	2026-02-01	2026-05-08	\N	31
459	2	2025-08-12	41	1	2026-02-01	2026-05-08	\N	31
460	1	2025-08-18	23	1	2026-02-01	2026-05-08	\N	31
461	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	31
462	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	31
463	1	2025-09-04	46	1	2026-02-01	2026-05-08	\N	31
464	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	31
465	1	2025-09-16	46	1	2026-02-01	2026-05-08	\N	31
466	1	2025-09-20	46	1	2026-02-01	2026-05-08	\N	31
467	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	31
468	1	2025-10-03	46	1	2026-02-01	2026-05-08	\N	31
469	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	31
470	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	31
471	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	31
472	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	31
474	1	2025-06-23	44	1	2026-02-01	2026-05-08	\N	32
475	1	2025-06-30	44	1	2026-02-01	2026-05-08	\N	32
476	1	2025-07-21	24	1	2026-02-01	2026-05-08	\N	32
477	1	2025-08-18	23	1	2026-02-01	2026-05-08	\N	32
478	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	32
484	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	32
485	1	2025-10-03	46	1	2026-02-01	2026-05-08	\N	32
486	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	32
487	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	32
488	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	32
489	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	32
491	1	2025-06-23	44	1	2026-02-01	2026-05-08	\N	33
492	1	2025-06-30	44	1	2026-02-01	2026-05-08	\N	33
493	1	2025-07-21	24	1	2026-02-01	2026-05-08	\N	33
494	2	2025-08-14	46	1	2026-02-01	2026-05-08	\N	33
495	1	2025-08-18	23	1	2026-02-01	2026-05-08	\N	33
496	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	33
497	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	33
498	1	2025-09-04	46	1	2026-02-01	2026-05-08	\N	33
499	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	33
500	1	2025-09-16	46	1	2026-02-01	2026-05-08	\N	33
501	1	2025-09-20	46	1	2026-02-01	2026-05-08	\N	33
502	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	33
503	1	2025-10-03	46	1	2026-02-01	2026-05-08	\N	33
504	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	33
505	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	33
506	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	33
507	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	33
509	1	2025-06-23	44	1	2026-02-01	2026-05-08	\N	34
510	1	2025-06-30	44	1	2026-02-01	2026-05-08	\N	34
511	1	2025-07-21	24	1	2026-02-01	2026-05-08	\N	34
512	2	2025-08-14	46	1	2026-02-01	2026-05-08	\N	34
513	1	2025-08-18	23	1	2026-02-01	2026-05-08	\N	34
514	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	34
515	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	34
516	1	2025-09-04	46	1	2026-02-01	2026-05-08	\N	34
517	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	34
518	1	2025-09-16	46	1	2026-02-01	2026-05-08	\N	34
519	1	2025-09-20	46	1	2026-02-01	2026-05-08	\N	34
520	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	34
521	1	2025-10-03	46	1	2026-02-01	2026-05-08	\N	34
522	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	34
523	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	34
524	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	34
525	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	34
527	1	2025-06-23	44	1	2026-02-01	2026-05-08	\N	35
528	1	2025-06-30	44	1	2026-02-01	2026-05-08	\N	35
529	1	2025-07-21	24	1	2026-02-01	2026-05-08	\N	35
530	2	2025-08-12	41	1	2026-02-01	2026-05-08	\N	35
531	2	2025-08-14	46	1	2026-02-01	2026-05-08	\N	35
532	1	2025-08-18	23	1	2026-02-01	2026-05-08	\N	35
533	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	35
534	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	35
535	1	2025-09-04	46	1	2026-02-01	2026-05-08	\N	35
536	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	35
537	1	2025-09-16	46	1	2026-02-01	2026-05-08	\N	35
538	1	2025-09-20	46	1	2026-02-01	2026-05-08	\N	35
539	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	35
540	1	2025-10-03	46	1	2026-02-01	2026-05-08	\N	35
541	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	35
542	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	35
543	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	35
544	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	35
546	1	2025-06-23	44	1	2026-02-01	2026-05-08	\N	36
547	1	2025-06-30	44	1	2026-02-01	2026-05-08	\N	36
548	1	2025-07-21	24	1	2026-02-01	2026-05-08	\N	36
549	2	2025-08-12	41	1	2026-02-01	2026-05-08	\N	36
550	2	2025-08-14	46	1	2026-02-01	2026-05-08	\N	36
551	1	2025-08-18	23	1	2026-02-01	2026-05-08	\N	36
552	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	36
553	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	36
554	1	2025-09-04	46	1	2026-02-01	2026-05-08	\N	36
555	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	36
556	1	2025-09-16	46	1	2026-02-01	2026-05-08	\N	36
557	1	2025-09-20	46	1	2026-02-01	2026-05-08	\N	36
558	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	36
559	1	2025-10-03	46	1	2026-02-01	2026-05-08	\N	36
560	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	36
561	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	36
562	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	36
563	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	36
565	1	2025-06-23	44	1	2026-02-01	2026-05-08	\N	37
566	1	2025-06-30	44	1	2026-02-01	2026-05-08	\N	37
567	1	2025-07-21	24	1	2026-02-01	2026-05-08	\N	37
568	2	2025-08-12	41	1	2026-02-01	2026-05-08	\N	37
569	2	2025-08-14	46	1	2026-02-01	2026-05-08	\N	37
570	1	2025-08-18	23	1	2026-02-01	2026-05-08	\N	37
571	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	37
572	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	37
573	1	2025-09-04	46	1	2026-02-01	2026-05-08	\N	37
574	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	37
575	1	2025-09-16	46	1	2026-02-01	2026-05-08	\N	37
576	1	2025-09-20	46	1	2026-02-01	2026-05-08	\N	37
577	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	37
578	1	2025-10-03	46	1	2026-02-01	2026-05-08	\N	37
579	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	37
580	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	37
581	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	37
582	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	37
584	1	2025-06-23	44	1	2026-02-01	2026-05-08	\N	38
585	1	2025-06-30	44	1	2026-02-01	2026-05-08	\N	38
586	1	2025-07-21	24	1	2026-02-01	2026-05-08	\N	38
587	2	2025-08-14	46	1	2026-02-01	2026-05-08	\N	38
588	1	2025-08-18	23	1	2026-02-01	2026-05-08	\N	38
589	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	38
590	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	38
591	1	2025-09-04	46	1	2026-02-01	2026-05-08	\N	38
592	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	38
593	1	2025-09-16	46	1	2026-02-01	2026-05-08	\N	38
594	1	2025-09-20	46	1	2026-02-01	2026-05-08	\N	38
595	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	38
596	1	2025-10-03	46	1	2026-02-01	2026-05-08	\N	38
597	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	38
598	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	38
599	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	38
600	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	38
602	1	2025-06-23	44	1	2026-02-01	2026-05-08	\N	39
603	1	2025-06-30	44	1	2026-02-01	2026-05-08	\N	39
604	1	2025-07-21	24	1	2026-02-01	2026-05-08	\N	39
605	2	2025-08-12	41	1	2026-02-01	2026-05-08	\N	39
606	1	2025-08-18	23	1	2026-02-01	2026-05-08	\N	39
607	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	39
608	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	39
609	1	2025-09-04	46	1	2026-02-01	2026-05-08	\N	39
610	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	39
611	1	2025-09-16	46	1	2026-02-01	2026-05-08	\N	39
612	1	2025-09-20	46	1	2026-02-01	2026-05-08	\N	39
613	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	39
614	1	2025-10-03	46	1	2026-02-01	2026-05-08	\N	39
616	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	39
617	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	39
618	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	39
620	1	2025-06-23	44	1	2026-02-01	2026-05-08	\N	40
621	1	2025-06-30	44	1	2026-02-01	2026-05-08	\N	40
622	1	2025-07-21	24	1	2026-02-01	2026-05-08	\N	40
623	1	2025-08-18	23	1	2026-02-01	2026-05-08	\N	40
624	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	40
625	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	40
626	1	2025-09-04	46	1	2026-02-01	2026-05-08	\N	40
627	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	40
628	1	2025-09-16	46	1	2026-02-01	2026-05-08	\N	40
629	1	2025-09-20	46	1	2026-02-01	2026-05-08	\N	40
630	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	40
631	1	2025-10-03	46	1	2026-02-01	2026-05-08	\N	40
632	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	40
633	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	40
634	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	40
635	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	40
637	1	2025-06-23	44	1	2026-02-01	2026-05-08	\N	41
638	1	2025-06-30	44	1	2026-02-01	2026-05-08	\N	41
639	1	2025-07-21	24	1	2026-02-01	2026-05-08	\N	41
640	2	2025-08-12	41	1	2026-02-01	2026-05-08	\N	41
641	2	2025-08-14	46	1	2026-02-01	2026-05-08	\N	41
642	1	2025-08-18	23	1	2026-02-01	2026-05-08	\N	41
643	2	2025-08-23	41	1	2026-02-01	2026-05-08	\N	41
644	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	41
645	1	2025-09-04	46	1	2026-02-01	2026-05-08	\N	41
646	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	41
647	1	2025-09-16	46	1	2026-02-01	2026-05-08	\N	41
648	1	2025-09-20	46	1	2026-02-01	2026-05-08	\N	41
649	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	41
650	1	2025-10-03	46	1	2026-02-01	2026-05-08	\N	41
651	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	41
652	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	41
653	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	41
654	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	41
655	3	2024-07-24	46	2	2026-02-01	2026-05-08	\N	42
656	3	2024-07-24	46	1	2026-02-01	2026-05-08	\N	42
657	1	2025-08-11	46	1	2026-02-01	2026-05-08	\N	42
658	1	2025-08-18	46	1	2026-02-01	2026-05-08	\N	42
659	1	2025-08-19	46	1	2026-02-01	2026-05-08	\N	42
660	1	2025-08-24	46	1	2026-02-01	2026-05-08	\N	42
661	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	42
662	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	42
663	1	2025-09-17	46	1	2026-02-01	2026-05-08	\N	42
664	1	2025-09-21	46	1	2026-02-01	2026-05-08	\N	42
665	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	42
666	1	2025-10-02	46	1	2026-02-01	2026-05-08	\N	42
667	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	42
668	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	42
669	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	42
670	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	42
671	3	2024-07-24	46	2	2026-02-01	2026-05-08	\N	43
672	3	2024-07-24	46	1	2026-02-01	2026-05-08	\N	43
673	1	2025-08-11	46	1	2026-02-01	2026-05-08	\N	43
674	1	2025-08-18	46	1	2026-02-01	2026-05-08	\N	43
675	1	2025-08-19	46	1	2026-02-01	2026-05-08	\N	43
676	1	2025-08-24	46	1	2026-02-01	2026-05-08	\N	43
677	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	43
678	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	43
679	1	2025-09-17	46	1	2026-02-01	2026-05-08	\N	43
680	1	2025-09-21	46	1	2026-02-01	2026-05-08	\N	43
681	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	43
682	1	2025-10-02	46	1	2026-02-01	2026-05-08	\N	43
683	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	43
684	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	43
685	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	43
686	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	43
687	3	2024-07-24	46	2	2026-02-01	2026-05-08	\N	44
688	3	2024-07-24	46	1	2026-02-01	2026-05-08	\N	44
689	1	2025-08-11	46	1	2026-02-01	2026-05-08	\N	44
690	2	2025-08-14	46	1	2026-02-01	2026-05-08	\N	44
691	1	2025-08-18	46	1	2026-02-01	2026-05-08	\N	44
692	1	2025-08-19	46	1	2026-02-01	2026-05-08	\N	44
693	1	2025-08-24	46	1	2026-02-01	2026-05-08	\N	44
694	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	44
695	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	44
696	1	2025-09-17	46	1	2026-02-01	2026-05-08	\N	44
697	1	2025-09-21	46	1	2026-02-01	2026-05-08	\N	44
698	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	44
699	1	2025-10-02	46	1	2026-02-01	2026-05-08	\N	44
700	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	44
701	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	44
702	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	44
703	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	44
704	3	2024-07-24	46	2	2026-02-01	2026-05-08	\N	45
705	3	2024-07-24	46	1	2026-02-01	2026-05-08	\N	45
706	1	2025-08-11	46	1	2026-02-01	2026-05-08	\N	45
707	2	2025-08-14	46	1	2026-02-01	2026-05-08	\N	45
708	1	2025-08-18	46	1	2026-02-01	2026-05-08	\N	45
709	1	2025-08-19	46	1	2026-02-01	2026-05-08	\N	45
710	1	2025-08-24	46	1	2026-02-01	2026-05-08	\N	45
711	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	45
712	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	45
713	1	2025-09-17	46	1	2026-02-01	2026-05-08	\N	45
714	1	2025-09-21	46	1	2026-02-01	2026-05-08	\N	45
715	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	45
716	1	2025-10-02	46	1	2026-02-01	2026-05-08	\N	45
717	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	45
718	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	45
719	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	45
720	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	45
721	3	2024-07-24	46	2	2026-02-01	2026-05-08	\N	46
722	3	2024-07-24	46	1	2026-02-01	2026-05-08	\N	46
723	1	2025-08-11	46	1	2026-02-01	2026-05-08	\N	46
724	1	2025-08-18	46	1	2026-02-01	2026-05-08	\N	46
725	1	2025-08-19	46	1	2026-02-01	2026-05-08	\N	46
726	1	2025-08-24	46	1	2026-02-01	2026-05-08	\N	46
727	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	46
728	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	46
729	1	2025-09-17	46	1	2026-02-01	2026-05-08	\N	46
730	1	2025-09-21	46	1	2026-02-01	2026-05-08	\N	46
731	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	46
732	1	2025-10-02	46	1	2026-02-01	2026-05-08	\N	46
733	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	46
734	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	46
735	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	46
736	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	46
737	3	2024-07-24	46	2	2026-02-01	2026-05-08	\N	47
738	3	2024-07-24	46	1	2026-02-01	2026-05-08	\N	47
739	1	2025-08-11	46	1	2026-02-01	2026-05-08	\N	47
740	1	2025-08-18	46	1	2026-02-01	2026-05-08	\N	47
741	1	2025-08-19	46	1	2026-02-01	2026-05-08	\N	47
742	1	2025-08-24	46	1	2026-02-01	2026-05-08	\N	47
743	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	47
744	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	47
745	1	2025-09-17	46	1	2026-02-01	2026-05-08	\N	47
746	1	2025-09-21	46	1	2026-02-01	2026-05-08	\N	47
747	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	47
748	1	2025-10-02	46	1	2026-02-01	2026-05-08	\N	47
749	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	47
750	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	47
751	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	47
752	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	47
753	3	2025-06-21	46	1	2026-02-01	2026-05-08	\N	48
755	1	2025-08-11	46	1	2026-02-01	2026-05-08	\N	48
756	1	2025-08-18	46	1	2026-02-01	2026-05-08	\N	48
757	1	2025-08-19	46	1	2026-02-01	2026-05-08	\N	48
758	1	2025-08-24	46	1	2026-02-01	2026-05-08	\N	48
759	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	48
760	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	48
761	1	2025-09-17	46	1	2026-02-01	2026-05-08	\N	48
762	1	2025-09-21	46	1	2026-02-01	2026-05-08	\N	48
763	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	48
764	1	2025-10-02	46	1	2026-02-01	2026-05-08	\N	48
765	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	48
766	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	48
767	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	48
768	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	48
769	3	2025-05-30	41	1	2026-02-01	2026-05-08	\N	49
770	2	2025-08-09	41	1	2026-02-01	2026-05-08	\N	49
771	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	49
772	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	49
773	1	2025-09-18	41	1	2026-02-01	2026-05-08	\N	49
774	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	49
775	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	49
776	1	2025-10-11	41	1	2026-02-01	2026-05-08	\N	49
777	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	49
778	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	49
779	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	49
780	3	2025-05-30	41	1	2026-02-01	2026-05-08	\N	50
781	2	2025-08-09	41	1	2026-02-01	2026-05-08	\N	50
782	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	50
783	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	50
784	1	2025-09-18	41	1	2026-02-01	2026-05-08	\N	50
785	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	50
786	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	50
787	1	2025-10-11	41	1	2026-02-01	2026-05-08	\N	50
788	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	50
789	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	50
790	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	50
791	3	2025-05-30	41	1	2026-02-01	2026-05-08	\N	51
792	2	2025-08-09	41	1	2026-02-01	2026-05-08	\N	51
793	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	51
794	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	51
795	1	2025-09-18	41	1	2026-02-01	2026-05-08	\N	51
796	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	51
797	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	51
798	1	2025-10-11	41	1	2026-02-01	2026-05-08	\N	51
799	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	51
800	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	51
801	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	51
802	3	2025-05-30	41	2	2026-02-01	2026-05-08	\N	52
803	3	2025-05-30	41	1	2026-02-01	2026-05-08	\N	52
804	2	2025-08-09	41	2	2026-02-01	2026-05-08	\N	52
805	2	2025-08-09	41	1	2026-02-01	2026-05-08	\N	52
806	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	52
807	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	52
808	1	2025-09-18	41	1	2026-02-01	2026-05-08	\N	52
809	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	52
810	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	52
811	1	2025-10-11	41	1	2026-02-01	2026-05-08	\N	52
812	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	52
813	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	52
814	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	52
815	3	2025-05-30	41	1	2026-02-01	2026-05-08	\N	53
816	2	2025-08-09	41	1	2026-02-01	2026-05-08	\N	53
817	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	53
818	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	53
819	1	2025-09-18	41	1	2026-02-01	2026-05-08	\N	53
820	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	53
821	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	53
822	1	2025-10-11	41	1	2026-02-01	2026-05-08	\N	53
823	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	53
824	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	53
825	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	53
826	3	2025-05-30	41	1	2026-02-01	2026-05-08	\N	54
827	2	2025-08-09	41	1	2026-02-01	2026-05-08	\N	54
828	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	54
829	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	54
830	1	2025-09-18	41	1	2026-02-01	2026-05-08	\N	54
831	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	54
832	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	54
833	1	2025-10-11	41	1	2026-02-01	2026-05-08	\N	54
834	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	54
835	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	54
836	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	54
837	3	2025-05-30	41	1	2026-02-01	2026-05-08	\N	55
838	2	2025-08-09	41	1	2026-02-01	2026-05-08	\N	55
839	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	55
840	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	55
841	1	2025-09-18	41	1	2026-02-01	2026-05-08	\N	55
842	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	55
843	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	55
844	1	2025-10-11	41	1	2026-02-01	2026-05-08	\N	55
845	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	55
846	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	55
847	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	55
848	3	2025-05-30	41	1	2026-02-01	2026-05-08	\N	56
849	2	2025-08-09	41	1	2026-02-01	2026-05-08	\N	56
850	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	56
851	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	56
852	1	2025-09-18	41	1	2026-02-01	2026-05-08	\N	56
853	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	56
854	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	56
855	1	2025-10-11	41	1	2026-02-01	2026-05-08	\N	56
856	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	56
857	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	56
858	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	56
859	3	2025-05-30	41	1	2026-02-01	2026-05-08	\N	57
860	2	2025-08-09	41	1	2026-02-01	2026-05-08	\N	57
861	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	57
862	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	57
863	1	2025-09-18	41	1	2026-02-01	2026-05-08	\N	57
864	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	57
865	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	57
866	1	2025-10-11	41	1	2026-02-01	2026-05-08	\N	57
867	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	57
868	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	57
869	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	57
870	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	58
871	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	58
872	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	58
873	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	58
874	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	58
875	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	58
876	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	58
877	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	58
878	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	58
879	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	58
880	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	58
881	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	58
882	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	58
883	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	58
884	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	58
885	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	58
886	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	59
887	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	59
888	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	59
889	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	59
890	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	59
891	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	59
892	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	59
893	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	59
894	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	59
895	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	59
896	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	59
897	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	59
898	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	59
899	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	59
900	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	59
901	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	59
902	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	60
903	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	60
904	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	60
905	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	60
906	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	60
907	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	60
908	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	60
909	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	60
910	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	60
911	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	60
912	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	60
913	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	60
914	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	60
915	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	60
916	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	60
917	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	60
918	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	61
919	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	61
920	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	61
921	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	61
922	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	61
923	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	61
924	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	61
925	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	61
926	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	61
927	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	61
928	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	61
929	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	61
930	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	61
931	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	61
932	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	61
933	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	61
934	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	62
935	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	62
936	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	62
937	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	62
938	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	62
939	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	62
940	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	62
941	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	62
942	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	62
943	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	62
944	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	62
945	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	62
946	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	62
947	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	62
948	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	62
949	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	62
950	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	62
951	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	63
952	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	63
953	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	63
954	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	63
955	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	63
956	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	63
957	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	63
958	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	63
959	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	63
960	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	63
961	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	63
962	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	63
963	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	63
964	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	63
965	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	63
966	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	63
967	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	63
968	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	64
969	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	64
970	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	64
971	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	64
972	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	64
973	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	64
974	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	64
975	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	64
976	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	64
977	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	64
978	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	64
979	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	64
980	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	64
981	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	64
982	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	64
983	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	64
984	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	64
985	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	65
986	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	65
987	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	65
988	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	65
989	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	65
990	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	65
991	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	65
992	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	65
993	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	65
994	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	65
995	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	65
996	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	65
997	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	65
998	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	65
999	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	65
1000	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	65
1001	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	65
1002	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	66
1003	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	66
1004	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	66
1005	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	66
1006	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	66
1007	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	66
1008	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	66
1009	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	66
1010	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	66
1011	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	66
1012	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	66
1013	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	66
1014	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	66
1015	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	66
1016	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	66
1017	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	66
1018	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	66
1019	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	67
1020	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	67
1021	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	67
1022	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	67
1023	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	67
1024	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	67
1025	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	67
1026	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	67
1027	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	67
1028	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	67
1029	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	67
1030	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	67
1031	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	67
1032	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	67
1033	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	67
1034	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	67
1035	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	67
1036	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	68
1037	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	68
1038	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	68
1039	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	68
1040	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	68
1041	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	68
1042	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	68
1043	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	68
1044	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	68
1045	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	68
1046	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	68
1047	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	68
1048	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	68
1049	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	68
1050	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	68
1051	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	68
1052	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	68
1053	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	69
1054	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	69
1055	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	69
1056	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	69
1057	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	69
1058	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	69
1059	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	69
1060	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	69
1061	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	69
1062	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	69
1063	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	69
1064	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	69
1065	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	69
1066	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	69
1067	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	69
1068	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	69
1069	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	69
1070	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	70
1071	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	70
1072	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	70
1073	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	70
1074	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	70
1075	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	70
1076	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	70
1077	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	70
1078	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	70
1079	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	70
1080	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	70
1081	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	70
1082	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	70
1083	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	70
1084	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	70
1085	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	70
1086	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	70
1087	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	71
1088	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	71
1089	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	71
1090	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	71
1091	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	71
1092	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	71
1093	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	71
1094	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	71
1095	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	71
1096	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	71
1097	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	71
1098	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	71
1099	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	71
1100	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	71
1101	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	71
1102	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	71
1103	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	71
1104	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	72
1105	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	72
1106	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	72
1107	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	72
1108	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	72
1109	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	72
1110	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	72
1111	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	72
1112	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	72
1113	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	72
1114	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	72
1115	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	72
1116	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	72
1117	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	72
1118	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	72
1119	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	72
1120	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	72
1121	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	73
1122	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	73
1123	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	73
1124	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	73
1125	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	73
1126	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	73
1127	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	73
1128	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	73
1129	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	73
1130	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	73
1131	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	73
1132	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	73
1133	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	73
1134	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	73
1135	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	73
1136	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	73
1137	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	73
1138	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	74
1139	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	74
1140	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	74
1141	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	74
1142	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	74
1143	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	74
1144	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	74
1145	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	74
1146	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	74
1147	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	74
1148	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	74
1149	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	74
1150	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	74
1151	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	74
1152	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	74
1153	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	74
1154	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	74
1155	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	75
1156	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	75
1157	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	75
1158	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	75
1159	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	75
1160	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	75
1161	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	75
1162	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	75
1163	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	75
1164	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	75
1165	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	75
1166	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	75
1167	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	75
1168	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	75
1169	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	75
1170	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	75
1171	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	75
1172	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	76
1173	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	76
1174	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	76
1175	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	76
1176	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	76
1177	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	76
1178	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	76
1179	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	76
1180	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	76
1181	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	76
1182	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	76
1183	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	76
1184	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	76
1185	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	76
1186	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	76
1187	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	76
1188	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	76
1189	1	2025-06-26	54	1	2026-02-01	2026-05-08	\N	77
1190	1	2025-07-10	54	1	2026-02-01	2026-05-08	\N	77
1191	1	2025-07-16	54	1	2026-02-01	2026-05-08	\N	77
1192	1	2025-08-07	54	1	2026-02-01	2026-05-08	\N	77
1193	1	2025-08-13	54	1	2026-02-01	2026-05-08	\N	77
1194	1	2025-08-28	54	1	2026-02-01	2026-05-08	\N	77
1195	4	2025-08-29	41	1	2026-02-01	2026-05-08	\N	77
1196	1	2025-09-04	54	1	2026-02-01	2026-05-08	\N	77
1197	4	2025-09-06	41	1	2026-02-01	2026-05-08	\N	77
1198	1	2025-09-11	54	1	2026-02-01	2026-05-08	\N	77
1199	1	2025-09-18	54	1	2026-02-01	2026-05-08	\N	77
1200	4	2025-09-25	41	1	2026-02-01	2026-05-08	\N	77
1201	1	2025-10-02	54	1	2026-02-01	2026-05-08	\N	77
1202	4	2025-10-08	41	1	2026-02-01	2026-05-08	\N	77
1203	4	2025-10-20	41	1	2026-02-01	2026-05-08	\N	77
1204	4	2025-10-22	41	1	2026-02-01	2026-05-08	\N	77
1205	4	2025-10-31	41	1	2026-02-01	2026-05-08	\N	77
222	3	2025-06-21	41	1	2026-02-01	2026-05-08	\N	12
236	3	2025-06-21	41	1	2026-02-01	2026-05-08	\N	13
250	3	2025-06-21	41	1	2026-02-01	2026-05-08	\N	14
264	3	2025-06-21	41	1	2026-02-01	2026-05-08	\N	15
277	3	2025-06-21	41	1	2026-02-01	2026-05-08	\N	16
291	3	2025-06-21	41	1	2026-02-01	2026-05-08	\N	17
411	3	2024-07-25	41	1	2026-02-01	2026-05-08	\N	28
426	3	2024-07-25	41	1	2026-02-01	2026-05-08	\N	29
442	3	2024-07-25	41	1	2026-02-01	2026-05-08	\N	30
457	3	2024-07-25	41	1	2026-02-01	2026-05-08	\N	31
473	3	2025-06-21	41	1	2026-02-01	2026-05-08	\N	32
490	3	2025-06-21	41	1	2026-02-01	2026-05-08	\N	33
508	3	2025-06-21	41	1	2026-02-01	2026-05-08	\N	34
526	3	2025-06-21	41	1	2026-02-01	2026-05-08	\N	35
545	3	2025-06-21	41	1	2026-02-01	2026-05-08	\N	36
564	3	2025-06-21	41	1	2026-02-01	2026-05-08	\N	37
583	3	2025-06-21	41	1	2026-02-01	2026-05-08	\N	38
601	3	2025-06-21	41	1	2026-02-01	2026-05-08	\N	39
619	3	2025-06-21	41	1	2026-02-01	2026-05-08	\N	40
636	3	2025-06-21	41	1	2026-02-01	2026-05-08	\N	41
1206	3	2024-06-10	47	1	2026-02-01	2026-05-08	\N	90
1207	3	2024-06-10	47	1	2026-02-01	2026-05-08	\N	91
1208	3	2024-06-10	47	1	2026-02-01	2026-05-08	\N	92
1209	3	2024-06-10	47	1	2026-02-01	2026-05-08	\N	93
1210	3	2024-06-10	47	1	2026-02-01	2026-05-08	\N	94
1211	3	2025-07-01	47	1	2026-02-01	2026-05-08	\N	95
1212	3	2025-07-01	47	1	2026-02-01	2026-05-08	\N	96
1213	3	2025-07-01	47	1	2026-02-01	2026-05-08	\N	97
1214	3	2025-07-01	47	1	2026-02-01	2026-05-08	\N	98
5520	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	405
3896	2	2026-06-13	47	1	2026-06-15	2026-06-15	Replaced tube with cage. Poor growth. Entire patch needs weeded and fresh mulch. (KR - we need to verify that this was really tree number 004 during a future site visit.)	146
3897	2	2026-06-13	47	2	2026-06-15	2026-06-15	Replaced tube with cage. Poor growth. Entire patch needs weeded and fresh mulch. (KR - we need to verify that this was really tree number 004 during a future site visit.)	146
3898	2	2026-06-13	47	3	2026-06-15	2026-06-15	Replaced tube with cage. Poor growth. Entire patch needs weeded and fresh mulch. (KR - we need to verify that this was really tree number 004 during a future site visit.)	146
3899	2	2026-06-13	47	4	2026-06-15	2026-06-15	Replaced tube with cage. Poor growth. Entire patch needs weeded and fresh mulch. (KR - we need to verify that this was really tree number 004 during a future site visit.)	146
3900	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	298
3901	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	299
3902	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	300
3903	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	301
3904	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	302
3905	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	17
3906	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	15
3907	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	12
3908	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	16
3909	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	13
3910	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	14
3911	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	20
3912	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	19
3913	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	18
3914	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	22
3915	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	23
3916	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	21
3917	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	29
3918	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	30
3919	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	28
3920	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	38
3921	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	33
3922	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	32
3923	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	36
3924	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	37
3925	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	35
3926	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	41
3927	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	31
3928	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	39
3929	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	40
3930	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	34
3931	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	42
3932	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	43
3933	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	44
3934	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	45
3935	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	46
3936	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	47
3937	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	48
3938	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	49
3939	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	50
3940	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	51
3941	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	52
3942	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	53
3943	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	54
3944	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	55
3945	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	56
3946	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	57
3947	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	303
3948	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	304
3878	2	2026-06-10	47	3	2026-06-15	2026-06-15	\N	90
3879	2	2026-06-10	47	1	2026-06-15	2026-06-15	\N	91
3880	2	2026-06-10	47	3	2026-06-15	2026-06-15	\N	91
3881	2	2026-06-10	47	1	2026-06-15	2026-06-15	Has many flowers!	92
3882	2	2026-06-10	47	3	2026-06-15	2026-06-15	Has many flowers!	92
3887	2	2026-06-10	47	1	2026-06-15	2026-06-15	\N	379
3888	2	2026-06-10	47	2	2026-06-15	2026-06-15	\N	379
3889	2	2026-06-10	47	3	2026-06-15	2026-06-15	\N	379
3883	2	2026-06-10	47	1	2026-06-15	2026-06-15	\N	93
3884	2	2026-06-10	47	3	2026-06-15	2026-06-15	\N	93
3885	2	2026-06-10	47	1	2026-06-15	2026-06-15	\N	94
3886	2	2026-06-10	47	3	2026-06-15	2026-06-15	\N	94
3893	2	2026-06-10	47	1	2026-06-15	2026-06-15	\N	131
3894	2	2026-06-10	47	2	2026-06-15	2026-06-15	\N	131
3895	2	2026-06-10	47	3	2026-06-15	2026-06-15	\N	131
3890	2	2026-06-10	47	1	2026-06-15	2026-06-15	\N	132
3891	2	2026-06-10	47	2	2026-06-15	2026-06-15	\N	132
3892	2	2026-06-10	47	3	2026-06-15	2026-06-15	\N	132
5521	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	406
5522	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	408
5523	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	409
5524	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	407
5525	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	298
5526	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	299
5527	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	300
5528	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	301
5529	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	302
5530	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	17
3949	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	305
3950	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	306
3951	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	307
3952	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	308
3953	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	58
3954	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	59
3955	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	60
3956	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	61
3957	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	62
3958	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	63
3959	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	64
3960	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	65
3961	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	66
3962	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	67
3963	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	68
3964	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	69
3965	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	70
3966	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	71
3967	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	72
3968	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	73
3969	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	74
3970	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	75
3971	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	76
3972	4	2026-06-11	41	1	2026-06-15	2026-06-15	\N	77
3877	2	2026-06-10	47	1	2026-06-15	2026-06-15	\N	90
3973	2	2026-06-14	46	2	2026-06-18	2026-06-18	This can be seen in the pictures, the top half  of this tree is not sprouting leaves, however, there is a bud on top. The leaves on the stump or large, kind of like they’ve have had a lot of the energy.  There is a bud at the top.	42
3974	3	2026-06-14	105	1	2026-06-18	2026-06-18	\N	385
3975	3	2026-06-14	105	2	2026-06-18	2026-06-18	\N	385
3976	3	2026-06-14	105	1	2026-06-18	2026-06-18	\N	386
3977	3	2026-06-14	105	2	2026-06-18	2026-06-18	\N	386
3978	3	2026-06-14	105	1	2026-06-18	2026-06-18	\N	387
3979	3	2026-06-14	105	2	2026-06-18	2026-06-18	\N	387
3980	3	2026-06-14	105	1	2026-06-18	2026-06-18	\N	388
3981	3	2026-06-14	105	2	2026-06-18	2026-06-18	\N	388
3982	3	2026-06-14	105	2	2026-06-18	2026-06-18	Mowed a path to all five trees.	389
3983	3	2026-06-17	105	2	2026-06-18	2026-06-18	Mowed a path to all five trees.	393
3984	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	298
3985	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	299
3986	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	300
3987	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	301
3988	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	302
3989	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	17
3990	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	15
3991	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	12
3992	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	16
3993	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	13
3994	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	14
3995	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	20
3996	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	19
3997	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	18
3998	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	22
3999	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	23
4000	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	21
4001	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	29
4002	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	30
4003	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	28
4004	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	38
4005	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	33
4006	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	32
4007	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	36
4008	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	37
4009	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	35
4010	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	41
4011	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	31
4012	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	39
4013	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	40
4014	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	34
4015	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	42
4016	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	43
4017	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	44
4018	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	45
4019	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	46
4020	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	47
4021	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	48
4022	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	49
4023	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	50
4024	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	51
4025	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	52
4026	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	53
4027	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	54
4028	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	55
4029	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	56
4030	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	57
4031	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	303
4032	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	304
4033	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	305
4034	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	306
4035	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	307
4036	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	308
4037	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	58
4038	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	59
4039	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	60
4040	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	61
4041	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	62
4042	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	63
4043	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	64
4044	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	65
4045	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	66
4046	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	67
4047	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	68
4048	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	69
4049	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	70
4050	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	71
4051	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	72
4052	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	73
4053	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	74
4054	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	75
4055	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	76
4056	4	2026-06-15	41	1	2026-06-20	2026-06-20	\N	77
4057	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	298
4058	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	299
4059	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	300
4060	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	301
4061	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	302
4062	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	12
4063	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	13
4064	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	14
4065	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	15
4066	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	16
4067	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	17
4068	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	18
4069	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	19
4070	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	20
4071	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	21
4072	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	22
4073	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	23
4074	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	28
4075	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	29
4076	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	30
4077	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	31
4078	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	32
4079	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	33
4080	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	34
4081	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	35
4082	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	36
4083	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	37
4084	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	38
4085	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	39
4086	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	40
4087	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	41
4088	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	42
4089	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	43
4090	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	44
4091	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	45
4092	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	46
4093	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	47
4094	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	48
4095	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	49
4096	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	50
4097	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	51
4098	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	52
4099	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	53
4100	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	54
4101	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	55
4102	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	56
4103	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	57
4104	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	303
4105	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	304
4106	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	305
4107	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	306
4108	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	307
4109	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	308
4110	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	58
4111	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	59
4112	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	60
4113	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	61
4114	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	62
4115	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	63
4116	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	64
4117	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	65
4118	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	66
4119	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	67
4120	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	68
4121	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	69
4122	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	70
4123	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	71
4124	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	72
4125	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	73
4126	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	74
4127	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	75
4128	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	76
4129	4	2026-06-18	41	1	2026-06-20	2026-06-20	\N	77
5531	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	15
5532	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	12
4145	2	2026-06-23	46	3	2026-06-25	2026-06-25	1 gal water w/ 1 tbsp miracle grow	39
4146	2	2026-06-23	46	3	2026-06-25	2026-06-25	Half gallon with 1 Tb miracle grow	37
4147	2	2026-06-23	46	3	2026-06-25	2026-06-25	Half gallon with 1 Tb miracle grow   Main stem dead but new sprout coming up	28
4148	2	2026-06-23	46	3	2026-06-25	2026-06-25	Top of main stem, dead, bottom, branching, alive    Half gallon with 1 Tb miracle grow	29
4149	2	2026-06-23	46	2	2026-06-25	2026-06-25	\N	29
4150	2	2026-06-23	46	3	2026-06-25	2026-06-25	\N	36
4151	2	2026-06-23	46	3	2026-06-25	2026-06-25	Half gallon with 1 Tb miracle grow	41
4152	2	2026-06-23	46	3	2026-06-25	2026-06-25	Half gallon with 1 Tb miracle grow	38
4153	2	2026-06-23	46	3	2026-06-25	2026-06-25	\N	33
4154	2	2026-06-23	46	2	2026-06-25	2026-06-25	Main stem dead. Fertilized with 1 TB miracle gro in half gallon water	30
4155	2	2026-06-23	46	3	2026-06-25	2026-06-25	Main stem dead. Fertilized with 1 TB miracle gro in half gallon water	30
4156	2	2026-06-23	46	2	2026-06-25	2026-06-25	Fertilized with 1 TB miracle gro in half gallon water	35
4157	2	2026-06-23	46	3	2026-06-25	2026-06-25	Fertilized with 1 TB miracle gro in half gallon water	35
4158	2	2026-06-23	46	3	2026-06-25	2026-06-25	Fertilized with 1 TB miracle gro in half gallon water	32
4159	2	2026-06-23	46	3	2026-06-25	2026-06-25	Fertilized with 1 TB miracle gro in half gallon water	34
4160	1	2026-06-24	46	3	2026-06-25	2026-06-25	Fertilized with .5 TB miracle gro in half gallon water	42
4161	1	2026-06-24	46	3	2026-06-25	2026-06-25	Fertilized with .5 TB miracle gro in half gallon water	43
4162	1	2026-06-24	46	3	2026-06-25	2026-06-25	Fertilized with .5 TB miracle gro in half gallon water	44
4132	1	2026-06-05	111	1	2026-06-25	2026-08-31	\N	342
4133	1	2026-06-05	111	1	2026-06-25	2026-08-31	\N	341
4134	1	2026-06-05	111	1	2026-06-25	2026-08-31	\N	343
4142	1	2026-06-16	111	1	2026-06-25	2026-08-31	\N	342
5533	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	16
4137	1	2026-06-09	111	1	2026-06-25	2026-08-31	\N	342
4139	1	2026-06-09	111	1	2026-06-25	2026-08-31	\N	343
4135	1	2026-06-09	111	1	2026-06-25	2026-08-31	\N	339
4138	1	2026-06-09	111	1	2026-06-25	2026-08-31	\N	341
4141	1	2026-06-16	111	1	2026-06-25	2026-08-31	\N	340
4143	1	2026-06-16	111	1	2026-06-25	2026-08-31	\N	341
4140	1	2026-06-16	111	1	2026-06-25	2026-08-31	\N	339
4136	1	2026-06-09	111	1	2026-06-25	2026-08-31	\N	340
4131	1	2026-06-05	111	1	2026-06-25	2026-08-31	\N	340
5534	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	14
5535	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	13
5536	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	20
5537	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	19
5538	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	18
5539	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	22
5540	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	23
5541	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	21
4163	1	2026-06-24	46	3	2026-06-25	2026-06-25	Fertilized with .5 TB miracle gro in half gallon water	45
4164	1	2026-06-24	46	3	2026-06-25	2026-06-25	Fertilized with .5 TB miracle gro in half gallon water	46
4165	1	2026-06-24	46	3	2026-06-25	2026-06-25	Fertilized with .5 TB miracle gro in half gallon water	47
4166	1	2026-06-24	46	3	2026-06-25	2026-06-25	Fertilized with .5 TB miracle gro in half gallon water	48
5542	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	28
4167	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	298
4168	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	299
4169	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	300
4170	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	301
4171	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	302
4172	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	12
4173	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	13
4174	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	14
4175	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	15
4176	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	16
4177	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	17
4178	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	18
4179	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	19
4180	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	20
4181	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	21
4182	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	22
4183	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	23
4184	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	28
4185	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	29
4186	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	30
4187	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	31
4188	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	32
4189	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	33
4190	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	34
4191	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	35
4192	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	36
4193	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	37
4194	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	38
4195	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	39
4196	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	40
4197	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	41
4198	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	42
4199	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	43
4200	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	44
4201	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	45
4202	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	46
4203	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	47
4204	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	48
4205	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	49
4206	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	50
4207	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	51
4208	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	52
4209	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	53
4210	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	54
4211	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	55
4212	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	56
4213	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	57
4214	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	303
4215	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	304
4216	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	305
4217	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	306
4218	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	307
4219	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	308
4220	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	58
4221	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	59
4222	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	60
4223	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	61
4224	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	62
4225	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	63
4226	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	64
4227	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	65
4228	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	66
4229	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	67
4230	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	68
4231	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	69
4232	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	70
4233	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	71
4234	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	72
4235	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	73
4236	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	74
4237	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	75
4238	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	76
4239	4	2026-06-23	41	1	2026-06-25	2026-06-25	\N	77
4240	2	2026-06-25	47	2	2026-06-26	2026-06-26	Seedling died back over winter but stump sprouted.Stake ontube snapped and will need maintenance when we can get road access.	103
4241	2	2026-06-25	47	2	2026-06-26	2026-06-26	Top of seedling snapped when weeding.It will likely survive but be set back.	102
4242	2	2026-06-25	47	2	2026-06-26	2026-06-26	Healthy seedling	106
4243	3	2026-06-25	47	1	2026-06-26	2026-06-26	Replaces dead 005	402
4244	3	2026-06-25	47	3	2026-06-26	2026-06-26	Replaces dead 005	402
4245	3	2026-06-25	47	1	2026-06-26	2026-06-26	New tree - not a replacement	403
4246	3	2026-06-25	47	3	2026-06-26	2026-06-26	New tree - not a replacement	403
4247	3	2026-06-25	47	1	2026-06-26	2026-06-26	New tree	404
4248	3	2026-06-25	47	3	2026-06-26	2026-06-26	New tree	404
4254	2	2026-06-26	47	1	2026-06-28	2026-06-28	Original seedling died back and stump sprouted. New sprout growing vigorously.	133
4255	2	2026-06-26	47	2	2026-06-28	2026-06-28	Original seedling died back and stump sprouted. New sprout growing vigorously.	133
4256	2	2026-06-26	47	3	2026-06-28	2026-06-28	Original seedling died back and stump sprouted. New sprout growing vigorously.	133
4257	2	2026-06-26	47	1	2026-06-28	2026-06-28	Original seedling died back. Now multiple small stump sprouts.	134
4258	2	2026-06-26	47	2	2026-06-28	2026-06-28	Original seedling died back. Now multiple small stump sprouts.	134
4259	2	2026-06-26	47	3	2026-06-28	2026-06-28	Original seedling died back. Now multiple small stump sprouts.	134
4260	3	2026-06-26	47	1	2026-06-28	2026-06-28	007 replaces 003	414
4261	3	2026-06-26	47	3	2026-06-28	2026-06-28	007 replaces 003	414
4471	2	2026-07-11	41	1	2026-07-20	2026-07-20	\N	411
4144	1	2026-06-16	111	1	2026-06-25	2026-08-31	\N	343
4253	1	2026-06-26	111	1	2026-06-28	2026-08-31	\N	343
4251	1	2026-06-26	111	1	2026-06-28	2026-08-31	\N	342
4250	1	2026-06-26	111	1	2026-06-28	2026-08-31	\N	340
4249	1	2026-06-26	111	1	2026-06-28	2026-08-31	\N	339
4252	1	2026-06-26	111	1	2026-06-28	2026-08-31	\N	341
5543	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	29
5544	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	30
5545	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	31
5546	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	32
4262	2	2026-06-26	47	1	2026-06-28	2026-06-28	Original seedling growing well	136
4263	2	2026-06-26	47	3	2026-06-28	2026-06-28	Original seedling growing well	136
4264	2	2026-06-26	47	1	2026-06-28	2026-06-28	Original seedling growing vigorously	137
4265	2	2026-06-26	47	3	2026-06-28	2026-06-28	Original seedling growing vigorously	137
4266	2	2026-06-26	47	1	2026-06-28	2026-06-28	Original seedling growing well	138
4267	2	2026-06-26	47	3	2026-06-28	2026-06-28	Original seedling growing well	138
4268	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	413
4269	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	409
4270	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	408
4271	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	406
4272	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	407
4273	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	405
4274	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	298
4275	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	299
4276	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	300
4277	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	301
4278	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	302
4279	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	12
4280	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	13
4281	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	14
4282	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	15
4283	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	16
4284	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	17
4285	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	18
4286	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	19
4287	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	20
4288	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	21
4289	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	22
4290	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	23
4291	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	28
4292	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	29
4293	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	30
4294	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	31
4295	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	32
4296	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	33
4297	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	34
4298	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	35
4299	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	36
4300	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	37
4301	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	38
4302	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	39
4303	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	40
4304	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	41
4305	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	42
4306	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	43
4307	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	44
4308	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	45
4309	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	46
4310	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	47
4311	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	48
4312	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	49
4313	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	50
4314	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	51
4315	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	52
4316	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	53
4317	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	54
4318	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	55
4319	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	56
4320	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	57
4321	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	410
4322	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	411
4323	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	412
4324	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	303
4325	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	304
4326	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	305
4327	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	306
4328	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	307
4329	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	308
4330	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	58
4331	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	59
4332	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	60
4333	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	61
4334	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	62
4335	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	63
4336	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	64
4337	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	65
4338	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	66
4339	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	67
4340	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	68
4341	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	69
4342	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	70
4343	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	71
4344	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	72
4345	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	73
4346	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	74
4347	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	75
4348	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	76
4349	4	2026-06-26	41	1	2026-06-28	2026-06-28	\N	77
5547	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	33
5548	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	34
5549	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	35
5550	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	36
5551	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	37
5552	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	38
5553	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	39
5554	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	40
5555	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	41
5556	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	42
5557	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	43
5558	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	44
5559	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	45
5560	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	46
5561	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	47
5562	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	48
5563	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	49
5564	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	50
5565	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	51
5566	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	52
5567	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	53
5568	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	54
5569	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	55
5570	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	56
5571	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	57
5572	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	410
5573	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	411
5574	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	412
5575	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	413
5576	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	303
5577	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	304
5578	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	305
5579	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	306
5580	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	307
5581	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	308
5582	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	58
5583	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	59
4398	2	2026-07-01	46	3	2026-07-11	2026-07-11	Fertilized with 1 TB miracle gro in half gallon water	14
4399	2	2026-07-01	46	1	2026-07-11	2026-07-11	\N	17
4400	2	2026-07-01	46	3	2026-07-11	2026-07-11	\N	17
4401	2	2026-07-01	41	1	2026-07-11	2026-07-11	\N	13
4402	2	2026-07-01	41	3	2026-07-11	2026-07-11	\N	13
4403	2	2026-07-01	41	1	2026-07-11	2026-07-11	\N	12
4404	2	2026-07-01	41	3	2026-07-11	2026-07-11	\N	12
4405	2	2026-07-01	41	1	2026-07-11	2026-07-11	This tree was looking nearly dead last summer but had made a comeback and is looking healthy	16
4406	2	2026-07-01	41	3	2026-07-11	2026-07-11	This tree was looking nearly dead last summer but had made a comeback and is looking healthy	16
4407	2	2026-07-01	41	3	2026-07-11	2026-07-11	Fertilizer 1tbsp miracle grow per 0.5 gal	15
4408	2	2026-07-01	41	1	2026-07-11	2026-07-11	\N	15
4409	1	2026-07-03	80	1	2026-07-11	2026-07-11	\N	356
4410	1	2026-07-03	80	1	2026-07-11	2026-07-11	\N	357
4411	1	2026-07-03	80	1	2026-07-11	2026-07-11	\N	358
4412	1	2026-07-03	80	1	2026-07-11	2026-07-11	\N	359
4413	1	2026-07-03	80	1	2026-07-11	2026-07-11	\N	360
4414	1	2026-07-03	80	1	2026-07-11	2026-07-11	\N	361
4415	1	2026-07-03	80	2	2026-07-11	2026-07-11	\N	356
4416	1	2026-07-03	80	2	2026-07-11	2026-07-11	\N	357
4417	1	2026-07-03	80	2	2026-07-11	2026-07-11	\N	358
4418	1	2026-07-03	80	2	2026-07-11	2026-07-11	\N	359
4419	1	2026-07-03	80	2	2026-07-11	2026-07-11	\N	360
4420	1	2026-07-03	80	2	2026-07-11	2026-07-11	\N	361
4421	1	2026-07-05	46	3	2026-07-11	2026-07-11	Fertilized with 1 TB miracle gro in half gallon water	18
4422	1	2026-07-05	46	3	2026-07-11	2026-07-11	Fertilized with 1 TB miracle gro in half gallon water	19
4423	1	2026-07-05	46	3	2026-07-11	2026-07-11	Fertilized with 1 TB miracle gro in half gallon water	20
4444	1	2026-07-06	46	3	2026-07-11	2026-07-11	Fertilized with .5 TB miracle gro in half gallon water.  With recent previous fertilization , which has been recorded, total of 1TB has been applied.	42
4445	1	2026-07-06	46	3	2026-07-11	2026-07-11	Fertilized with .5 TB miracle gro in half gallon water.  With recent previous fertilization , which has been recorded, total of 1TB has been applied.	43
4446	1	2026-07-06	46	3	2026-07-11	2026-07-11	Fertilized with .5 TB miracle gro in half gallon water.  With recent previous fertilization , which has been recorded, total of 1TB has been applied.	44
4447	1	2026-07-06	46	3	2026-07-11	2026-07-11	Fertilized with .5 TB miracle gro in half gallon water.  With recent previous fertilization , which has been recorded, total of 1TB has been applied.	45
4448	1	2026-07-06	46	3	2026-07-11	2026-07-11	Fertilized with .5 TB miracle gro in half gallon water.  With recent previous fertilization , which has been recorded, total of 1TB has been applied.	46
4449	1	2026-07-06	46	3	2026-07-11	2026-07-11	Fertilized with .5 TB miracle gro in half gallon water.  With recent previous fertilization , which has been recorded, total of 1TB has been applied.	47
4450	1	2026-07-06	46	3	2026-07-11	2026-07-11	Fertilized with .5 TB miracle gro in half gallon water.  With recent previous fertilization , which has been recorded, total of 1TB has been applied.	48
4451	1	2026-07-08	80	1	2026-07-11	2026-07-11	\N	356
4452	1	2026-07-08	80	1	2026-07-11	2026-07-11	\N	357
4453	1	2026-07-08	80	1	2026-07-11	2026-07-11	\N	358
4454	1	2026-07-08	80	1	2026-07-11	2026-07-11	\N	359
4455	1	2026-07-08	80	1	2026-07-11	2026-07-11	\N	360
4456	1	2026-07-08	80	1	2026-07-11	2026-07-11	\N	361
4457	1	2026-07-08	80	2	2026-07-11	2026-07-11	\N	356
4458	1	2026-07-08	80	2	2026-07-11	2026-07-11	\N	357
4459	1	2026-07-08	80	2	2026-07-11	2026-07-11	\N	358
4460	1	2026-07-08	80	2	2026-07-11	2026-07-11	\N	359
4461	1	2026-07-08	80	2	2026-07-11	2026-07-11	\N	360
4462	1	2026-07-08	80	2	2026-07-11	2026-07-11	\N	361
4432	1	2026-07-01	111	1	2026-07-11	2026-08-31	\N	342
4433	1	2026-07-01	111	1	2026-07-11	2026-08-31	\N	343
4438	1	2026-07-02	111	1	2026-07-11	2026-08-31	\N	343
4430	1	2026-07-01	111	1	2026-07-11	2026-08-31	\N	340
4431	1	2026-07-01	111	1	2026-07-11	2026-08-31	\N	341
4442	1	2026-07-06	111	1	2026-07-11	2026-08-31	\N	342
4437	1	2026-07-02	111	1	2026-07-11	2026-08-31	\N	342
4436	1	2026-07-02	111	1	2026-07-11	2026-08-31	\N	341
4435	1	2026-07-02	111	1	2026-07-11	2026-08-31	\N	340
4434	1	2026-07-02	111	1	2026-07-11	2026-08-31	\N	339
5584	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	60
4427	1	2026-06-29	111	1	2026-07-11	2026-08-31	\N	342
4424	1	2026-06-29	111	1	2026-07-11	2026-08-31	\N	339
5585	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	61
5586	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	62
4463	1	2026-07-02	58	1	2026-07-20	2026-07-20	001 has 4 stems. The main stem's 5 leaves are dead. Two other stems have no leaves.The fourth stem has 4 living leaves.	22
4464	1	2026-07-02	58	1	2026-07-20	2026-07-20	001 has 4 stems. The main stem's 5 leaves are dead. Two other stems have no leaves.The fourth stem has 4 living leaves.	23
4465	1	2026-07-02	58	1	2026-07-20	2026-07-20	001 has 4 stems. The main stem's 5 leaves are dead. Two other stems have no leaves.The fourth stem has 4 living leaves.	21
4466	2	2026-07-11	41	1	2026-07-20	2026-07-20	1Tbsp per half gallon water	53
4467	2	2026-07-11	41	3	2026-07-20	2026-07-20	1Tbsp per half gallon water	53
4468	2	2026-07-11	41	1	2026-07-20	2026-07-20	Fertilizer 1tbsp miracle grow per 0.5 gal	52
4469	2	2026-07-11	41	3	2026-07-20	2026-07-20	Fertilizer 1tbsp miracle grow per 0.5 gal	52
4470	2	2026-07-11	41	1	2026-07-20	2026-07-20	\N	410
4429	1	2026-07-01	111	1	2026-07-11	2026-08-31	\N	339
4441	1	2026-07-06	111	1	2026-07-11	2026-08-31	\N	341
4439	1	2026-07-06	111	1	2026-07-11	2026-08-31	\N	339
4440	1	2026-07-06	111	1	2026-07-11	2026-08-31	\N	340
4443	1	2026-07-06	111	1	2026-07-11	2026-08-31	\N	343
4428	1	2026-06-29	111	1	2026-07-11	2026-08-31	\N	343
4426	1	2026-06-29	111	1	2026-07-11	2026-08-31	\N	341
4425	1	2026-06-29	111	1	2026-07-11	2026-08-31	\N	340
5587	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	63
5588	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	64
5589	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	65
5590	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	66
5591	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	67
5592	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	68
4472	2	2026-07-11	41	1	2026-07-20	2026-07-20	\N	412
4473	2	2026-07-11	41	1	2026-07-20	2026-07-20	\N	413
4474	2	2026-07-11	41	1	2026-07-20	2026-07-20	\N	51
4475	2	2026-07-11	41	1	2026-07-20	2026-07-20	\N	50
4476	2	2026-07-11	41	1	2026-07-20	2026-07-20	\N	49
4477	2	2026-07-11	41	1	2026-07-20	2026-07-20	\N	54
4478	2	2026-07-11	41	1	2026-07-20	2026-07-20	\N	55
4479	2	2026-07-11	41	1	2026-07-20	2026-07-20	\N	56
4480	2	2026-07-11	41	1	2026-07-20	2026-07-20	\N	57
4481	1	2026-07-11	80	1	2026-07-20	2026-07-20	\N	356
4482	1	2026-07-11	80	1	2026-07-20	2026-07-20	\N	357
4483	1	2026-07-11	80	1	2026-07-20	2026-07-20	\N	358
4484	1	2026-07-11	80	1	2026-07-20	2026-07-20	\N	359
4485	1	2026-07-11	80	1	2026-07-20	2026-07-20	\N	360
4486	1	2026-07-11	80	1	2026-07-20	2026-07-20	\N	361
4487	1	2026-07-11	46	1	2026-07-20	2026-07-20	1 g each.   Happy trees.	12
4488	1	2026-07-11	46	1	2026-07-20	2026-07-20	1 g each.   Happy trees.	13
4489	1	2026-07-11	46	1	2026-07-20	2026-07-20	1 g each.   Happy trees.	14
4490	1	2026-07-11	46	1	2026-07-20	2026-07-20	1 g each.   Happy trees.	15
4491	1	2026-07-11	46	1	2026-07-20	2026-07-20	1 g each.   Happy trees.	16
4492	1	2026-07-11	46	1	2026-07-20	2026-07-20	1 g each.   Happy trees.	17
4493	1	2026-07-12	58	1	2026-07-20	2026-07-20	\N	21
4494	1	2026-07-12	58	1	2026-07-20	2026-07-20	\N	22
4495	1	2026-07-12	58	1	2026-07-20	2026-07-20	\N	23
4496	1	2026-07-12	46	1	2026-07-20	2026-07-20	.5 g to 1 g per tree depending on dampness of soil	28
4497	1	2026-07-12	46	1	2026-07-20	2026-07-20	.5 g to 1 g per tree depending on dampness of soil	29
4498	1	2026-07-12	46	1	2026-07-20	2026-07-20	.5 g to 1 g per tree depending on dampness of soil	30
4499	1	2026-07-12	46	1	2026-07-20	2026-07-20	.5 g to 1 g per tree depending on dampness of soil	31
4500	1	2026-07-12	46	1	2026-07-20	2026-07-20	.5 g to 1 g per tree depending on dampness of soil	32
4501	1	2026-07-12	46	1	2026-07-20	2026-07-20	.5 g to 1 g per tree depending on dampness of soil	33
4502	1	2026-07-12	46	1	2026-07-20	2026-07-20	.5 g to 1 g per tree depending on dampness of soil	34
4503	1	2026-07-12	46	1	2026-07-20	2026-07-20	.5 g to 1 g per tree depending on dampness of soil	35
4504	1	2026-07-12	46	1	2026-07-20	2026-07-20	.5 g to 1 g per tree depending on dampness of soil	36
4505	1	2026-07-12	46	1	2026-07-20	2026-07-20	.5 g to 1 g per tree depending on dampness of soil	37
4506	1	2026-07-12	46	1	2026-07-20	2026-07-20	.5 g to 1 g per tree depending on dampness of soil	38
4507	1	2026-07-12	46	1	2026-07-20	2026-07-20	.5 g to 1 g per tree depending on dampness of soil	39
4508	1	2026-07-12	46	1	2026-07-20	2026-07-20	.5 g to 1 g per tree depending on dampness of soil	40
4509	1	2026-07-12	46	1	2026-07-20	2026-07-20	.5 g to 1 g per tree depending on dampness of soil	41
4510	2	2026-07-13	41	1	2026-07-20	2026-07-20	\N	65
4511	2	2026-07-13	41	1	2026-07-20	2026-07-20	\N	71
4512	2	2026-07-13	46	1	2026-07-20	2026-07-20	1 gal water	64
4513	2	2026-07-13	41	1	2026-07-20	2026-07-20	\N	60
4514	2	2026-07-13	41	1	2026-07-20	2026-07-20	\N	61
4515	2	2026-07-13	46	1	2026-07-20	2026-07-20	1 g water	68
4516	2	2026-07-13	41	1	2026-07-20	2026-07-20	\N	58
4517	2	2026-07-13	46	1	2026-07-20	2026-07-20	Jolly green giant	63
4518	2	2026-07-13	41	1	2026-07-20	2026-07-20	\N	59
4519	2	2026-07-13	46	1	2026-07-20	2026-07-20	1 g water	69
4520	2	2026-07-13	41	1	2026-07-20	2026-07-20	\N	72
4521	2	2026-07-13	41	1	2026-07-20	2026-07-20	\N	73
4522	2	2026-07-13	46	1	2026-07-20	2026-07-20	\N	70
4523	2	2026-07-13	41	1	2026-07-20	2026-07-20	\N	75
4524	2	2026-07-13	46	1	2026-07-20	2026-07-20	1 g water	66
4525	2	2026-07-13	41	1	2026-07-20	2026-07-20	\N	77
4526	2	2026-07-13	46	1	2026-07-20	2026-07-20	1 g water	74
4527	2	2026-07-13	41	1	2026-07-20	2026-07-20	\N	67
4528	2	2026-07-13	46	1	2026-07-20	2026-07-20	1 g water	76
4529	2	2026-07-13	41	1	2026-07-20	2026-07-20	\N	62
5593	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	69
4535	1	2026-07-20	58	1	2026-07-22	2026-07-22	Hebron Station School's Summer Daycare program-Depot-students and staff watered the chestnut trees this morning	22
4536	1	2026-07-20	58	1	2026-07-22	2026-07-22	Hebron Station School's Summer Daycare program-Depot-students and staff watered the chestnut trees this morning	23
4537	1	2026-07-20	58	1	2026-07-22	2026-07-22	Hebron Station School's Summer Daycare program-Depot-students and staff watered the chestnut trees this morning	21
4543	1	2026-07-17	111	1	2026-07-22	2026-08-31	\N	339
4540	1	2026-07-13	111	1	2026-07-22	2026-08-31	\N	342
4541	1	2026-07-13	111	1	2026-07-22	2026-08-31	\N	341
4542	1	2026-07-13	111	1	2026-07-22	2026-08-31	\N	343
4538	1	2026-07-13	111	1	2026-07-22	2026-08-31	\N	339
4544	1	2026-07-17	111	1	2026-07-22	2026-08-31	\N	340
4545	1	2026-07-17	111	1	2026-07-22	2026-08-31	\N	342
4546	1	2026-07-17	111	1	2026-07-22	2026-08-31	\N	341
4547	1	2026-07-17	111	1	2026-07-22	2026-08-31	\N	343
5594	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	70
4532	1	2026-07-11	111	1	2026-07-20	2026-08-31	\N	341
4534	1	2026-07-11	111	1	2026-07-20	2026-08-31	\N	343
4533	1	2026-07-11	111	1	2026-07-20	2026-08-31	\N	342
4539	1	2026-07-13	111	1	2026-07-22	2026-08-31	\N	340
4530	1	2026-07-11	111	1	2026-07-20	2026-08-31	\N	339
5595	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	71
4550	1	2026-07-07	53	1	2026-07-26	2026-07-26	Measurement taken to last healthy node.    Tree has been cramped in the tube so it is contoured.	18
5596	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	72
5597	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	73
5598	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	74
5599	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	75
4663	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	76
4664	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	77
4548	1	2026-07-07	53	1	2026-07-26	2026-08-03	Tree was crowded in tube. Resulted in contoured, gnarled branches.	20
4741	1	2026-08-06	80	1	2026-08-07	2026-08-07	\N	357
4742	1	2026-08-06	80	1	2026-08-07	2026-08-07	\N	358
4743	1	2026-08-06	80	2	2026-08-07	2026-08-07	\N	356
4744	1	2026-08-06	80	2	2026-08-07	2026-08-07	\N	357
4745	1	2026-08-06	80	2	2026-08-07	2026-08-07	\N	358
4746	1	2026-08-06	80	2	2026-08-07	2026-08-07	\N	359
4747	1	2026-08-06	80	2	2026-08-07	2026-08-07	\N	360
4748	1	2026-08-06	80	2	2026-08-07	2026-08-07	\N	361
4749	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	409
4750	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	408
5600	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	76
5601	4	2026-09-28	41	1	2026-09-29	2026-09-29	\N	77
4555	1	2026-07-07	53	1	2026-07-26	2026-07-26	Healthy. Growing relatively straight.	19
4557	3	2026-07-17	37	2	2026-07-26	2026-07-26	\N	420
4558	3	2026-07-17	37	3	2026-07-26	2026-07-26	\N	420
4562	1	2026-07-25	80	1	2026-07-26	2026-07-26	\N	356
4563	1	2026-07-25	80	1	2026-07-26	2026-07-26	\N	357
4564	1	2026-07-25	80	1	2026-07-26	2026-07-26	\N	358
4565	1	2026-07-25	80	1	2026-07-26	2026-07-26	\N	359
4566	1	2026-07-25	80	1	2026-07-26	2026-07-26	\N	360
4567	1	2026-07-25	80	1	2026-07-26	2026-07-26	\N	361
4568	1	2026-07-25	80	2	2026-07-26	2026-07-26	\N	356
4569	1	2026-07-25	80	2	2026-07-26	2026-07-26	\N	357
4570	1	2026-07-25	80	2	2026-07-26	2026-07-26	\N	358
4571	1	2026-07-25	80	2	2026-07-26	2026-07-26	\N	359
4572	1	2026-07-25	80	2	2026-07-26	2026-07-26	\N	360
4573	1	2026-07-25	80	2	2026-07-26	2026-07-26	\N	361
4574	1	2026-07-25	46	1	2026-07-26	2026-07-26	.5g of water for each tree	12
4575	1	2026-07-25	46	1	2026-07-26	2026-07-26	.5g of water for each tree	13
4576	1	2026-07-25	46	1	2026-07-26	2026-07-26	.5g of water for each tree	14
4577	1	2026-07-25	46	1	2026-07-26	2026-07-26	.5g of water for each tree	15
4578	1	2026-07-25	46	1	2026-07-26	2026-07-26	.5g of water for each tree	16
4579	1	2026-07-25	46	1	2026-07-26	2026-07-26	.5g of water for each tree	17
4559	1	2026-07-20	58	1	2026-07-26	2026-07-26	These trees were watered 7/20/26 and 7/21/26.	249
4560	1	2026-07-20	58	1	2026-07-26	2026-07-26	These trees were watered 7/20/26 and 7/21/26.	250
4561	1	2026-07-20	58	1	2026-07-26	2026-07-26	These trees were watered 7/20/26 and 7/21/26.	251
4580	1	2026-07-21	58	1	2026-07-26	2026-07-26	These trees were watered 7/20/26 and 7/21/26.	249
4581	1	2026-07-21	58	1	2026-07-26	2026-07-26	These trees were watered 7/20/26 and 7/21/26.	250
4582	1	2026-07-21	58	1	2026-07-26	2026-07-26	These trees were watered 7/20/26 and 7/21/26.	251
4583	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	409
4584	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	408
4585	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	406
4586	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	407
4587	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	405
4588	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	298
4589	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	299
4590	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	300
4591	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	301
4592	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	302
4593	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	12
4594	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	13
4595	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	14
4596	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	15
4597	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	16
4598	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	17
4599	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	18
4600	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	19
4601	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	20
4602	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	21
4603	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	22
4604	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	23
4605	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	28
4606	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	29
4607	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	30
4608	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	31
4609	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	32
4610	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	33
4611	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	34
4612	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	35
4613	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	36
4614	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	37
4615	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	38
4616	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	39
4617	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	40
4618	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	41
4619	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	42
4620	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	43
4621	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	44
4622	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	45
4623	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	46
4624	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	47
4625	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	48
4626	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	49
4627	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	50
4628	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	51
4629	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	52
4630	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	53
4631	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	54
4632	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	55
4633	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	56
4634	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	57
4635	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	410
4636	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	411
4637	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	412
4638	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	413
4639	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	303
4640	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	304
4641	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	305
4642	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	306
4643	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	307
4644	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	308
4645	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	58
4646	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	59
4647	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	60
4648	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	61
4649	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	62
4650	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	63
4651	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	64
4652	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	65
4653	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	66
4654	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	67
4655	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	68
4656	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	69
4657	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	70
4658	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	71
4659	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	72
4660	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	73
4661	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	74
4662	4	2026-07-22	41	1	2026-07-26	2026-07-26	\N	75
4735	1	2026-08-06	58	1	2026-08-07	2026-08-07	\N	251
4736	1	2026-08-06	58	1	2026-08-07	2026-08-07	\N	249
4737	1	2026-08-06	80	1	2026-08-07	2026-08-07	\N	361
4738	1	2026-08-06	80	1	2026-08-07	2026-08-07	\N	359
4739	1	2026-08-06	80	1	2026-08-07	2026-08-07	\N	360
4740	1	2026-08-06	80	1	2026-08-07	2026-08-07	\N	356
4671	1	2026-07-26	46	1	2026-08-03	2026-08-03	.5 g of water	43
4672	1	2026-07-26	46	1	2026-08-03	2026-08-03	.5 g of water	47
4673	1	2026-07-26	46	1	2026-08-03	2026-08-03	.5 g of water	45
4674	1	2026-07-26	46	1	2026-08-03	2026-08-03	.5 g of water	44
4675	1	2026-07-26	46	1	2026-08-03	2026-08-03	.5 g of water	48
4676	1	2026-07-26	46	1	2026-08-03	2026-08-03	.5 g of water	46
4677	1	2026-07-26	46	1	2026-08-03	2026-08-03	.5 g of water	42
4683	1	2026-07-27	58	1	2026-08-03	2026-08-03	July 26, 2026 Chestnut 003's protective cage had fallen over. I did a temporary fix and plan to go back next week to make another protective barrier.	22
4684	1	2026-07-27	58	1	2026-08-03	2026-08-03	July 26, 2026 Chestnut 003's protective cage had fallen over. I did a temporary fix and plan to go back next week to make another protective barrier.	23
4685	1	2026-07-27	58	1	2026-08-03	2026-08-03	July 26, 2026 Chestnut 003's protective cage had fallen over. I did a temporary fix and plan to go back next week to make another protective barrier.	21
4686	1	2026-07-27	58	1	2026-08-03	2026-08-03	July 26,2026 the third tree which is enclosed in a short collar looks as if its leaves are smaller; not growing and developing.	250
4687	1	2026-07-27	58	1	2026-08-03	2026-08-03	July 26,2026 the third tree which is enclosed in a short collar looks as if its leaves are smaller; not growing and developing.	251
4688	1	2026-07-27	58	1	2026-08-03	2026-08-03	July 26,2026 the third tree which is enclosed in a short collar looks as if its leaves are smaller; not growing and developing.	249
4689	1	2026-07-28	58	1	2026-08-03	2026-08-03	\N	249
4690	1	2026-07-28	58	1	2026-08-03	2026-08-03	\N	250
4691	1	2026-07-28	58	1	2026-08-03	2026-08-03	\N	251
5602	1	2026-09-16	111	1	2026-09-30	2026-09-30	\N	339
5603	1	2026-09-16	111	1	2026-09-30	2026-09-30	\N	340
5604	1	2026-09-16	111	1	2026-09-30	2026-09-30	\N	341
4697	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	58
4698	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	59
4699	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	60
4700	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	61
4701	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	62
4702	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	63
4703	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	64
4704	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	65
4705	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	66
4706	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	67
4707	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	68
4708	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	69
4709	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	70
4710	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	71
4711	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	72
4712	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	73
4713	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	74
4714	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	75
4715	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	76
4716	1	2026-07-30	41	1	2026-08-03	2026-08-03	\N	77
4722	1	2026-08-02	58	1	2026-08-03	2026-08-03	\N	249
4723	1	2026-08-02	58	1	2026-08-03	2026-08-03	\N	250
4724	1	2026-08-02	58	1	2026-08-03	2026-08-03	\N	251
4679	1	2026-07-24	111	1	2026-08-03	2026-08-31	\N	340
4682	1	2026-07-24	111	1	2026-08-03	2026-08-31	\N	343
4681	1	2026-07-24	111	1	2026-08-03	2026-08-31	\N	341
4680	1	2026-07-24	111	1	2026-08-03	2026-08-31	\N	342
4678	1	2026-07-24	111	1	2026-08-03	2026-08-31	\N	339
5605	1	2026-09-16	111	1	2026-09-30	2026-09-30	\N	342
5606	1	2026-09-16	111	1	2026-09-30	2026-09-30	\N	343
4725	1	2026-08-02	58	1	2026-08-07	2026-08-07	001's leaves have all turned brown. All three trees' supports/deer mesh were strengthened.	22
4726	1	2026-08-02	58	1	2026-08-07	2026-08-07	001's leaves have all turned brown. All three trees' supports/deer mesh were strengthened.	23
4727	1	2026-08-02	58	1	2026-08-07	2026-08-07	001's leaves have all turned brown. All three trees' supports/deer mesh were strengthened.	21
4728	1	2026-08-02	58	2	2026-08-07	2026-08-07	001's leaves have all turned brown. All three trees' supports/deer mesh were strengthened.	22
4729	1	2026-08-02	58	2	2026-08-07	2026-08-07	001's leaves have all turned brown. All three trees' supports/deer mesh were strengthened.	23
4730	1	2026-08-02	58	2	2026-08-07	2026-08-07	001's leaves have all turned brown. All three trees' supports/deer mesh were strengthened.	21
4731	1	2026-08-05	58	1	2026-08-07	2026-08-07	\N	250
4732	1	2026-08-05	58	1	2026-08-07	2026-08-07	\N	251
4733	1	2026-08-05	58	1	2026-08-07	2026-08-07	\N	249
4734	1	2026-08-06	58	1	2026-08-07	2026-08-07	\N	250
4718	1	2026-07-27	111	1	2026-08-03	2026-08-31	\N	340
4719	1	2026-07-27	111	1	2026-08-03	2026-08-31	\N	341
4720	1	2026-07-27	111	1	2026-08-03	2026-08-31	\N	342
4721	1	2026-07-27	111	1	2026-08-03	2026-08-31	\N	343
4717	1	2026-07-27	111	1	2026-08-03	2026-08-31	\N	339
6375	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	408
6376	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	409
6377	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	407
6378	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	298
6379	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	299
6381	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	301
6382	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	302
6383	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	17
6384	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	15
6385	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	12
6386	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	16
6387	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	14
6388	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	13
6389	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	20
6390	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	19
6391	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	18
6392	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	22
6393	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	23
6394	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	21
6395	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	28
6396	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	29
6398	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	31
6399	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	32
6400	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	33
6401	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	34
6402	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	35
6403	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	36
6404	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	37
6405	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	38
6406	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	39
6407	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	40
4751	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	406
4752	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	407
4753	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	405
4754	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	298
4755	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	299
4756	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	300
4757	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	301
4758	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	302
4759	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	12
4760	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	13
4761	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	14
4762	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	15
4763	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	16
4764	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	17
4765	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	18
4766	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	19
4767	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	20
4768	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	21
4769	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	22
4770	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	23
4771	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	28
4772	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	29
4773	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	30
4774	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	31
4775	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	32
4776	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	33
4777	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	34
4778	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	35
4779	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	36
4780	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	37
4781	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	38
4782	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	39
4783	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	40
4784	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	41
4785	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	42
4786	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	43
4787	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	44
4788	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	45
4789	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	46
4790	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	47
4791	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	48
4792	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	49
4793	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	50
4794	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	51
4795	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	52
4796	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	53
4797	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	54
4798	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	55
4799	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	56
4800	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	57
4801	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	410
4802	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	411
4803	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	412
4804	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	413
4805	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	303
4806	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	304
4807	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	305
4808	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	306
4809	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	307
4810	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	308
4811	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	58
4812	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	59
4813	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	60
4814	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	61
4815	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	62
4816	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	63
4817	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	64
4818	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	65
4819	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	66
4820	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	67
4821	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	68
4822	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	69
4823	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	70
4824	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	71
4825	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	72
4826	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	73
4827	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	74
4828	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	75
4829	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	76
4830	4	2026-08-03	41	1	2026-08-07	2026-08-07	\N	77
4844	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	405
4845	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	406
4846	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	408
4847	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	409
4848	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	407
4849	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	298
4850	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	299
4851	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	300
4852	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	301
4853	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	302
4854	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	17
4855	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	15
4856	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	12
4857	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	16
4858	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	14
4859	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	13
4860	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	20
4861	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	19
4862	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	18
4863	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	22
4864	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	23
4865	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	21
4866	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	28
4867	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	29
4868	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	30
4869	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	31
4870	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	32
6409	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	42
6410	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	43
6412	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	45
6413	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	46
6414	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	47
6415	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	48
6416	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	49
6417	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	50
6418	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	51
6419	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	52
6420	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	53
4871	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	33
4872	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	34
4873	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	35
4874	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	36
4875	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	37
4876	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	38
4877	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	39
4878	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	40
4879	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	41
4880	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	42
4881	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	43
4882	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	44
4883	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	45
4884	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	46
4885	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	47
4886	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	48
4887	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	49
4888	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	50
4889	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	51
4890	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	52
4891	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	53
4892	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	54
4893	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	55
4894	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	56
4895	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	57
4896	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	410
4897	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	411
4898	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	412
4899	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	413
4900	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	303
4901	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	304
4902	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	305
4903	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	306
4904	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	307
4905	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	308
4906	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	58
4907	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	59
4908	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	60
4909	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	61
4910	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	62
4911	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	63
4912	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	64
4913	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	65
4914	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	66
4915	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	67
4916	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	68
4917	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	69
4918	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	70
4919	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	71
4920	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	72
4921	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	73
4922	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	74
4923	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	75
4924	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	76
4925	4	2026-08-08	41	1	2026-08-11	2026-08-11	\N	77
4931	1	2026-08-06	111	1	2026-08-15	2026-08-31	\N	339
4936	1	2026-08-14	111	1	2026-08-15	2026-08-31	\N	339
4934	1	2026-08-06	111	1	2026-08-15	2026-08-31	\N	341
4935	1	2026-08-06	111	1	2026-08-15	2026-08-31	\N	343
4946	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	405
4933	1	2026-08-06	111	1	2026-08-15	2026-08-31	\N	342
4940	1	2026-08-14	111	1	2026-08-15	2026-08-31	\N	343
4929	1	2026-08-19	111	1	2026-08-15	2026-08-31	\N	341
4938	1	2026-08-14	111	1	2026-08-15	2026-08-31	\N	342
4944	1	2026-08-17	111	1	2026-08-15	2026-08-31	\N	341
4942	1	2026-08-17	111	1	2026-08-15	2026-08-31	\N	340
4941	1	2026-08-17	111	1	2026-08-15	2026-08-31	\N	339
4937	1	2026-08-14	111	1	2026-08-15	2026-08-31	\N	340
4947	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	406
4948	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	408
4949	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	409
4950	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	407
4951	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	298
4952	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	299
4953	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	300
4954	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	301
4955	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	302
4956	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	17
4939	1	2026-08-14	111	1	2026-08-15	2026-08-31	\N	341
4943	1	2026-08-17	111	1	2026-08-15	2026-08-31	\N	342
4945	1	2026-08-17	111	1	2026-08-15	2026-08-31	\N	343
4927	1	2026-08-19	111	1	2026-08-15	2026-08-31	\N	340
4930	1	2026-08-19	111	1	2026-08-15	2026-08-31	\N	343
4928	1	2026-08-19	111	1	2026-08-15	2026-08-31	\N	342
4926	1	2026-08-19	111	1	2026-08-15	2026-08-31	\N	339
6423	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	56
6424	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	57
6425	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	410
6426	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	411
6427	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	412
6428	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	413
6429	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	303
6430	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	304
6431	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	305
6432	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	306
6433	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	307
6434	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	308
6435	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	58
6436	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	59
6437	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	60
6438	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	61
6440	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	63
6441	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	64
6442	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	65
6443	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	66
6444	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	67
6445	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	68
6446	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	69
6447	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	70
6448	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	71
6449	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	72
6450	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	73
6451	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	74
6452	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	75
6453	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	76
6454	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	77
4957	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	15
4958	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	12
4959	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	16
4960	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	14
4961	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	13
4962	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	20
4963	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	19
4964	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	18
4965	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	21
4966	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	22
4967	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	23
4968	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	28
4969	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	29
4970	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	30
4971	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	31
4972	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	32
4973	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	33
4974	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	34
4975	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	35
4976	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	36
4977	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	37
4978	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	38
4979	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	39
4980	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	40
4981	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	41
4982	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	42
4983	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	43
4984	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	44
4985	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	45
4986	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	46
4987	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	47
4988	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	48
4989	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	49
4990	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	50
4991	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	51
4992	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	52
4993	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	53
4994	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	54
4995	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	55
4996	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	56
4997	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	57
4998	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	410
4999	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	411
5000	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	412
5001	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	413
5002	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	303
5003	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	304
5004	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	305
5005	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	306
5006	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	307
5007	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	308
5008	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	58
5009	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	59
5010	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	60
5011	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	61
5012	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	62
5013	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	63
5014	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	64
5015	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	65
5016	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	66
5017	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	67
5018	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	68
5019	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	69
5020	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	70
5021	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	71
5022	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	72
5023	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	73
5024	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	74
5025	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	75
5026	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	76
5027	4	2026-08-13	41	1	2026-08-15	2026-08-15	\N	77
5028	1	2026-08-16	58	1	2026-08-20	2026-08-20	\N	22
5029	1	2026-08-16	58	1	2026-08-20	2026-08-20	\N	23
5030	1	2026-08-16	58	1	2026-08-20	2026-08-20	\N	21
5031	1	2026-08-16	58	1	2026-08-20	2026-08-20	\N	250
5032	1	2026-08-16	58	1	2026-08-20	2026-08-20	\N	251
5033	1	2026-08-16	58	1	2026-08-20	2026-08-20	\N	249
5034	1	2026-08-19	53	1	2026-08-20	2026-08-20	\N	20
5035	1	2026-08-19	53	1	2026-08-20	2026-08-20	\N	19
5036	1	2026-08-19	53	1	2026-08-20	2026-08-20	\N	18
4130	1	2026-06-05	111	1	2026-06-25	2026-08-31	\N	339
4932	1	2026-08-06	111	1	2026-08-15	2026-08-31	\N	340
4531	1	2026-07-11	111	1	2026-07-20	2026-08-31	\N	340
5042	1	2026-08-21	46	1	2026-08-31	2026-08-31	1 g each	29
5043	1	2026-08-21	46	1	2026-08-31	2026-08-31	1 g each	30
5044	1	2026-08-21	46	1	2026-08-31	2026-08-31	1 g each	28
5045	1	2026-08-21	46	1	2026-08-31	2026-08-31	1 g each	38
5046	1	2026-08-21	46	1	2026-08-31	2026-08-31	1 g each	33
5047	1	2026-08-21	46	1	2026-08-31	2026-08-31	1 g each	32
5048	1	2026-08-21	46	1	2026-08-31	2026-08-31	1 g each	36
5049	1	2026-08-21	46	1	2026-08-31	2026-08-31	1 g each	37
5050	1	2026-08-21	46	1	2026-08-31	2026-08-31	1 g each	35
5051	1	2026-08-21	46	1	2026-08-31	2026-08-31	1 g each	41
5052	1	2026-08-21	46	1	2026-08-31	2026-08-31	1 g each	31
5053	1	2026-08-21	46	1	2026-08-31	2026-08-31	1 g each	39
5054	1	2026-08-21	46	1	2026-08-31	2026-08-31	1 g each	40
5055	1	2026-08-21	46	1	2026-08-31	2026-08-31	1 g each	34
5056	1	2026-08-21	58	1	2026-08-31	2026-08-31	\N	250
5057	1	2026-08-21	58	1	2026-08-31	2026-08-31	\N	251
5058	1	2026-08-21	58	1	2026-08-31	2026-08-31	\N	249
5059	1	2026-08-22	80	1	2026-08-31	2026-08-31	\N	361
5060	1	2026-08-22	80	1	2026-08-31	2026-08-31	\N	359
5061	1	2026-08-22	80	1	2026-08-31	2026-08-31	\N	360
5062	1	2026-08-22	80	1	2026-08-31	2026-08-31	\N	356
5063	1	2026-08-22	80	1	2026-08-31	2026-08-31	\N	357
5064	1	2026-08-22	80	1	2026-08-31	2026-08-31	\N	358
5065	1	2026-08-24	58	1	2026-08-31	2026-08-31	\N	22
5066	1	2026-08-24	58	1	2026-08-31	2026-08-31	\N	23
5067	1	2026-08-24	58	1	2026-08-31	2026-08-31	\N	21
5040	1	2026-08-20	111	1	2026-08-31	2026-09-10	\N	341
5039	1	2026-08-20	111	1	2026-08-31	2026-09-10	\N	342
5041	1	2026-08-20	111	1	2026-08-31	2026-09-10	\N	343
5038	1	2026-08-20	111	1	2026-08-31	2026-09-10	\N	340
6456	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	108
6457	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	110
6458	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	109
6459	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	404
5068	1	2026-08-24	58	2	2026-08-31	2026-08-31	\N	21
5069	1	2026-08-24	58	2	2026-08-31	2026-08-31	\N	22
5070	1	2026-08-24	58	2	2026-08-31	2026-08-31	\N	23
5071	1	2026-08-24	46	1	2026-08-31	2026-08-31	1g each	42
5072	1	2026-08-24	46	1	2026-08-31	2026-08-31	1g each	43
5073	1	2026-08-24	46	1	2026-08-31	2026-08-31	1g each	44
5074	1	2026-08-24	46	1	2026-08-31	2026-08-31	1g each	45
5075	1	2026-08-24	46	1	2026-08-31	2026-08-31	1g each	46
5076	1	2026-08-24	46	1	2026-08-31	2026-08-31	1g each	47
5077	1	2026-08-24	46	1	2026-08-31	2026-08-31	1g each	48
5078	1	2026-08-25	58	1	2026-08-31	2026-08-31	\N	249
5079	1	2026-08-25	58	1	2026-08-31	2026-08-31	\N	250
5080	1	2026-08-25	58	1	2026-08-31	2026-08-31	\N	251
5081	1	2026-08-26	46	1	2026-08-31	2026-08-31	1g each	12
5082	1	2026-08-26	46	1	2026-08-31	2026-08-31	1g each	13
5083	1	2026-08-26	46	1	2026-08-31	2026-08-31	1g each	14
5084	1	2026-08-26	46	1	2026-08-31	2026-08-31	1g each	15
5085	1	2026-08-26	46	1	2026-08-31	2026-08-31	1g each	16
5086	1	2026-08-26	46	1	2026-08-31	2026-08-31	1g each	17
5087	1	2026-08-28	41	1	2026-08-31	2026-08-31	\N	49
5088	1	2026-08-28	41	1	2026-08-31	2026-08-31	\N	50
5089	1	2026-08-28	41	1	2026-08-31	2026-08-31	\N	51
5090	1	2026-08-28	41	1	2026-08-31	2026-08-31	\N	52
5091	1	2026-08-28	41	1	2026-08-31	2026-08-31	\N	53
5092	1	2026-08-28	41	1	2026-08-31	2026-08-31	\N	54
5093	1	2026-08-28	41	1	2026-08-31	2026-08-31	\N	55
5094	1	2026-08-28	41	1	2026-08-31	2026-08-31	\N	56
5095	1	2026-08-28	41	1	2026-08-31	2026-08-31	\N	57
5096	1	2026-08-28	41	1	2026-08-31	2026-08-31	\N	410
5097	1	2026-08-28	41	1	2026-08-31	2026-08-31	\N	411
5098	1	2026-08-28	41	1	2026-08-31	2026-08-31	\N	412
5099	1	2026-08-28	41	1	2026-08-31	2026-08-31	\N	413
5100	1	2026-08-28	80	1	2026-08-31	2026-08-31	\N	356
5101	1	2026-08-28	80	1	2026-08-31	2026-08-31	\N	357
5102	1	2026-08-28	80	1	2026-08-31	2026-08-31	\N	358
5103	1	2026-08-28	80	1	2026-08-31	2026-08-31	\N	359
5104	1	2026-08-28	80	1	2026-08-31	2026-08-31	\N	360
5105	1	2026-08-28	80	1	2026-08-31	2026-08-31	\N	361
5106	1	2026-08-29	53	1	2026-08-31	2026-08-31	\N	18
5107	1	2026-08-29	53	1	2026-08-31	2026-08-31	\N	19
5108	1	2026-08-29	53	1	2026-08-31	2026-08-31	\N	20
5109	1	2026-08-30	58	1	2026-08-31	2026-08-31	\N	21
5110	1	2026-08-30	58	1	2026-08-31	2026-08-31	\N	22
5111	1	2026-08-30	58	1	2026-08-31	2026-08-31	\N	23
5112	2	2026-08-30	53	1	2026-08-31	2026-08-31	Spaghetti tree. Replaced tube with cage to save tree.	18
5113	2	2026-08-30	53	1	2026-08-31	2026-08-31	Real leader is folded over. Spaghetti tree.	20
5114	2	2026-08-30	53	1	2026-08-31	2026-08-31	\N	19
5115	4	2026-09-01	41	1	2026-09-05	2026-09-05	\N	3
5116	4	2026-09-01	41	1	2026-09-05	2026-09-05	\N	2
5117	4	2026-09-01	41	1	2026-09-05	2026-09-05	\N	1
5118	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	405
5119	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	406
5120	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	408
5121	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	409
5122	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	407
5123	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	298
5124	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	299
5125	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	300
5126	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	301
5127	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	302
5128	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	17
5129	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	15
5130	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	12
5131	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	16
5132	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	14
5133	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	13
5134	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	20
5135	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	19
5136	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	18
5137	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	21
5138	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	22
5139	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	23
5140	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	28
5141	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	29
5142	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	30
5143	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	31
5144	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	32
5145	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	33
5146	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	34
5147	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	35
5148	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	36
5149	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	37
5150	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	38
5151	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	39
5152	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	40
5153	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	41
5154	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	42
5155	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	43
5156	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	44
5157	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	45
5158	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	46
5159	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	47
5160	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	48
5161	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	49
5162	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	50
5163	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	51
5164	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	52
5165	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	53
5166	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	54
5167	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	55
5168	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	56
5169	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	57
5170	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	410
5171	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	411
5172	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	412
5173	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	413
5174	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	303
5175	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	304
5176	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	305
5177	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	306
5178	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	307
5179	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	308
5180	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	58
5181	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	59
5182	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	60
5183	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	61
5184	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	62
5185	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	63
5186	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	64
5187	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	65
5188	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	66
5189	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	67
5190	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	68
5191	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	69
5192	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	70
5193	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	71
5194	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	72
5195	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	73
5196	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	74
5197	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	75
5198	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	76
5199	4	2026-09-03	41	1	2026-09-05	2026-09-05	\N	77
5205	2	2026-09-03	106	1	2026-09-05	2026-09-05	\N	249
5206	2	2026-09-03	106	1	2026-09-05	2026-09-05	\N	250
5207	2	2026-09-03	106	1	2026-09-05	2026-09-05	Top leaves are shrived, yellowish and very small	251
5208	2	2026-09-08	41	1	2026-09-09	2026-09-09	\N	37
5209	2	2026-09-08	41	1	2026-09-09	2026-09-09	\N	39
5210	2	2026-09-08	41	1	2026-09-09	2026-09-09	\N	28
5211	2	2026-09-08	46	1	2026-09-09	2026-09-09	Maine leader dead	29
5212	2	2026-09-08	46	1	2026-09-09	2026-09-09	\N	41
5213	2	2026-09-08	46	1	2026-09-09	2026-09-09	\N	36
5214	2	2026-09-08	46	1	2026-09-09	2026-09-09	\N	33
5215	2	2026-09-08	46	1	2026-09-09	2026-09-09	This on tree have died. Park looks reasonably healthy.	35
5216	2	2026-09-08	46	1	2026-09-09	2026-09-09	\N	32
5217	2	2026-09-08	46	1	2026-09-09	2026-09-09	\N	34
5218	2	2026-09-08	46	1	2026-09-09	2026-09-09	\N	47
5219	2	2026-09-08	46	1	2026-09-09	2026-09-09	\N	46
5220	2	2026-09-08	46	1	2026-09-09	2026-09-09	\N	44
5221	2	2026-09-08	46	1	2026-09-09	2026-09-09	\N	45
5222	2	2026-09-08	46	1	2026-09-09	2026-09-09	\N	42
5223	2	2026-09-08	46	1	2026-09-09	2026-09-09	\N	48
5224	1	2026-09-08	111	1	2026-09-10	2026-09-10	\N	339
5225	1	2026-09-08	111	1	2026-09-10	2026-09-10	\N	340
5226	1	2026-09-08	111	1	2026-09-10	2026-09-10	\N	342
5227	1	2026-09-08	111	1	2026-09-10	2026-09-10	\N	341
5228	1	2026-09-08	111	1	2026-09-10	2026-09-10	\N	343
5229	1	2026-08-21	111	1	2026-09-10	2026-09-10	\N	339
5230	1	2026-08-21	111	1	2026-09-10	2026-09-10	\N	340
5231	1	2026-08-21	111	1	2026-09-10	2026-09-10	\N	341
5232	1	2026-08-21	111	1	2026-09-10	2026-09-10	\N	342
5233	1	2026-08-21	111	1	2026-09-10	2026-09-10	\N	343
5234	1	2026-08-24	111	1	2026-09-10	2026-09-10	\N	339
5235	1	2026-08-24	111	1	2026-09-10	2026-09-10	\N	340
5236	1	2026-08-24	111	1	2026-09-10	2026-09-10	\N	341
5237	1	2026-08-24	111	1	2026-09-10	2026-09-10	\N	342
5238	1	2026-08-24	111	1	2026-09-10	2026-09-10	\N	343
5239	1	2026-08-28	111	1	2026-09-10	2026-09-10	\N	339
5240	1	2026-08-28	111	1	2026-09-10	2026-09-10	\N	340
5241	1	2026-08-28	111	1	2026-09-10	2026-09-10	\N	341
5242	1	2026-08-28	111	1	2026-09-10	2026-09-10	\N	342
5243	1	2026-08-28	111	1	2026-09-10	2026-09-10	\N	343
5200	1	2026-08-31	111	1	2026-09-05	2026-09-10	\N	339
5201	1	2026-08-31	111	1	2026-09-05	2026-09-10	\N	340
5202	1	2026-08-31	111	1	2026-09-05	2026-09-10	\N	341
5203	1	2026-08-31	111	1	2026-09-05	2026-09-10	\N	342
5204	1	2026-08-31	111	1	2026-09-05	2026-09-10	\N	343
5037	1	2026-08-20	111	1	2026-08-31	2026-09-10	\N	339
5244	2	2026-09-08	46	1	2026-09-11	2026-09-11	\N	38
5245	1	2026-09-05	80	1	2026-09-12	2026-09-12	\N	361
5246	1	2026-09-05	80	1	2026-09-12	2026-09-12	\N	359
5247	1	2026-09-05	80	1	2026-09-12	2026-09-12	\N	360
5248	1	2026-09-05	80	1	2026-09-12	2026-09-12	\N	356
5249	1	2026-09-05	80	1	2026-09-12	2026-09-12	\N	357
5250	1	2026-09-05	80	1	2026-09-12	2026-09-12	\N	358
5251	1	2026-09-11	80	1	2026-09-12	2026-09-12	\N	361
5252	1	2026-09-11	80	1	2026-09-12	2026-09-12	\N	359
5253	1	2026-09-11	80	1	2026-09-12	2026-09-12	\N	360
5254	1	2026-09-11	80	1	2026-09-12	2026-09-12	\N	356
5255	1	2026-09-11	80	1	2026-09-12	2026-09-12	\N	357
5256	1	2026-09-11	80	1	2026-09-12	2026-09-12	\N	358
5257	1	2026-09-11	111	1	2026-09-12	2026-09-12	\N	339
5258	1	2026-09-11	111	1	2026-09-12	2026-09-12	\N	340
5259	1	2026-09-11	111	1	2026-09-12	2026-09-12	\N	342
5260	1	2026-09-11	111	1	2026-09-12	2026-09-12	\N	341
5261	1	2026-09-11	111	1	2026-09-12	2026-09-12	\N	343
5262	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	405
5263	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	406
5264	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	408
5265	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	409
5266	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	407
5267	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	298
5268	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	299
5269	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	300
5270	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	301
5271	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	302
5272	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	17
5273	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	15
5274	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	12
5275	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	16
5276	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	14
5277	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	13
5278	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	20
5279	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	19
5280	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	18
5281	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	22
5282	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	23
5283	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	21
5284	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	28
5285	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	29
5286	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	30
5287	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	31
5288	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	32
5289	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	33
5290	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	34
5291	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	35
5292	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	36
5293	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	37
5294	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	38
5295	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	39
5296	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	40
6461	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	103
6462	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	102
6463	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	104
5297	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	41
5298	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	42
5299	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	43
5300	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	44
5301	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	45
5302	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	46
5303	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	47
5304	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	48
5305	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	49
5306	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	50
5307	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	51
5308	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	52
5309	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	53
5310	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	54
5311	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	55
5312	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	56
5313	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	57
5314	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	410
5315	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	411
5316	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	412
5317	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	413
5318	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	303
5319	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	304
5320	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	305
5321	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	306
5322	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	307
5323	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	308
5324	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	58
5325	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	59
5326	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	60
5327	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	61
5328	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	62
5329	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	63
5330	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	64
5331	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	65
5332	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	66
5333	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	67
5334	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	68
5335	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	69
5336	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	70
5337	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	71
5338	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	72
5339	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	73
5340	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	74
5341	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	75
5342	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	76
5343	4	2026-09-13	41	1	2026-09-15	2026-09-15	\N	77
5344	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	405
5345	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	406
5346	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	408
5347	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	409
5348	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	407
5349	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	298
5350	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	299
5351	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	300
5352	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	301
5353	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	302
5354	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	17
5355	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	15
5356	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	12
5357	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	16
5358	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	14
5359	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	13
5360	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	20
5361	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	19
5362	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	18
5363	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	22
5364	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	23
5365	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	21
5366	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	28
5367	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	29
5368	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	30
5369	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	31
5370	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	32
5371	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	33
5372	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	34
5373	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	35
5374	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	36
5375	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	37
5376	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	38
5377	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	39
5378	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	40
5379	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	41
5380	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	42
5381	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	43
5382	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	44
5383	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	45
5384	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	46
5385	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	47
5386	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	48
5387	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	49
5388	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	50
5389	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	51
5390	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	52
5391	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	53
5392	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	54
5393	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	55
5394	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	56
5395	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	57
5396	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	410
5397	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	411
5398	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	412
5399	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	413
5400	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	303
5401	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	304
5402	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	305
5403	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	306
5404	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	307
5405	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	308
5406	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	58
5407	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	59
5408	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	60
5409	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	61
5410	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	62
5411	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	63
5412	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	64
5413	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	65
5414	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	66
5415	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	67
5416	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	68
5417	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	69
5418	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	70
5419	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	71
5420	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	72
5421	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	73
5422	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	74
5423	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	75
5424	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	76
5425	4	2026-09-20	41	1	2026-09-23	2026-09-23	\N	77
5426	2	2026-09-19	41	2	2026-09-23	2026-09-23	\N	302
5432	2	2026-09-26	58	1	2026-09-27	2026-09-27	\N	21
5433	2	2026-09-26	58	2	2026-09-27	2026-09-27	\N	21
5434	2	2026-09-26	58	1	2026-09-27	2026-09-27	\N	22
5435	2	2026-09-26	58	2	2026-09-27	2026-09-27	\N	22
5436	2	2026-09-26	58	1	2026-09-27	2026-09-27	\N	23
5437	2	2026-09-26	58	2	2026-09-27	2026-09-27	\N	23
5438	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	405
5439	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	406
5440	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	408
5441	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	409
5442	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	407
5443	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	298
5444	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	299
5445	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	300
5446	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	301
5447	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	302
5448	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	17
5449	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	15
5450	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	12
5451	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	16
5452	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	14
5453	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	13
5454	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	20
5455	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	19
5456	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	18
5457	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	22
5458	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	23
5459	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	21
5460	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	28
5461	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	29
5462	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	30
5463	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	31
5464	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	32
5465	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	33
5466	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	34
5467	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	35
5468	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	36
5469	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	37
5470	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	38
5471	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	39
5472	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	40
5473	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	41
5474	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	42
5475	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	43
5476	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	44
5477	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	45
5478	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	46
5479	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	47
5480	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	48
5481	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	49
5482	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	50
5483	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	51
5484	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	52
5485	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	53
5486	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	54
5487	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	55
5488	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	56
5489	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	57
5490	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	410
5491	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	411
5492	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	412
5493	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	413
5494	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	303
5495	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	304
5496	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	305
5497	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	306
5498	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	307
5499	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	308
5500	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	58
5501	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	59
5502	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	60
5503	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	61
5504	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	62
5505	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	63
5506	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	64
5507	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	65
5508	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	66
5509	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	67
5510	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	68
5511	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	69
5512	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	70
5513	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	71
5514	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	72
5515	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	73
5516	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	74
5517	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	75
5518	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	76
5519	4	2026-09-27	41	1	2026-09-28	2026-09-28	\N	77
5428	1	2026-09-22	111	1	2026-09-26	2026-09-30	\N	340
5430	1	2026-09-22	111	1	2026-09-26	2026-09-30	\N	341
5431	1	2026-09-22	111	1	2026-09-26	2026-09-30	\N	343
5427	1	2026-09-22	111	1	2026-09-26	2026-09-30	\N	339
5429	1	2026-09-22	111	1	2026-09-26	2026-09-30	\N	342
6465	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	106
6466	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	402
6467	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	403
6468	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	133
6469	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	134
6470	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	135
6471	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	136
6472	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	137
6473	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	138
6474	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	414
6475	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	415
6476	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	338
6477	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	337
6478	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	336
6481	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	334
6482	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	332
6484	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	330
6485	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	329
6486	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	143
6487	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	144
6488	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	145
6489	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	146
6490	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	147
6491	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	148
6492	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	149
6493	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	150
6494	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	151
6495	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	152
6496	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	420
6497	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	418
6498	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	419
6499	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	355
6501	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	354
6502	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	353
6503	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	375
6504	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	374
6505	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	351
6506	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	352
6507	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	349
6508	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	347
6509	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	356
6510	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	357
6511	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	358
6512	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	359
6513	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	360
6514	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	361
6515	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	158
6516	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	159
6518	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	161
6519	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	162
6520	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	163
6521	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	164
6522	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	165
6523	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	178
6524	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	179
6525	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	180
6526	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	181
6527	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	182
6528	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	399
6529	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	401
6530	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	398
6531	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	400
6532	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	397
6533	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	396
6535	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	292
6536	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	293
6537	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	294
6538	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	295
6539	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	262
6540	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	296
6541	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	263
6542	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	297
6543	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	90
6544	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	91
6545	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	92
6546	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	93
6547	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	94
6548	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	95
6549	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	96
6550	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	97
6552	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	99
6553	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	100
6554	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	236
6555	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	237
6556	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	238
6557	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	239
6558	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	240
6559	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	241
6560	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	242
6561	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	243
6562	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	111
6563	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	112
6564	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	113
6565	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	114
6566	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	115
6567	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	116
6569	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	315
6570	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	316
6571	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	317
6572	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	318
6573	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	319
6574	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	320
6575	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	321
6576	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	322
6577	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	323
6578	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	324
6579	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	325
6580	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	326
6581	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	327
6582	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	328
6583	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	313
6584	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	312
6586	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	345
6587	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	346
6588	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	348
6589	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	117
6590	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	118
6591	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	119
6592	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	120
6593	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	234
6594	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	235
6595	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	121
6596	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	122
6597	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	123
6598	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	124
6599	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	125
6601	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	127
6602	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	128
6604	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	130
6605	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	131
6606	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	132
6607	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	379
6608	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	261
6609	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	260
6610	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	252
6611	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	253
6612	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	254
6613	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	255
6614	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	256
6615	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	257
6616	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	258
6617	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	259
6618	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	139
6619	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	140
6621	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	311
6622	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	310
6623	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	309
6624	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	290
6625	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	281
6626	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	279
6627	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	282
6628	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	284
6629	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	265
6630	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	274
6631	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	270
6632	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	267
6633	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	278
6634	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	271
6635	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	286
6636	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	285
6638	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	264
6639	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	273
6640	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	276
6641	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	272
6642	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	280
6643	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	266
6644	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	277
6645	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	287
6646	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	268
6647	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	289
6648	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	288
6649	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	275
6650	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	269
6651	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	385
6652	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	386
6653	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	387
6655	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	389
6656	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	393
6657	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	394
6658	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	395
6659	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	339
6660	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	340
6661	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	341
6662	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	342
6663	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	343
6664	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	5
6665	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	6
6666	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	7
6667	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	8
6668	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	9
6669	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	10
6670	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	11
6672	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	24
6673	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	25
6674	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	26
6675	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	27
6676	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	78
6677	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	79
6678	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	80
6679	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	81
6680	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	82
6681	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	83
6682	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	84
6683	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	85
6684	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	86
6685	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	87
6686	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	88
6687	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	89
6689	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	177
6690	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	381
6691	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	380
6692	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	382
6693	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	384
6694	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	383
6695	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	362
6696	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	363
6697	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	364
6698	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	365
6699	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	366
6700	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	367
6701	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	368
6702	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	369
6703	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	370
6704	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	371
6706	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	154
6707	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	155
6708	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	156
6709	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	157
6710	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	166
6711	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	167
6712	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	168
6713	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	169
6714	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	170
6715	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	171
6716	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	172
6717	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	173
6718	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	174
6719	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	175
6373	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	405
6374	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	406
6380	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	300
6397	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	30
6408	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	41
6411	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	44
6421	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	54
6422	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	55
6439	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	62
6455	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	107
6460	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	101
6464	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	105
6479	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	335
6480	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	333
6483	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	331
6500	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	350
6517	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	160
6534	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	291
6551	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	98
6568	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	314
6585	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	344
6600	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	126
6603	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	129
6620	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	141
6637	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	283
6654	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	388
6671	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	421
6688	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	176
6705	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	153
6720	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	249
6721	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	250
6722	4	2026-10-13	41	1	2026-10-16	2026-10-16	\N	251
6723	1	2026-10-09	111	1	2026-10-17	2026-10-19	\N	339
6724	1	2026-10-09	111	1	2026-10-17	2026-10-19	\N	340
6725	1	2026-10-09	111	1	2026-10-17	2026-10-19	\N	342
6726	1	2026-10-09	111	1	2026-10-17	2026-10-19	\N	341
6727	1	2026-10-09	111	1	2026-10-17	2026-10-19	\N	343
6728	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	405
6729	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	406
6730	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	408
6731	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	409
6732	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	407
6733	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	298
6734	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	299
6735	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	300
6736	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	301
6737	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	302
6738	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	17
6739	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	15
6740	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	12
6741	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	16
6742	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	14
6743	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	13
6744	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	20
6745	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	19
6746	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	18
6747	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	22
6748	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	23
6749	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	21
6750	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	28
6751	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	29
6752	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	30
6753	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	31
6754	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	32
6755	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	33
6756	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	34
6757	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	35
6758	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	36
6759	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	37
6760	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	38
6761	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	39
6762	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	40
6763	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	41
6764	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	42
6765	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	43
6766	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	44
6767	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	45
6768	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	46
6769	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	47
6770	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	48
6771	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	49
6772	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	50
6773	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	51
6774	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	52
6775	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	53
6776	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	54
6777	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	55
6778	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	56
6779	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	57
6780	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	410
6781	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	411
6782	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	412
6783	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	413
6784	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	303
6785	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	304
6786	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	305
6787	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	306
6788	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	307
6789	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	308
6790	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	58
6791	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	59
6792	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	60
6793	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	61
6794	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	62
6795	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	63
6796	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	64
6797	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	65
6798	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	66
6799	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	67
6800	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	68
6801	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	69
6802	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	70
6803	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	71
6804	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	72
6805	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	73
6806	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	74
6807	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	75
6808	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	76
6809	4	2026-11-08	41	1	2026-11-09	2026-11-09	\N	77
6814	1	2026-10-26	111	1	2026-11-21	2026-11-21	\N	343
6813	1	2026-10-26	111	1	2026-11-21	2026-11-21	\N	341
6812	1	2026-10-26	111	1	2026-11-21	2026-11-21	\N	342
6811	1	2026-10-26	111	1	2026-11-21	2026-11-21	\N	340
6810	1	2026-10-26	111	1	2026-11-21	2026-11-21	\N	339
6815	1	2026-10-30	111	1	2026-11-21	2026-11-21	\N	343
6816	1	2026-10-30	111	1	2026-11-21	2026-11-21	\N	341
6817	1	2026-10-30	111	1	2026-11-21	2026-11-21	\N	342
6818	1	2026-10-30	111	1	2026-11-21	2026-11-21	\N	340
6819	1	2026-10-30	111	1	2026-11-21	2026-11-21	\N	339
6820	1	2026-11-03	111	1	2026-11-21	2026-11-21	\N	343
6821	1	2026-11-03	111	1	2026-11-21	2026-11-21	\N	341
6822	1	2026-11-03	111	1	2026-11-21	2026-11-21	\N	342
6823	1	2026-11-03	111	1	2026-11-21	2026-11-21	\N	340
6824	1	2026-11-03	111	1	2026-11-21	2026-11-21	\N	339
6825	1	2026-11-20	111	1	2026-11-24	2026-11-25	\N	339
6826	1	2026-11-20	111	1	2026-11-24	2026-11-25	\N	340
6827	1	2026-11-20	111	1	2026-11-24	2026-11-25	\N	342
6828	1	2026-11-20	111	1	2026-11-24	2026-11-25	\N	341
6829	1	2026-11-20	111	1	2026-11-24	2026-11-25	\N	343
6830	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	405
6831	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	406
6832	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	408
6833	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	409
6834	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	407
6835	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	298
6836	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	299
6837	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	300
6838	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	301
6839	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	302
6840	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	17
6841	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	15
6842	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	12
6843	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	16
6844	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	14
6845	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	13
6846	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	20
6847	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	19
6848	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	18
6849	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	22
6850	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	23
6851	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	21
6852	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	28
6853	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	29
6854	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	30
6855	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	31
6856	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	32
6857	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	33
6858	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	34
6859	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	35
6860	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	36
6861	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	37
6862	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	38
6863	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	39
6864	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	40
6865	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	41
6866	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	42
6867	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	43
6868	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	44
6869	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	45
6870	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	46
6871	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	47
6872	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	48
6873	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	49
6874	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	50
6875	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	51
6876	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	52
6877	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	53
6878	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	54
6879	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	55
6880	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	56
6881	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	57
6882	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	410
6883	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	411
6884	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	412
6885	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	413
6886	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	303
6887	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	304
6888	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	305
6889	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	306
6890	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	307
6891	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	308
6892	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	58
6893	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	59
6894	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	60
6895	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	61
6896	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	62
6897	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	63
6898	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	64
6899	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	65
6900	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	66
6901	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	67
6902	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	68
6903	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	69
6904	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	70
6905	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	71
6906	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	72
6907	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	73
6908	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	74
6909	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	75
6910	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	76
6911	4	2026-11-27	41	1	2026-11-28	2026-11-28	\N	77
6912	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	405
6913	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	406
6914	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	408
6915	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	409
6916	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	407
6917	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	298
6918	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	299
6919	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	300
6920	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	301
6921	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	302
6922	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	17
6923	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	15
6924	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	12
6925	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	16
6926	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	14
6927	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	13
6928	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	20
6929	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	19
6930	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	18
6931	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	22
6932	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	23
6933	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	21
6934	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	28
6935	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	29
6936	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	30
6937	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	31
6938	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	32
6939	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	33
6940	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	34
6941	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	35
6942	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	36
6943	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	37
6944	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	38
6945	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	39
6946	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	40
6947	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	41
6948	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	42
6949	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	43
6950	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	44
6951	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	45
6952	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	46
6953	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	47
6954	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	48
6955	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	49
6956	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	50
6957	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	51
6958	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	52
6959	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	53
6960	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	54
6961	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	55
6962	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	56
6963	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	57
6964	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	410
6965	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	411
6966	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	412
6967	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	413
6968	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	303
6969	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	304
6970	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	305
6971	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	306
6972	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	307
6973	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	308
6974	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	58
6975	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	59
6976	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	60
6977	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	61
6978	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	62
6979	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	63
6980	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	64
6981	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	65
6982	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	66
6983	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	67
6984	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	68
6985	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	69
6986	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	70
6987	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	71
6988	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	72
6989	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	73
6990	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	74
6991	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	75
6992	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	76
6993	4	2026-11-30	41	1	2026-12-01	2026-12-01	\N	77
6994	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	405
6995	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	406
6996	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	408
6997	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	409
6998	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	407
6999	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	298
7000	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	299
7001	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	300
7002	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	301
7003	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	302
7004	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	17
7005	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	15
7006	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	12
7007	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	16
7008	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	14
7009	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	13
7010	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	20
7011	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	19
7012	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	18
7013	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	22
7014	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	23
7015	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	21
7016	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	28
7017	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	29
7018	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	30
7019	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	31
7020	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	32
7021	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	33
7022	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	34
7023	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	35
7024	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	36
7025	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	37
7026	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	38
7027	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	39
7028	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	40
7029	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	41
7030	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	42
7031	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	43
7032	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	44
7033	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	45
7034	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	46
7035	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	47
7036	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	48
7037	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	49
7038	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	50
7039	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	51
7040	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	52
7041	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	53
7042	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	54
7043	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	55
7044	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	56
7045	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	57
7046	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	410
7047	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	411
7048	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	412
7049	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	413
7050	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	303
7051	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	304
7052	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	305
7053	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	306
7054	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	307
7055	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	308
7056	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	58
7057	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	59
7058	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	60
7059	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	61
7060	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	62
7061	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	63
7062	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	64
7063	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	65
7064	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	66
7065	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	67
7066	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	68
7067	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	69
7068	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	70
7069	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	71
7070	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	72
7071	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	73
7072	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	74
7073	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	75
7074	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	76
7075	4	2026-12-07	41	1	2026-12-08	2026-12-08	\N	77
7076	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	405
7077	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	406
7078	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	408
7079	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	409
7080	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	407
7081	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	298
7082	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	299
7083	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	300
7084	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	301
7085	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	302
7086	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	17
7087	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	15
7088	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	12
7089	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	16
7090	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	14
7091	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	13
7092	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	20
7093	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	19
7094	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	18
7095	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	22
7096	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	23
7097	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	21
7098	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	28
7099	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	29
7100	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	30
7101	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	31
7102	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	32
7103	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	33
7104	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	34
7105	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	35
7106	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	36
7107	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	37
7108	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	38
7109	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	39
7110	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	40
7111	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	41
7112	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	42
7113	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	43
7114	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	44
7115	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	45
7116	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	46
7117	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	47
7118	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	48
7119	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	49
7120	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	50
7121	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	51
7122	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	52
7123	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	53
7124	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	54
7125	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	55
7126	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	56
7127	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	57
7128	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	410
7129	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	411
7130	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	412
7131	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	413
7132	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	303
7133	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	304
7134	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	305
7135	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	306
7136	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	307
7137	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	308
7138	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	58
7139	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	59
7140	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	60
7141	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	61
7142	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	62
7143	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	63
7144	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	64
7145	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	65
7146	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	66
7147	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	67
7148	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	68
7149	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	69
7150	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	70
7151	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	71
7152	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	72
7153	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	73
7154	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	74
7155	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	75
7156	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	76
7157	4	2026-12-15	41	1	2026-12-16	2026-12-16	\N	77
7158	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	405
7159	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	406
7160	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	408
7161	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	409
7162	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	407
7163	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	298
7164	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	299
7165	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	300
7166	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	301
7167	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	302
7168	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	17
7169	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	15
7170	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	12
7171	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	16
7172	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	14
7173	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	13
7174	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	20
7175	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	19
7176	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	18
7177	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	22
7178	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	23
7179	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	21
7180	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	28
7181	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	29
7182	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	30
7183	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	31
7184	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	32
7185	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	33
7186	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	34
7187	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	35
7188	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	36
7189	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	37
7190	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	38
7191	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	39
7192	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	40
7193	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	41
7194	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	42
7195	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	43
7196	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	44
7197	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	45
7198	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	46
7199	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	47
7200	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	48
7201	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	49
7202	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	50
7203	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	51
7204	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	52
7205	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	53
7206	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	54
7207	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	55
7208	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	56
7209	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	57
7210	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	410
7211	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	411
7212	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	412
7213	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	413
7214	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	303
7215	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	304
7216	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	305
7217	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	306
7218	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	307
7219	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	308
7220	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	58
7221	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	59
7222	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	60
7223	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	61
7224	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	62
7225	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	63
7226	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	64
7227	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	65
7228	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	66
7229	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	67
7230	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	68
7231	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	69
7232	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	70
7233	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	71
7234	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	72
7235	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	73
7236	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	74
7237	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	75
7238	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	76
7239	4	2026-12-24	41	1	2026-12-26	2026-12-26	\N	77
\.


--
-- TOC entry 5315 (class 0 OID 763097)
-- Dependencies: 244
-- Data for Name: tree_care_action_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.tree_care_action_type (id, care_action) FROM stdin;
1	water
2	weed
3	fertilize
4	prune
\.


--
-- TOC entry 5323 (class 0 OID 763213)
-- Dependencies: 252
-- Data for Name: tree_form_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.tree_form_type (id, form) FROM stdin;
1	straight
2	branching
\.


--
-- TOC entry 5316 (class 0 OID 763109)
-- Dependencies: 245
-- Data for Name: tree_health_assessment; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.tree_health_assessment (id, epicollect_record_type_id, date, volunteer_id, health_id, height_in_inches, diameter_in_inches, blight, stump_sprouting, catkins, blossoms, nuts_id, note, date_created, date_updated, tree_id) FROM stdin;
368	2	2026-04-28	41	1	\N	\N	\N	\N	\N	\N	\N	Manure	2026-05-16	2026-05-16	52
369	2	2026-04-28	41	1	\N	\N	\N	\N	\N	\N	\N	Manure	2026-05-16	2026-05-16	53
370	2	2026-04-28	41	4	\N	\N	\N	\N	\N	\N	\N	Manure	2026-05-16	2026-05-16	49
371	2	2026-04-28	41	4	\N	\N	\N	\N	\N	\N	\N	Manure	2026-05-16	2026-05-16	50
372	2	2026-04-28	41	4	\N	\N	\N	\N	\N	\N	\N	Manure	2026-05-16	2026-05-16	51
373	2	2026-05-01	41	1	\N	\N	\N	\N	\N	\N	\N	Manure	2026-05-16	2026-05-16	57
374	2	2026-05-01	41	4	\N	\N	\N	\N	\N	\N	\N	Manure	2026-05-16	2026-05-16	55
375	2	2026-05-01	41	4	\N	\N	\N	\N	\N	\N	\N	Manure	2026-05-16	2026-05-16	54
376	2	2026-05-01	41	1	\N	\N	\N	\N	\N	\N	\N	Manure	2026-05-16	2026-05-16	56
380	2	2026-05-15	47	4	\N	\N	\N	\N	\N	\N	\N	Just starting to leaf out	2026-05-16	2026-05-16	100
381	2	2026-05-15	47	4	8.00	\N	f	f	\N	\N	\N	Was alive in September 2025	2026-05-16	2026-05-16	95
383	2	2026-05-15	47	4	12.00	\N	f	f	\N	\N	\N	Tube knocked over. Straightened.Aluminumtag missing.	2026-05-16	2026-05-16	97
384	2	2026-05-15	47	1	7.00	\N	f	f	\N	\N	\N	Relabeled aluminum tag from Harkness to Duncan Howlett, Lovell	2026-05-16	2026-05-16	98
394	2	2026-05-27	37	2	\N	\N	\N	\N	\N	\N	\N	Tree is 1.5’ high but mostly dead	2026-05-27	2026-05-27	146
395	2	2026-05-27	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-05-27	2026-05-27	147
377	2	2026-05-15	41	4	\N	\N	\N	\N	\N	\N	\N	\N	2026-05-16	2026-05-29	21
378	2	2026-05-15	41	4	\N	\N	\N	\N	\N	\N	\N	\N	2026-05-16	2026-05-29	22
379	2	2026-05-15	41	4	\N	\N	\N	\N	\N	\N	\N	\N	2026-05-16	2026-05-29	23
382	2	2026-05-15	47	4	6.00	\N	f	f	\N	\N	\N	\N	2026-05-16	2026-05-29	96
385	8	2026-04-26	41	1	840.00	\N	f	f	\N	\N	2	\N	2026-05-16	2026-05-29	245
397	2	2026-05-28	55	1	48.00	0.50	f	f	\N	\N	\N	\N	2026-05-29	2026-05-29	303
398	2	2026-05-28	55	1	12.00	0.25	f	f	\N	\N	\N	\N	2026-05-29	2026-05-29	304
399	2	2026-05-28	55	1	24.00	0.50	f	f	\N	\N	\N	\N	2026-05-29	2026-05-29	305
400	2	2026-05-28	55	1	54.00	0.50	f	f	\N	\N	\N	\N	2026-05-29	2026-05-29	306
401	2	2026-05-28	55	1	17.00	0.25	f	f	\N	\N	\N	\N	2026-05-29	2026-05-29	307
402	2	2026-05-28	55	3	\N	\N	\N	\N	\N	\N	\N	\N	2026-05-29	2026-05-29	308
403	2	2026-05-29	47	1	8.00	\N	f	f	\N	\N	\N	Tree survived die back from drought	2026-05-30	2026-05-30	139
404	2	2026-05-29	47	2	\N	\N	\N	\N	\N	\N	\N	\N	2026-05-30	2026-05-30	140
405	2	2026-05-29	47	1	24.00	\N	f	f	\N	\N	\N	Survived 2025 drought	2026-05-30	2026-05-30	141
406	8	2026-06-07	47	1	420.00	9.00	f	f	\N	\N	\N	\N	2026-06-08	2026-06-08	372
407	8	2026-06-07	47	1	540.00	15.00	f	f	\N	\N	\N	\N	2026-06-08	2026-06-08	373
408	2	2026-06-09	47	1	12.00	\N	f	f	\N	\N	1	Seedling survived 2025 drought	2026-06-10	2026-06-10	121
409	2	2026-06-09	47	1	12.00	\N	f	f	\N	\N	\N	Planted in high tube, no fence	2026-06-10	2026-06-10	122
410	2	2026-06-09	47	1	12.00	\N	f	f	\N	\N	1	Planted in cage	2026-06-10	2026-06-10	123
411	2	2026-06-09	47	1	6.00	\N	f	f	\N	\N	\N	Planted in cage	2026-06-10	2026-06-10	124
417	2	2026-06-09	47	1	6.00	\N	f	f	\N	\N	\N	I missed this tree when numbering in 6.8.2025. it is now tree #010	2026-06-10	2026-06-10	130
334	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	105
335	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	106
336	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	107
337	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	108
338	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	109
339	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	110
198	2	2025-09-20	46	2	14.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	29
163	2	2025-09-20	46	2	9.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	13
190	2	2025-09-28	42	1	18.00	\N	\N	\N	\N	\N	\N	Still in a 32" tube	2026-02-01	2026-05-08	24
191	2	2025-09-28	42	1	42.00	\N	\N	\N	\N	\N	\N	Still in a 32" tube	2026-02-01	2026-05-08	25
192	2	2025-09-28	42	1	40.00	\N	\N	\N	\N	\N	\N	Still in a 32" tube	2026-02-01	2026-05-08	26
194	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	28
185	2	2025-09-21	58	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	22
186	2	2025-10-19	58	3	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	22
187	2	2025-09-14	58	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	23
188	2	2025-09-21	58	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	23
189	2	2025-10-19	58	3	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	23
261	2	2025-09-12	41	1	4.00	0.25	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	55
266	2	2025-09-12	41	2	4.00	0.25	f	f	\N	\N	1	Something is eating its leaves	2026-02-01	2026-05-08	57
166	2	2025-09-20	46	1	10.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	14
267	2	2025-09-22	54	1	14.00	0.25	f	t	\N	\N	1	\N	2026-02-01	2026-05-08	58
268	2	2025-09-22	54	1	11.00	0.25	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	59
169	2	2025-09-20	46	1	5.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	15
206	2	2025-09-20	46	2	17.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	31
269	2	2025-09-22	54	1	10.00	0.25	f	f	\N	\N	1	Some caterpillar damage	2026-02-01	2026-05-08	60
208	2	2025-09-20	46	1	7.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	32
259	2	2025-09-12	41	1	5.00	0.25	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	54
172	2	2025-09-20	46	2	11.00	\N	f	f	\N	\N	1	Poor but improving. Water helps.	2026-02-01	2026-05-08	16
211	2	2025-09-20	46	1	10.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	33
160	2	2025-09-20	46	1	6.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	12
263	2	2025-09-12	41	1	4.00	0.25	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	56
214	2	2025-09-20	46	1	8.00	0.25	f	f	\N	\N	1	Bug damage	2026-02-01	2026-05-08	34
175	2	2025-09-20	46	1	10.00	\N	f	f	\N	\N	1	Caterpillar damage	2026-02-01	2026-05-08	17
176	2	2025-09-20	41	1	10.00	0.25	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	18
177	2	2025-09-20	41	1	10.00	0.25	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	19
195	2	2025-09-20	46	2	12.00	\N	f	f	\N	\N	1	Dead leaves on bottom	2026-02-01	2026-05-08	28
278	2	2025-09-22	54	1	15.00	0.25	f	t	\N	\N	1	\N	2026-02-01	2026-05-08	69
178	2	2025-09-20	41	1	13.00	0.25	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	20
280	2	2025-09-22	54	1	10.00	0.25	f	t	\N	\N	1	\N	2026-02-01	2026-05-08	71
222	2	2025-09-20	46	1	6.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	36
352	2	2024-07-15	64	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-03-11	2026-05-08	144
285	2	2025-09-22	54	1	6.00	0.25	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	76
226	2	2025-09-20	46	1	6.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	37
229	2	2025-09-20	46	1	8.00	\N	f	t	\N	\N	1	\N	2026-02-01	2026-05-08	38
232	2	2025-09-20	46	2	9.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	39
234	2	2025-09-20	46	1	9.00	0.25	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	40
238	2	2025-09-20	46	1	7.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	41
239	2	2025-09-23	46	1	41.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	42
242	2	2025-09-23	46	1	11.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	44
244	2	2025-09-23	46	1	29.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	45
415	2	2026-06-09	47	1	5.00	\N	f	f	\N	\N	\N	\N	2026-06-10	2026-06-15	127
416	2	2026-06-09	47	1	6.00	\N	f	f	\N	\N	\N	\N	2026-06-10	2026-06-15	128
413	2	2026-06-09	47	1	7.00	\N	f	f	\N	\N	\N	\N	2026-06-10	2026-06-15	126
412	2	2026-06-09	47	1	8.00	\N	f	f	\N	\N	\N	\N	2026-06-10	2026-06-15	125
245	2	2025-09-23	46	2	8.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	46
246	2	2025-09-23	46	2	10.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	47
247	2	2025-09-23	46	1	15.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	48
249	2	2025-09-12	41	1	16.00	0.25	f	f	\N	\N	1	A little humped over because of the tube.	2026-02-01	2026-05-08	49
251	2	2025-09-12	41	1	12.00	0.25	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	50
253	2	2025-09-12	41	1	6.00	0.25	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	51
255	2	2025-09-12	41	1	24.00	0.25	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	52
270	2	2025-09-22	54	1	8.00	0.25	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	61
274	2	2025-09-22	54	1	9.00	0.25	f	t	\N	\N	1	\N	2026-02-01	2026-05-08	65
275	2	2025-09-22	54	1	9.00	0.25	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	66
218	2	2025-09-20	46	2	7.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	35
257	2	2025-09-12	41	1	30.00	0.30	f	f	\N	\N	1	It seems very cramped in the Tube. Lots of leaves. This site, along with 004 gets later afternoon shade and is at the top elevation on the property.	2026-02-01	2026-05-08	53
240	2	2025-09-23	46	1	9.00	\N	f	f	\N	\N	1	\N	2026-02-01	2026-05-08	43
296	2	2025-09-28	42	1	\N	\N	\N	\N	\N	\N	\N	Replacement for SSMWLT 002 tree which died Winter of 2025	2026-02-01	2026-05-08	87
351	2	2024-07-15	64	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-03-11	2026-05-08	143
353	2	2024-07-15	64	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-03-11	2026-05-08	145
354	2	2024-07-15	64	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-03-11	2026-05-08	146
355	2	2024-07-15	64	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-03-11	2026-05-08	147
356	2	2024-07-15	64	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-03-11	2026-05-08	148
357	2	2024-07-15	64	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-03-11	2026-05-08	149
358	2	2024-07-15	64	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-03-11	2026-05-08	150
359	2	2024-07-15	64	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-03-11	2026-05-08	151
360	2	2024-07-15	64	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-03-11	2026-05-08	152
150	2	2025-10-03	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	4
151	2	2025-09-29	42	1	16.00	\N	\N	\N	\N	\N	\N	No branch yet; Strong stem	2026-02-01	2026-05-08	5
152	2	2025-09-29	42	1	14.00	\N	\N	\N	\N	\N	\N	2 branches at 5" & 6"	2026-02-01	2026-05-08	6
153	2	2025-09-29	42	1	4.50	\N	\N	\N	\N	\N	\N	Losing leaves already, but leaf buds set	2026-02-01	2026-05-08	7
154	2	2025-09-29	42	1	16.00	\N	\N	\N	\N	\N	\N	1 branch at approximately 14"	2026-02-01	2026-05-08	8
155	2	2025-09-29	42	1	9.00	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	9
156	2	2025-09-29	42	1	6.00	\N	\N	\N	\N	\N	\N	2 possible trunks	2026-02-01	2026-05-08	10
157	2	2025-09-29	42	1	9.50	\N	\N	\N	\N	\N	\N	Stem curling - had to tie up	2026-02-01	2026-05-08	11
158	2	2025-08-12	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	12
256	2	2025-08-09	41	1	24.00	0.25	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	53
258	2	2025-08-09	41	1	5.00	0.10	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	54
260	2	2025-08-09	41	1	6.00	0.10	\N	\N	\N	\N	\N	Scraggly looking but leaves are green	2026-02-01	2026-05-08	55
262	2	2025-08-09	41	1	3.00	0.10	\N	\N	\N	\N	\N	In dense shade	2026-02-01	2026-05-08	56
264	2	2025-08-09	41	1	6.00	0.10	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	57
265	2	2025-08-29	41	2	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	57
159	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	12
161	2	2025-08-12	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	13
162	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	13
164	2	2025-08-12	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	14
165	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	14
167	2	2025-08-12	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	15
168	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	15
170	2	2025-08-12	41	1	\N	\N	\N	\N	\N	\N	\N	Poor shape. Open sun	2026-02-01	2026-05-08	16
171	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	16
173	2	2025-08-12	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	17
174	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	17
179	2	2025-09-07	58	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	21
181	2	2025-09-21	58	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	21
182	2	2025-10-19	58	3	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	21
183	2	2025-09-07	58	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	22
184	2	2025-09-14	58	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	22
193	2	2025-09-28	42	1	33.00	\N	\N	\N	\N	\N	\N	Still in a 32" tube; Minor deer browse on top	2026-02-01	2026-05-08	27
196	2	2025-08-14	46	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	29
197	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	29
199	2	2025-08-12	41	3	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	30
200	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	30
201	2	2025-08-29	41	3	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	30
202	2	2025-09-20	46	3	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	30
203	2	2025-08-12	41	1	\N	\N	\N	\N	\N	\N	\N	Rough shape	2026-02-01	2026-05-08	31
204	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	31
205	2	2025-08-29	41	3	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	31
207	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	32
209	2	2025-08-14	46	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	33
210	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	33
212	2	2025-08-14	46	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	34
213	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	34
215	2	2025-08-12	41	1	\N	\N	\N	\N	\N	\N	\N	Yellowing leaves	2026-02-01	2026-05-08	35
216	2	2025-08-14	46	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	35
217	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	35
219	2	2025-08-12	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	36
220	2	2025-08-14	46	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	36
221	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	36
223	2	2025-08-12	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	37
224	2	2025-08-14	46	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	37
225	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	37
227	2	2025-08-14	46	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	38
228	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	38
230	2	2025-08-12	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	39
233	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	40
235	2	2025-08-12	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	41
236	2	2025-08-14	46	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	41
237	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	41
241	2	2025-08-14	46	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	44
243	2	2025-08-14	46	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	45
248	2	2025-08-09	41	1	12.00	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	49
250	2	2025-08-09	41	1	8.00	0.10	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	50
252	2	2025-08-09	41	1	6.00	0.10	\N	\N	\N	\N	\N	Very small tree	2026-02-01	2026-05-08	51
254	2	2025-08-09	41	1	12.00	0.25	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	52
271	2	2025-09-22	55	1	6.00	0.25	f	f	\N	\N	\N	\N	2026-02-01	2026-05-08	62
272	2	2025-09-22	55	1	14.00	0.25	f	f	\N	\N	\N	\N	2026-02-01	2026-05-08	63
276	2	2025-09-22	55	1	14.00	0.25	f	f	\N	\N	\N	\N	2026-02-01	2026-05-08	67
277	2	2025-09-22	54	1	15.00	0.25	f	f	\N	\N	\N	Very healthy!	2026-02-01	2026-05-08	68
279	2	2025-09-22	55	1	10.00	0.25	f	f	\N	\N	\N	\N	2026-02-01	2026-05-08	70
281	2	2025-09-22	55	1	6.00	0.25	f	f	\N	\N	\N	Removed tube today	2026-02-01	2026-05-08	72
282	2	2025-09-22	55	1	9.00	0.25	f	f	\N	\N	\N	\N	2026-02-01	2026-05-08	73
283	2	2025-09-22	54	1	12.00	0.25	f	f	\N	\N	\N	\N	2026-02-01	2026-05-08	74
284	2	2025-09-22	55	1	22.00	0.25	f	f	\N	\N	\N	\N	2026-02-01	2026-05-08	75
286	2	2025-09-22	55	1	13.00	0.25	f	f	\N	\N	\N	\N	2026-02-01	2026-05-08	77
571	3	2025-06-29	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	102
288	2	2025-09-29	42	1	32.00	\N	\N	\N	\N	\N	\N	32" day 42 (25 Jul 2025)	2026-02-01	2026-05-08	79
289	2	2025-09-29	42	1	10.00	\N	\N	\N	\N	\N	\N	No branch yet	2026-02-01	2026-05-08	80
290	2	2025-09-28	42	1	19.00	\N	\N	\N	\N	\N	\N	1 branch; No tall tube since spring	2026-02-01	2026-05-08	81
291	2	2025-01-01	42	3	\N	\N	\N	\N	\N	\N	\N	Died Winter of 2025 [replaced spring 2025 with Chris Leo, Mercer #11]	2026-02-01	2026-05-08	82
292	2	2025-09-28	42	1	10.00	\N	\N	\N	\N	\N	\N	3 branches	2026-02-01	2026-05-08	83
293	2	2025-09-28	42	1	52.00	\N	\N	\N	\N	\N	\N	1 branch; Incredible stem	2026-02-01	2026-05-08	84
294	2	2025-09-28	42	1	17.00	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	85
295	2	2025-09-28	42	1	22.00	\N	\N	\N	\N	\N	\N	3 branches; No tall tube since spring	2026-02-01	2026-05-08	86
297	2	2025-09-28	42	1	12.00	\N	\N	\N	\N	\N	\N	Main stem stopped early; Strong 2nd stem	2026-02-01	2026-05-08	88
298	2	2025-09-28	42	1	6.00	\N	\N	\N	\N	\N	\N	2 stems	2026-02-01	2026-05-08	89
325	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	90
326	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	91
327	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	92
328	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	93
329	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	94
330	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	101
331	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	102
332	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	103
333	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	104
340	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	111
341	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	112
342	2	2025-09-02	47	3	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	113
343	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	114
344	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	115
345	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	116
346	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	131
347	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	132
348	2	2025-09-02	47	3	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	139
349	2	2025-09-02	47	3	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	140
350	2	2025-09-02	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	141
180	2	2025-09-14	58	1	\N	\N	\N	\N	\N	\N	\N	Took out wire cage and replaced with tomato cage wrapped in netting.	2026-02-01	2026-05-08	21
231	2	2025-08-23	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-02-01	2026-05-08	39
273	2	2025-09-22	54	1	3.00	0.25	f	f	\N	\N	\N	\N	2026-02-01	2026-05-08	64
287	2	2025-09-29	42	1	16.00	\N	\N	\N	\N	\N	\N	No branch yet	2026-02-01	2026-05-08	78
427	2	2026-06-10	47	1	36.00	\N	f	f	\N	\N	\N	Original tag is missing. Tree origin is in the database.	2026-06-15	2026-06-15	131
428	2	2026-06-13	47	2	12.00	\N	f	f	\N	\N	\N	Replaced tube with cage. Poor growth. Entire patch needs weeded and fresh mulch. (KR - we need to verify that this was really tree number 004 during a future site visit.)	2026-06-15	2026-06-15	146
421	2	2026-06-10	47	1	36.00	\N	f	f	\N	\N	\N	\N	2026-06-15	2026-06-15	91
420	2	2026-06-10	47	1	48.00	\N	f	f	\N	\N	\N	\N	2026-06-15	2026-06-15	90
422	2	2026-06-10	47	1	72.00	0.50	f	f	\N	\N	\N	Has many flowers!	2026-06-15	2026-06-15	92
423	2	2026-06-10	47	1	60.00	0.50	f	f	\N	\N	\N	\N	2026-06-15	2026-06-15	93
424	2	2026-06-10	47	1	48.00	\N	f	f	\N	\N	\N	\N	2026-06-15	2026-06-15	94
414	2	2026-06-09	47	1	6.00	\N	f	f	\N	\N	\N	\N	2026-06-10	2026-06-15	129
426	2	2026-06-10	47	1	36.00	\N	f	f	\N	\N	\N	\N	2026-06-15	2026-06-15	132
425	2	2026-06-10	47	2	7.00	\N	f	f	\N	\N	\N	\N	2026-06-15	2026-06-15	379
429	2	2026-06-14	46	1	20.00	0.08	f	f	\N	\N	1	Lost tag, taking number from post	2026-06-18	2026-06-18	47
430	2	2026-06-14	46	2	7.00	0.15	f	f	\N	\N	1	\N	2026-06-18	2026-06-18	46
431	2	2026-06-14	46	1	33.00	0.08	f	f	\N	\N	1	gangsta tree!!!!	2026-06-18	2026-06-18	45
432	2	2026-06-14	46	1	16.00	0.08	f	f	\N	\N	1	Lots of new growth	2026-06-18	2026-06-18	44
433	2	2026-06-14	46	3	\N	\N	\N	\N	\N	\N	\N	nothing to take picture of :(	2026-06-18	2026-06-18	43
434	2	2026-06-14	46	1	17.00	0.08	f	f	\N	\N	1	happy looking	2026-06-18	2026-06-18	48
435	2	2026-06-14	46	1	40.00	0.08	f	f	\N	\N	1	This can be seen in the pictures, the top half  of this tree is not sprouting leaves, however, there is a bud on top. The leaves on the stump or large, kind of like they’ve have had a lot of the energy.  There is a bud at the top.	2026-06-18	2026-06-18	42
436	8	2026-06-15	47	1	480.00	28.00	f	f	t	\N	1	Leaf sample collected 6.15.2026 for genetic analysis	2026-06-18	2026-06-18	390
437	8	2026-06-15	47	1	900.00	24.00	f	f	t	\N	\N	Collectedseedsfrom this tree for several years	2026-06-18	2026-06-18	391
438	8	2026-06-16	47	2	1140.00	28.00	t	f	t	\N	2	Tree is dying of blight in the crown.The crown was living when Mark visited last summer with the Wild Fed film crew	2026-06-18	2026-06-18	392
439	2	2026-06-23	46	1	13.00	0.25	f	f	\N	\N	1	1 gal water w/ 1 tbsp miracle grow	2026-06-25	2026-06-25	39
440	2	2026-06-23	46	1	16.00	0.25	f	f	\N	\N	1	Half gallon with 1 Tb miracle grow	2026-06-25	2026-06-25	37
441	2	2026-06-23	46	2	3.00	0.10	f	t	\N	\N	\N	Half gallon with 1 Tb miracle grow   Main stem dead but new sprout coming up	2026-06-25	2026-06-25	28
442	2	2026-06-23	46	2	13.00	0.25	f	f	\N	\N	1	Top of main stem, dead, bottom, branching, alive    Half gallon with 1 Tb miracle grow	2026-06-25	2026-06-25	29
444	2	2026-06-23	46	1	10.00	0.25	f	f	\N	\N	1	\N	2026-06-25	2026-06-25	36
445	2	2026-06-23	46	1	13.00	0.25	f	f	\N	\N	1	Half gallon with 1 Tb miracle grow	2026-06-25	2026-06-25	41
446	2	2026-06-23	46	1	22.00	0.25	f	f	\N	\N	1	Half gallon with 1 Tb miracle grow	2026-06-25	2026-06-25	38
447	2	2026-06-23	46	1	22.00	0.25	f	f	\N	\N	1	\N	2026-06-25	2026-06-25	33
448	2	2026-06-23	46	3	\N	\N	\N	\N	\N	\N	\N	RIP	2026-06-25	2026-06-25	40
449	2	2026-06-23	46	2	4.00	0.25	f	t	\N	\N	1	Main stem dead. Fertilized with 1 TB miracle gro in half gallon water	2026-06-25	2026-06-25	30
450	2	2026-06-23	46	1	11.00	0.25	f	f	\N	\N	1	Fertilized with 1 TB miracle gro in half gallon water	2026-06-25	2026-06-25	35
451	2	2026-06-23	46	3	\N	\N	\N	\N	\N	\N	\N	Gone, but not forgotten.   Actually Marji and s going to plant what’s left in her garden for the good karma.	2026-06-25	2026-06-25	31
452	2	2026-06-23	46	1	13.00	0.25	f	f	\N	\N	1	Fertilized with 1 TB miracle gro in half gallon water	2026-06-25	2026-06-25	32
453	2	2026-06-23	46	1	11.00	0.25	f	f	\N	\N	1	Fertilized with 1 TB miracle gro in half gallon water	2026-06-25	2026-06-25	34
454	2	2026-06-25	47	2	10.00	\N	f	f	\N	\N	\N	Numbered in order that they were planted	2026-06-26	2026-06-26	101
455	2	2026-06-25	47	1	10.00	\N	f	t	\N	\N	\N	Seedling died back over winter but stump sprouted.Stake ontube snapped and will need maintenance when we can get road access.	2026-06-26	2026-06-26	103
456	2	2026-06-25	47	2	10.00	\N	f	t	\N	\N	\N	Top of seedling snapped when weeding.It will likely survive but be set back.	2026-06-26	2026-06-26	102
457	2	2026-06-25	47	3	\N	\N	\N	\N	\N	\N	\N	Died after leafing out. Needs replaced when there is road access.	2026-06-26	2026-06-26	104
458	2	2026-06-25	47	3	\N	\N	\N	\N	\N	\N	\N	Seedling died after leafing out.	2026-06-26	2026-06-26	105
459	2	2026-06-25	47	1	12.00	\N	f	f	\N	\N	\N	Healthy seedling	2026-06-26	2026-06-26	106
460	2	2026-06-25	47	1	24.00	\N	f	f	\N	\N	\N	Growing vigorously	2026-06-26	2026-06-26	107
572	3	2025-06-29	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	103
461	2	2026-06-25	47	1	36.00	\N	f	f	\N	\N	\N	Growing vigorously	2026-06-26	2026-06-26	108
462	2	2026-06-25	47	1	36.00	\N	f	f	\N	\N	\N	Best growth of 10 seedlings at this site	2026-06-26	2026-06-26	110
463	2	2026-06-25	47	1	24.00	\N	f	f	\N	\N	\N	Growing well	2026-06-26	2026-06-26	109
464	2	2026-06-26	47	2	12.00	\N	f	t	\N	\N	\N	Original seedling died back and stump sprouted. New sprout growing vigorously.	2026-06-28	2026-06-28	133
465	2	2026-06-26	47	2	9.00	\N	f	t	\N	\N	\N	Original seedling died back. Now multiple small stump sprouts.	2026-06-28	2026-06-28	134
467	2	2026-06-26	47	1	6.00	\N	f	f	\N	\N	\N	Original seedling growing well	2026-06-28	2026-06-28	136
468	2	2026-06-26	47	1	24.00	\N	f	f	\N	\N	\N	Original seedling growing vigorously	2026-06-28	2026-06-28	137
469	2	2026-06-26	47	1	19.00	\N	f	f	\N	\N	\N	Original seedling growing well	2026-06-28	2026-06-28	138
466	2	2026-06-26	47	3	\N	\N	\N	\N	\N	\N	\N	Seedling grew to about 18 inches and died. No stump sprouts. Replaced with tree 007	2026-06-28	2026-06-28	135
471	3	2025-07-16	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	1
472	3	2025-07-16	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	2
473	3	2025-07-16	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	3
474	3	2025-06-13	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	5
475	3	2025-06-13	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	6
476	3	2025-06-13	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	7
477	3	2025-06-13	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	8
478	3	2025-06-13	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	9
479	3	2025-06-13	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	10
480	3	2025-06-13	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	11
481	3	2025-06-21	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	12
482	3	2025-06-21	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	13
483	3	2025-06-21	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	14
484	3	2025-06-21	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	15
485	3	2025-06-21	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	16
486	3	2025-06-21	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	17
487	3	2025-06-21	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	18
488	3	2025-06-21	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	19
489	3	2025-06-21	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	20
490	3	2025-05-27	58	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	21
491	3	2025-05-27	58	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	22
492	3	2025-05-27	58	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	23
493	3	2024-06-09	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	24
494	3	2024-06-09	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	25
495	3	2024-06-09	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	26
496	3	2024-06-09	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	27
497	3	2024-07-25	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	28
498	3	2024-07-25	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	29
499	3	2024-07-25	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	30
500	3	2024-07-25	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	31
501	3	2025-06-21	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	32
502	3	2025-06-21	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	33
503	3	2025-06-21	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	34
504	3	2025-06-21	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	35
505	3	2025-06-21	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	36
506	3	2025-06-21	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	37
507	3	2025-06-21	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	38
508	3	2025-06-21	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	39
509	3	2025-06-21	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	40
510	3	2025-06-21	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	41
511	3	2024-07-24	46	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	42
512	3	2024-07-24	46	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	43
513	3	2024-07-24	46	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	44
514	3	2024-07-24	46	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	45
515	3	2024-07-24	46	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	46
516	3	2024-07-24	46	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	47
517	3	2025-06-21	46	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	48
518	3	2025-05-30	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	49
519	3	2025-05-30	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	50
520	3	2025-05-30	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	51
521	3	2025-05-30	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	52
522	3	2025-05-30	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	53
523	3	2025-05-30	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	54
524	3	2025-05-30	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	55
525	3	2025-05-30	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	56
526	3	2025-05-30	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	57
527	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	58
528	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	59
529	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	60
530	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	61
531	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	62
532	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	63
533	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	64
534	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	65
535	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	66
536	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	67
537	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	68
538	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	69
539	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	70
540	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	71
541	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	72
542	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	73
543	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	74
544	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	75
545	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	76
546	3	2025-05-31	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	77
547	3	2025-06-14	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	78
548	3	2025-06-13	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	79
549	3	2025-06-14	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	80
550	3	2024-06-09	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	81
551	3	2024-06-09	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	82
552	3	2024-06-09	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	83
553	3	2024-06-09	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	84
554	3	2024-06-09	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	85
555	3	2024-06-09	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	86
556	3	2025-05-17	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	87
557	3	2025-05-17	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	88
558	3	2025-05-17	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	89
559	3	2024-06-10	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	90
560	3	2024-06-10	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	91
561	3	2024-06-10	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	92
562	3	2024-06-10	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	93
563	3	2024-06-10	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	94
564	3	2025-07-01	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	95
565	3	2025-07-01	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	96
566	3	2025-07-01	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	97
567	3	2025-07-01	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	98
568	3	2025-07-01	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	99
569	3	2025-07-01	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	100
570	3	2025-06-29	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	101
573	3	2025-06-29	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	104
574	3	2025-06-29	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	105
575	3	2025-06-29	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	106
576	3	2025-06-29	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	107
577	3	2025-06-29	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	108
578	3	2025-06-29	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	109
579	3	2025-06-29	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	110
580	3	2024-05-17	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	111
581	3	2024-05-17	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	112
582	3	2021-06-01	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	113
583	3	2024-05-17	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	114
584	3	2024-05-17	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	115
585	3	2024-05-17	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	116
586	3	2025-07-01	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	117
587	3	2025-07-01	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	118
588	3	2025-07-01	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	119
589	3	2025-07-01	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	120
590	3	2025-07-10	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	121
591	3	2025-07-10	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	122
592	3	2025-07-10	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	123
593	3	2025-07-10	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	124
594	3	2025-07-10	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	125
595	3	2025-07-10	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	126
596	3	2025-07-10	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	127
597	3	2025-07-10	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	128
598	3	2025-07-10	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	129
599	3	2025-07-10	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	130
600	3	2024-06-13	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	131
601	3	2024-06-13	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	132
602	3	2024-06-14	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	133
603	3	2024-06-14	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	134
604	3	2024-06-14	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	135
605	3	2024-06-14	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	136
606	3	2024-06-14	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	137
607	3	2024-06-14	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	138
608	3	2024-05-17	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	139
609	3	2024-05-17	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	140
610	3	2024-05-17	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	141
611	3	2024-06-14	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	143
612	3	2024-06-14	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	144
613	3	2024-06-14	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	145
614	3	2024-06-14	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	146
615	3	2024-06-14	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	147
616	3	2024-06-14	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	148
617	3	2024-06-14	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	149
618	3	2024-06-14	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	150
619	3	2024-06-14	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	151
620	3	2024-06-14	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	152
621	3	2024-05-24	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	153
622	3	2024-05-24	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	154
623	3	2024-05-24	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	155
624	3	2024-05-24	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	156
625	3	2024-05-24	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	157
626	3	2024-09-14	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	158
627	3	2024-09-14	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	159
628	3	2024-09-14	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	160
629	3	2024-09-14	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	161
630	3	2024-09-14	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	162
631	3	2024-09-14	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	163
632	3	2024-09-14	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	164
633	3	2024-09-14	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	165
634	3	2025-06-05	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	166
635	3	2025-06-05	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	167
636	3	2025-06-05	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	168
637	3	2025-06-05	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	169
638	3	2025-06-05	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	170
639	3	2025-06-05	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	171
640	3	2025-06-05	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	172
641	3	2025-06-05	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	173
642	3	2025-06-05	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	174
643	3	2025-06-05	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	175
644	3	2025-05-07	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	176
645	3	2025-05-07	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	177
646	3	2025-07-02	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	178
647	3	2025-07-02	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	179
648	3	2025-07-02	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	180
649	3	2025-07-02	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	181
650	3	2025-07-02	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	182
651	3	2026-05-15	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	234
652	3	2026-05-15	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	235
653	3	2026-05-15	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	236
654	3	2026-05-15	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	237
655	3	2026-05-15	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	238
656	3	2026-05-15	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	239
657	3	2026-05-15	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	240
658	3	2026-05-15	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	241
659	3	2026-05-15	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	242
660	3	2026-05-15	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	243
661	3	2026-05-20	106	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	249
662	3	2026-05-20	106	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	250
663	3	2026-05-20	106	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	251
664	3	2026-05-21	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	252
665	3	2026-05-21	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	253
666	3	2026-05-21	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	254
667	3	2026-05-21	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	255
668	3	2026-05-21	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	256
669	3	2026-05-21	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	257
670	3	2026-05-21	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	258
671	3	2026-05-21	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	259
672	3	2026-05-21	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	260
673	3	2026-05-21	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	261
674	3	2026-05-21	90	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	262
675	3	2026-05-21	90	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	263
676	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	264
677	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	265
678	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	266
679	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	267
680	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	268
681	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	269
682	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	270
683	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	271
684	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	272
685	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	273
686	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	274
687	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	275
688	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	276
689	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	277
690	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	278
691	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	279
692	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	280
693	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	281
694	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	282
695	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	283
696	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	284
697	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	285
698	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	286
699	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	287
700	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	288
701	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	289
702	3	2026-05-22	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	290
703	3	2023-07-29	90	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	291
704	3	2023-07-29	90	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	292
705	3	2023-07-29	90	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	293
706	3	2023-07-29	90	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	294
707	3	2023-07-29	90	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	295
708	3	2023-07-29	90	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	296
709	3	2023-07-29	90	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	297
710	3	2026-05-27	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	298
711	3	2026-05-27	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	299
712	3	2026-05-27	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	300
713	3	2026-05-27	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	301
714	3	2026-05-27	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	302
715	3	2023-11-01	55	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	303
716	3	2023-11-01	55	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	304
717	3	2023-11-01	55	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	305
718	3	2023-11-01	55	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	306
719	3	2023-11-01	55	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	307
720	3	2023-11-01	55	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	308
721	3	2026-05-29	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	309
722	3	2026-05-29	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	310
723	3	2026-05-29	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	311
724	3	2026-05-30	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	312
725	3	2025-06-01	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	313
726	3	2026-05-30	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	314
727	3	2026-05-30	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	315
728	3	2026-05-30	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	316
729	3	2026-05-30	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	317
730	3	2026-05-30	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	318
731	3	2025-06-01	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	319
732	3	2025-06-01	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	320
733	3	2025-06-01	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	321
734	3	2026-05-30	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	322
735	3	2026-05-30	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	323
736	3	2025-06-01	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	324
737	3	2025-06-01	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	325
738	3	2025-06-01	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	326
739	3	2026-05-30	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	327
740	3	2026-05-30	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	328
741	3	2026-06-03	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	329
742	3	2026-06-03	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	330
743	3	2026-06-03	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	331
744	3	2026-06-03	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	332
745	3	2026-06-03	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	333
746	3	2026-06-03	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	334
747	3	2026-06-03	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	335
748	3	2026-06-03	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	336
749	3	2026-06-03	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	337
750	3	2026-06-03	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	338
751	3	2026-06-05	111	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	339
752	3	2026-06-05	111	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	340
753	3	2026-06-05	111	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	341
754	3	2026-06-05	111	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	342
755	3	2026-06-05	111	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	343
756	3	2026-06-05	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	344
757	3	2026-06-05	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	345
758	3	2026-06-05	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	346
759	3	2026-06-05	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	347
760	3	2026-06-05	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	348
761	3	2026-06-05	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	349
762	3	2026-06-05	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	350
763	3	2026-06-05	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	351
764	3	2026-06-05	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	352
765	3	2026-06-05	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	353
766	3	2026-06-05	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	354
767	3	2026-06-05	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	355
768	3	2026-05-21	80	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	356
769	3	2026-05-21	80	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	357
770	3	2026-05-21	80	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	358
771	3	2026-06-03	80	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	359
772	3	2026-06-03	80	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	360
773	3	2026-06-03	80	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	361
774	3	2026-06-07	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	362
775	3	2026-06-07	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	363
776	3	2026-06-07	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	364
777	3	2026-06-07	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	365
778	3	2026-06-07	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	366
779	3	2026-06-07	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	367
780	3	2026-06-07	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	368
781	3	2026-06-07	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	369
782	3	2026-06-07	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	370
783	3	2026-06-07	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	371
784	3	2026-06-05	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	374
785	3	2026-06-05	85	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	375
786	3	2024-06-13	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	379
787	3	2026-06-12	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	380
788	3	2026-06-12	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	381
789	3	2026-06-12	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	382
790	3	2026-06-12	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	383
791	3	2026-06-12	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	384
792	3	2026-06-14	105	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	385
793	3	2026-06-14	105	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	386
794	3	2026-06-14	105	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	387
795	3	2026-06-14	105	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	388
796	3	2026-06-14	105	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	389
797	3	2026-06-17	105	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	393
798	3	2026-06-17	105	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	394
799	3	2026-06-17	105	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	395
800	3	2026-06-17	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	396
801	3	2026-06-17	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	397
802	3	2026-06-17	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	398
803	3	2026-06-17	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	399
804	3	2026-06-17	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	400
805	3	2026-06-17	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	401
806	3	2026-06-25	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	402
807	3	2026-06-25	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	403
808	3	2026-06-25	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	404
809	3	2026-06-26	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	405
810	3	2026-06-26	35	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	406
811	3	2026-06-26	35	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	407
812	3	2026-06-26	35	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	408
813	3	2026-06-26	35	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	409
814	3	2026-06-26	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	410
815	3	2026-06-26	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	411
816	3	2026-06-26	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	412
817	3	2026-06-26	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	413
818	3	2026-06-26	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	414
819	3	2026-06-26	47	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-30	2026-06-30	415
835	2	2026-07-01	46	1	24.00	0.25	f	f	\N	\N	1	Fertilized with 1 TB miracle gro in half gallon water	2026-07-11	2026-07-11	14
836	2	2026-07-01	46	1	19.00	0.25	f	f	\N	\N	\N	\N	2026-07-11	2026-07-11	17
837	2	2026-07-01	41	1	146.00	0.25	f	f	\N	\N	\N	\N	2026-07-11	2026-07-11	13
838	2	2026-07-01	41	1	14.00	0.25	f	f	\N	\N	\N	\N	2026-07-11	2026-07-11	12
839	2	2026-07-01	41	1	9.00	0.25	f	f	\N	\N	\N	This tree was looking nearly dead last summer but had made a comeback and is looking healthy	2026-07-11	2026-07-11	16
840	2	2026-07-01	41	1	17.00	0.25	f	f	\N	\N	\N	Fertilizer 1tbsp miracle grow per 0.5 gal	2026-07-11	2026-07-11	15
842	2	2026-07-07	53	1	28.00	0.25	f	f	\N	\N	1	Measurement taken to last healthy node.    Tree has been cramped in the tube so it is contoured.	2026-07-11	2026-07-11	18
843	2	2026-07-07	53	1	17.00	0.25	f	f	\N	\N	\N	Tree was crowded in tube. Resulted in contoured, gnarled branches.	2026-07-11	2026-07-11	20
844	2	2026-07-07	53	1	17.00	0.25	f	f	\N	\N	\N	Healthy. Growing relatively straight.	2026-07-11	2026-07-11	19
845	2	2026-07-11	41	1	26.00	0.25	f	f	\N	\N	\N	1Tbsp per half gallon water	2026-07-20	2026-07-20	53
846	2	2026-07-11	41	1	42.00	0.25	f	f	\N	\N	\N	Fertilizer 1tbsp miracle grow per 0.5 gal	2026-07-20	2026-07-20	52
847	2	2026-07-11	41	1	6.00	0.25	f	f	\N	\N	\N	\N	2026-07-20	2026-07-20	410
848	2	2026-07-11	41	2	10.00	0.25	f	f	\N	\N	\N	\N	2026-07-20	2026-07-20	411
849	2	2026-07-11	41	1	6.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	412
850	2	2026-07-11	41	1	7.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	413
851	2	2026-07-11	41	1	11.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	51
852	2	2026-07-11	41	1	24.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	50
853	2	2026-07-11	41	1	26.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	49
854	2	2026-07-11	41	2	6.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	54
855	2	2026-07-11	41	1	7.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	55
856	2	2026-07-11	41	1	4.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	56
857	2	2026-07-11	41	2	5.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	57
858	2	2026-07-13	41	1	8.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	65
859	2	2026-07-13	41	1	16.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	71
860	2	2026-07-13	46	1	13.00	0.25	f	f	\N	\N	1	1 gal water	2026-07-20	2026-07-20	64
861	2	2026-07-13	41	1	36.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	60
862	2	2026-07-13	41	2	12.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	61
863	2	2026-07-13	46	1	24.00	0.25	f	f	\N	\N	1	1 g water	2026-07-20	2026-07-20	68
864	2	2026-07-13	41	1	24.00	0.25	f	t	\N	\N	1	\N	2026-07-20	2026-07-20	58
865	2	2026-07-13	46	1	57.00	0.25	f	f	\N	\N	1	Jolly green giant	2026-07-20	2026-07-20	63
866	2	2026-07-13	41	1	48.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	59
867	2	2026-07-13	46	1	55.00	0.35	f	f	\N	\N	1	1 g water	2026-07-20	2026-07-20	69
868	2	2026-07-13	41	1	10.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	72
869	2	2026-07-13	41	1	10.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	73
870	2	2026-07-13	46	1	22.00	0.20	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	70
871	2	2026-07-13	41	1	51.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	75
872	2	2026-07-13	46	1	34.00	0.35	f	f	\N	\N	1	1 g water	2026-07-20	2026-07-20	66
873	2	2026-07-13	41	1	15.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	77
874	2	2026-07-13	46	1	26.00	0.25	f	f	\N	\N	1	1 g water	2026-07-20	2026-07-20	74
875	2	2026-07-13	41	1	36.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	67
876	2	2026-07-13	46	1	14.00	0.25	f	f	\N	\N	1	1 g water	2026-07-20	2026-07-20	76
877	2	2026-07-13	41	1	48.00	0.25	f	f	\N	\N	1	\N	2026-07-20	2026-07-20	62
878	3	2026-07-17	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-07-20	2026-07-20	418
879	3	2026-07-17	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-07-20	2026-07-20	419
880	2	2026-07-20	111	1	8.00	0.50	f	f	\N	\N	1	Height measured from ground on outside of vole guard. Noteworthy new growth observed.	2026-07-22	2026-07-22	343
881	2	2026-07-20	111	1	9.00	0.50	f	f	\N	\N	1	Height measured from ground on outside of vole guard. Small amount of growth observed. Some of the bottom leaves are curling under and yellowing a little. There are bite marks on some new leaves.	2026-07-22	2026-07-22	342
882	2	2026-07-20	111	1	10.00	0.50	f	f	\N	\N	1	Height measured from ground outside the vole guard. Lots of new growth observed, including new branches. Bite marks on some leaves.	2026-07-22	2026-07-22	341
883	2	2026-07-20	111	1	7.00	0.50	f	f	\N	\N	1	Height measured from ground outside vole guard. Little new growth observed. Some leaves are yellowing. One major leaf is half dead.	2026-07-22	2026-07-22	340
884	2	2026-07-20	111	1	11.00	0.50	f	f	\N	\N	1	Height measured from ground outside vole guard. Lots of new growth and branches observed. Some of the older leaves are yellowing a bit. There are two leaves that are somewhat heart shaped.	2026-07-22	2026-07-22	339
885	3	2026-07-17	37	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-07-26	2026-07-26	420
886	2	2026-08-02	41	2	\N	\N	\N	\N	\N	\N	\N	Sunday it looked fine and this was a week later. Maybe dead. Will try to water a lot	2026-08-07	2026-08-07	21
887	2	2026-08-08	41	3	\N	\N	\N	\N	\N	\N	\N	\N	2026-08-11	2026-08-11	54
888	2	2026-08-08	41	2	\N	\N	\N	\N	\N	\N	\N	\N	2026-08-11	2026-08-11	57
889	2	2026-08-08	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-08-11	2026-08-11	411
893	2	2026-08-29	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-08-31	2026-08-31	18
894	2	2026-08-29	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-08-31	2026-08-31	19
895	2	2026-08-30	53	2	33.00	0.25	f	f	\N	\N	\N	Spaghetti tree. Replaced tube with cage to save tree.	2026-08-31	2026-08-31	18
896	2	2026-08-30	53	1	28.00	0.25	f	f	\N	\N	\N	Real leader is folded over. Spaghetti tree.	2026-08-31	2026-08-31	20
897	2	2026-08-30	53	1	21.00	0.25	f	f	\N	\N	\N	\N	2026-08-31	2026-08-31	19
898	2	2026-08-28	42	1	47.00	\N	f	f	\N	\N	1	data from 26 Jul 2026	2026-09-05	2026-09-05	79
890	2	2026-06-01	42	3	\N	\N	\N	\N	\N	\N	\N	Entered by Kenster as proxy for K. Lea Sewell	2026-08-31	2026-08-31	6
892	2	2026-07-26	42	1	5.00	\N	f	f	\N	\N	\N	Entered by Kenster as proxy for K. Lea Sewell	2026-08-31	2026-08-31	421
891	3	2026-08-29	42	1	\N	\N	\N	\N	\N	\N	\N	Entered by Kenster as proxy for K. Lea Sewell	2026-08-31	2026-08-31	421
899	2	2026-08-29	41	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-09-05	2026-09-05	20
900	2	2026-09-01	42	1	27.00	\N	f	f	\N	\N	\N	small tube	2026-09-05	2026-09-05	80
901	2	2026-09-01	42	1	48.00	\N	f	f	\N	\N	\N	short tube	2026-09-05	2026-09-05	79
902	2	2026-09-01	42	1	26.00	\N	f	f	\N	\N	\N	short tube	2026-09-05	2026-09-05	78
903	2	2026-09-01	42	1	\N	\N	f	f	\N	\N	\N	failing in tall tube so early May 2026 switched to short tube	2026-09-05	2026-09-05	7
904	2	2026-09-01	42	1	21.00	\N	f	f	\N	\N	\N	short tube	2026-09-05	2026-09-05	8
905	2	2026-09-01	42	1	43.00	\N	f	f	\N	\N	\N	tall tube	2026-09-05	2026-09-05	9
906	2	2026-09-01	42	1	17.00	\N	f	f	\N	\N	\N	short tube	2026-09-05	2026-09-05	10
907	2	2026-09-01	42	1	55.00	\N	f	f	\N	\N	\N	tall tube	2026-09-05	2026-09-05	11
908	2	2026-09-01	42	1	58.00	\N	f	f	\N	\N	\N	tall tube	2026-09-05	2026-09-05	5
909	2	2026-09-01	42	3	\N	\N	\N	\N	\N	\N	\N	tall tube. Poor growth in 2025. A few early leaflets in early May 2026 but then fully dead.	2026-09-05	2026-09-05	6
910	3	2026-09-01	42	1	\N	\N	\N	\N	\N	\N	\N	\N	2026-09-05	2026-09-05	422
911	2	2026-09-03	106	1	15.00	\N	f	f	\N	\N	1	\N	2026-09-05	2026-09-05	249
912	2	2026-09-03	106	1	10.00	\N	f	f	\N	\N	1	\N	2026-09-05	2026-09-05	250
913	2	2026-09-03	106	2	7.00	\N	f	f	\N	\N	1	Top leaves are shrived, yellowish and very small	2026-09-05	2026-09-05	251
914	2	2026-09-08	41	1	22.00	0.25	f	f	\N	\N	1	\N	2026-09-09	2026-09-09	37
915	2	2026-09-08	41	1	20.00	0.25	f	f	\N	\N	1	\N	2026-09-09	2026-09-09	39
916	2	2026-09-08	41	3	\N	\N	\N	\N	\N	\N	\N	\N	2026-09-09	2026-09-09	28
917	2	2026-09-08	46	1	8.00	0.25	f	f	\N	\N	1	Maine leader dead	2026-09-09	2026-09-09	29
918	2	2026-09-08	46	1	34.00	0.33	f	f	\N	\N	1	\N	2026-09-09	2026-09-09	41
919	2	2026-09-08	46	1	21.00	0.25	f	f	\N	\N	1	\N	2026-09-09	2026-09-09	36
920	2	2026-09-08	46	1	33.00	0.25	f	f	\N	\N	1	\N	2026-09-09	2026-09-09	33
921	2	2026-09-08	46	3	\N	\N	\N	\N	\N	\N	\N	\N	2026-09-09	2026-09-09	30
922	2	2026-09-08	46	2	16.00	0.25	f	f	\N	\N	1	This on tree have died. Park looks reasonably healthy.	2026-09-09	2026-09-09	35
923	2	2026-09-08	41	3	\N	\N	\N	\N	\N	\N	\N	Took second picture here.  Roots are exposed. Removed tube,	2026-09-09	2026-09-09	28
924	2	2026-09-08	46	1	16.00	0.25	f	f	\N	\N	1	\N	2026-09-09	2026-09-09	32
925	2	2026-09-08	46	1	16.00	0.25	f	f	\N	\N	1	\N	2026-09-09	2026-09-09	34
926	2	2026-09-08	46	1	48.00	0.25	f	f	\N	\N	1	\N	2026-09-09	2026-09-09	47
927	2	2026-09-08	46	1	16.00	0.25	f	f	\N	\N	1	\N	2026-09-09	2026-09-09	46
928	2	2026-09-08	46	1	75.00	0.50	f	f	\N	\N	1	\N	2026-09-09	2026-09-09	44
929	2	2026-09-08	46	1	59.00	0.33	f	f	\N	\N	1	\N	2026-09-09	2026-09-09	45
930	2	2026-09-08	46	3	\N	\N	\N	\N	\N	\N	\N	\N	2026-09-09	2026-09-09	43
931	2	2026-09-08	46	1	79.00	0.50	f	f	\N	\N	1	\N	2026-09-09	2026-09-09	42
932	2	2026-09-08	46	1	29.00	0.25	f	f	\N	\N	1	\N	2026-09-09	2026-09-09	48
933	2	2026-09-08	46	1	38.00	0.25	f	f	\N	\N	1	\N	2026-09-11	2026-09-11	38
934	2	2026-09-10	129	2	33.00	0.38	f	f	\N	\N	1	weird fungus on bottom leaves	2026-09-12	2026-09-12	338
935	2	2026-09-10	129	1	20.00	0.13	f	f	\N	\N	1	\N	2026-09-12	2026-09-12	337
936	2	2026-09-10	129	1	32.00	0.13	f	t	\N	\N	1	\N	2026-09-12	2026-09-12	336
937	2	2026-09-10	129	2	27.00	0.13	f	f	\N	\N	1	\N	2026-09-12	2026-09-12	335
938	2	2026-09-10	129	1	26.00	0.13	f	f	\N	\N	1	\N	2026-09-12	2026-09-12	334
939	2	2026-09-10	129	1	15.00	0.13	f	f	\N	\N	1	\N	2026-09-12	2026-09-12	333
940	2	2026-09-10	129	1	24.00	0.13	f	f	\N	\N	1	leaf spot	2026-09-12	2026-09-12	332
941	2	2026-09-10	129	1	8.00	0.13	f	f	\N	\N	1	\N	2026-09-12	2026-09-12	331
942	2	2026-09-10	129	2	23.00	0.13	f	f	\N	\N	1	\N	2026-09-12	2026-09-12	330
943	2	2026-09-10	129	1	6.00	0.05	f	f	\N	\N	1	\N	2026-09-12	2026-09-12	329
944	2	2026-09-10	129	1	8.00	0.13	f	f	\N	\N	1	\N	2026-09-12	2026-09-12	355
945	2	2026-09-10	129	1	15.00	0.13	f	f	\N	\N	1	\N	2026-09-12	2026-09-12	375
946	2	2026-09-10	129	1	11.00	0.13	f	f	\N	\N	1	\N	2026-09-12	2026-09-12	352
947	2	2026-09-10	129	1	4.00	0.05	f	f	\N	\N	1	\N	2026-09-12	2026-09-12	337
948	2	2026-09-10	129	1	6.00	0.05	f	f	\N	\N	1	\N	2026-09-12	2026-09-12	349
949	2	2026-09-10	129	1	7.00	0.05	f	f	\N	\N	1	\N	2026-09-12	2026-09-12	347
950	2	2026-09-10	129	1	9.00	0.13	f	f	\N	\N	\N	\N	2026-09-12	2026-09-12	374
951	2	2026-09-10	129	2	12.00	0.13	f	f	\N	\N	1	\N	2026-09-12	2026-09-12	351
952	2	2026-09-10	129	1	13.00	0.13	f	f	\N	\N	1	\N	2026-09-12	2026-09-12	353
953	2	2026-09-10	129	2	6.00	0.05	f	f	\N	\N	1	\N	2026-09-12	2026-09-12	354
954	2	2026-09-14	46	1	38.00	0.25	f	f	\N	\N	1	\N	2026-09-15	2026-09-15	14
955	2	2026-09-14	46	1	20.00	0.25	f	f	\N	\N	1	\N	2026-09-15	2026-09-15	17
956	2	2026-09-14	46	1	17.00	0.25	f	f	\N	\N	1	\N	2026-09-15	2026-09-15	12
957	2	2026-09-14	46	1	23.00	0.25	f	f	\N	\N	1	Metal tag missing	2026-09-15	2026-09-15	15
958	2	2026-09-14	46	1	15.00	0.25	f	f	\N	\N	1	\N	2026-09-15	2026-09-15	13
959	2	2026-09-14	46	3	\N	\N	\N	\N	\N	\N	\N	\N	2026-09-15	2026-09-15	16
960	2	2026-09-19	41	1	17.00	0.25	f	f	\N	\N	1	\N	2026-09-23	2026-09-23	302
961	2	2026-09-19	41	1	6.00	0.25	f	f	\N	\N	\N	\N	2026-09-23	2026-09-23	301
962	2	2026-09-19	41	1	21.00	0.25	f	f	\N	\N	\N	\N	2026-09-23	2026-09-23	300
963	2	2026-09-19	41	1	12.00	0.25	f	f	\N	\N	1	\N	2026-09-23	2026-09-23	299
964	2	2026-09-19	41	1	37.00	0.25	f	f	\N	\N	1	\N	2026-09-23	2026-09-23	298
965	2	2026-09-22	46	1	18.00	0.25	f	f	\N	\N	1	\N	2026-09-23	2026-09-23	62
966	2	2026-09-22	46	1	61.00	0.60	f	f	\N	\N	1	going gangbusters. Someone ate the top though	2026-09-23	2026-09-23	63
967	2	2026-09-22	46	1	52.00	0.25	f	f	\N	\N	1	\N	2026-09-23	2026-09-23	67
968	2	2026-09-22	41	1	26.00	0.25	f	f	\N	\N	1	\N	2026-09-23	2026-09-23	70
969	2	2026-09-22	41	1	58.00	0.50	f	f	\N	\N	1	Someone ate the top of this tree	2026-09-23	2026-09-23	69
970	2	2026-09-22	41	1	18.00	0.25	f	f	\N	\N	\N	\N	2026-09-23	2026-09-23	65
971	2	2026-09-22	41	1	17.00	0.25	f	f	\N	\N	\N	\N	2026-09-23	2026-09-23	71
972	2	2026-09-22	41	1	14.00	0.25	f	f	\N	\N	\N	\N	2026-09-23	2026-09-23	64
973	2	2026-09-22	41	1	28.00	0.25	f	f	\N	\N	1	\N	2026-09-23	2026-09-23	68
974	2	2026-09-22	41	1	27.00	0.25	f	f	\N	\N	1	\N	2026-09-23	2026-09-23	76
975	2	2026-09-22	41	1	51.00	0.25	f	f	\N	\N	1	\N	2026-09-23	2026-09-23	66
976	2	2026-09-22	41	1	36.00	0.25	f	f	\N	\N	1	Someone is munching on this one through the fence.	2026-09-23	2026-09-23	74
977	2	2026-09-22	41	2	14.00	0.25	f	f	\N	\N	1	\N	2026-09-23	2026-09-23	77
978	2	2026-09-22	41	1	54.00	0.25	f	f	\N	\N	1	\N	2026-09-23	2026-09-23	75
979	2	2026-09-22	41	2	10.00	0.10	f	f	\N	\N	1	\N	2026-09-23	2026-09-23	73
980	2	2026-09-22	41	1	12.00	0.25	f	f	\N	\N	1	\N	2026-09-23	2026-09-23	72
981	2	2026-09-22	41	2	10.00	0.25	f	f	\N	\N	\N	\N	2026-09-23	2026-09-23	61
982	2	2026-09-22	41	1	30.00	0.25	f	f	\N	\N	1	\N	2026-09-23	2026-09-23	58
983	2	2026-09-22	41	1	64.00	0.25	f	f	\N	\N	1	\N	2026-09-23	2026-09-23	59
984	2	2026-09-22	41	1	58.00	0.25	f	f	\N	\N	1	\N	2026-09-24	2026-09-24	60
985	2	2026-09-26	58	2	12.00	\N	f	f	\N	\N	1	\N	2026-09-27	2026-09-27	21
986	2	2026-09-26	58	1	12.00	\N	f	f	\N	\N	1	\N	2026-09-27	2026-09-27	22
987	2	2026-09-26	58	1	\N	\N	f	f	\N	\N	1	\N	2026-09-27	2026-09-27	23
988	2	2026-10-03	46	1	10.00	0.25	f	f	\N	\N	1	\N	2026-10-04	2026-10-04	408
989	2	2026-10-03	46	1	11.00	0.25	f	f	\N	\N	1	\N	2026-10-04	2026-10-04	407
990	2	2026-10-03	46	1	7.00	0.25	f	f	\N	\N	1	\N	2026-10-04	2026-10-04	406
991	2	2026-10-03	46	1	6.00	0.25	f	f	\N	\N	1	\N	2026-10-04	2026-10-04	409
992	2	2026-10-03	46	1	9.00	0.25	f	f	\N	\N	1	\N	2026-10-04	2026-10-04	405
993	2	2026-10-20	42	1	8.00	\N	f	f	\N	\N	1	\N	2026-10-21	2026-10-21	385
994	2	2026-10-20	42	1	5.00	\N	f	f	\N	\N	1	\N	2026-10-21	2026-10-21	386
995	2	2026-10-20	42	1	8.00	\N	f	f	\N	\N	1	\N	2026-10-21	2026-10-21	387
996	2	2026-10-20	42	1	4.00	\N	f	f	\N	\N	1	\N	2026-10-21	2026-10-21	388
\.


--
-- TOC entry 5317 (class 0 OID 763127)
-- Dependencies: 246
-- Data for Name: tree_health_nuts_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.tree_health_nuts_type (id, nuts) FROM stdin;
1	none
2	some
3	many
\.


--
-- TOC entry 5318 (class 0 OID 763134)
-- Dependencies: 247
-- Data for Name: tree_health_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.tree_health_type (id, health) FROM stdin;
1	good
2	poor
3	dead
4	dormant
5	unknown
\.


--
-- TOC entry 5324 (class 0 OID 763220)
-- Dependencies: 253
-- Data for Name: tree_parent_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.tree_parent_type (id, parent, note) FROM stdin;
1	Open Pollination	\N
2	Belfast Grove Cemetery #1	\N
3	Belfast Grove Cemetery #2	\N
4	Belfast Grove Cemetery Mix	\N
6	Buxton Elementary #1 East/West	\N
7	Buxton Elementary #2 East/West	\N
8	Chris Leo, Atkinson	\N
9	Chris Leo, Cornville	\N
10	Chris Leo, Monmouth	\N
11	D1-2-4	\N
12	D2-19-136	\N
13	D2-3-134	\N
14	D3-18-93	\N
15	D3-27 HG	\N
16	D3-27-116	\N
17	D5-17-89	\N
18	D6-27-65	\N
19	Dave Peppard, Cornville	\N
20	Dudley St Hampden	\N
21	Duncan Howlett	\N
22	Enfield Hatchery #1	\N
23	Enfield Hatchery #2	\N
24	Enfield Hatchery #3	\N
25	Enfield Hatchery #4	\N
26	Enfield Hatchery #5	\N
27	Enfield Hatchery Mix	\N
28	Enfield Post Office #1	\N
29	Enfield Post Office #2	\N
30	Enfield Post Office #3	\N
31	Enfield Post Office Mix	\N
32	Faust Winterport Mix	\N
33	Fort Point #1	\N
34	Fort Point #2	\N
35	Fort Point Mix	\N
36	Harkness	\N
37	Howlett	\N
38	Jones Orchard Mix	\N
39	Kelly Circle	\N
40	Main St Orono	\N
41	ME RW11-110	\N
42	Millbrook Rd, Bridgton Mix	\N
43	MOFGA Fairgrounds #1	\N
44	MOFGA Fairgrounds #2	\N
45	MOFGA Fairgrounds #3	\N
46	MOFGA Fairgrounds #4	\N
47	MOFGA Fairgrounds Mix	\N
49	Orono High School Mix	\N
50	Orono High School North	\N
51	Orono High School South	\N
52	Perkins	\N
53	Redbarn Rd, Monroe	\N
54	Schoodic Lake Rd, Brownsville Mix	\N
55	Unknown	\N
56	Viles Arboretum Mix	\N
5	Bill Hills East Keay Brook	\N
57	Buxton Mix	\N
58	Monroe	\N
59	Leonards Mills, Bradley #1	\N
60	Leonards Mills, Bradley #2	\N
61	Leonards Mills, Bradley #3	\N
62	Leonards Mills, Bradley Mix	\N
63	MOFGA Fairgrounds #5	\N
64	Chadbourne Field 004, South Berwick	From Lea: The nut (mother) for this parent tree was planted in 2022. It came from the Seamus tree in Canton MA
65	Cataloochie #273, Maggie Valley, NC	From Lea: father tree transplanted to Brian McClain's orchard, Harvard Mass
48	Mt Agamenticus Summit	B3F4
\.


--
-- TOC entry 5319 (class 0 OID 763156)
-- Dependencies: 248
-- Data for Name: tree_photo; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.tree_photo (id, epicollect_record_type_id, date, volunteer_id, tag_photo, filename, date_created, date_updated, tree_id) FROM stdin;
199	3	2026-05-15	47	f	3b8978e1-d743-403e-baa4-69f85a0f8161_1778872326.jpg	2026-05-16	2026-05-16	234
200	3	2026-05-15	47	f	3b8978e1-d743-403e-baa4-69f85a0f8161_1778872352.jpg	2026-05-16	2026-05-16	234
201	3	2026-05-15	47	f	5f8e2598-6288-419d-ab63-53705389c999_1778872579.jpg	2026-05-16	2026-05-16	235
202	2	2026-05-15	47	f	9634dfc8-4955-4d52-8381-4a831ff08691_1778873304.jpg	2026-05-16	2026-05-16	100
203	3	2026-05-15	47	f	09bdfd3e-f08b-48cf-b24f-bf461a4d1c43_1778873514.jpg	2026-05-16	2026-05-16	236
204	3	2026-05-15	47	f	283baf2c-465b-4f77-a542-04230211ddbe_1778873701.jpg	2026-05-16	2026-05-16	237
205	3	2026-05-15	47	f	daa18b2d-0295-4215-825f-bbb15d0b75dc_1778873930.jpg	2026-05-16	2026-05-16	238
206	3	2026-05-15	47	f	f28c09d1-9155-4e54-89ed-d9557d908f06_1778874125.jpg	2026-05-16	2026-05-16	239
207	2	2026-05-15	47	f	e0737fb0-2ae7-4087-b9fa-890e6e9ef1be_1778875464.jpg	2026-05-16	2026-05-16	95
208	2	2026-05-15	47	f	69ca1b00-e90e-440d-a9f9-312da5e9eec5_1778875668.jpg	2026-05-16	2026-05-16	96
209	2	2026-05-15	47	f	9b8b667d-7691-42c8-9372-7e3e5c0c9104_1778876266.jpg	2026-05-16	2026-05-16	97
210	2	2026-05-15	47	f	7bda77c5-aa9b-4a7b-8fb8-4b9af8cc3ebe_1778876528.jpg	2026-05-16	2026-05-16	98
211	3	2026-05-15	47	f	a194eb1d-9e02-4dcd-afbb-769a4c11ffad_1778876987.jpg	2026-05-16	2026-05-16	240
212	3	2026-05-15	47	f	84566b9d-6cf9-4362-9d4d-86196593266a_1778877189.jpg	2026-05-16	2026-05-16	241
213	3	2026-05-15	47	f	88c67b66-1408-40bf-a7a2-01426061c2de_1778877470.jpg	2026-05-16	2026-05-16	242
214	3	2026-05-15	47	f	11916506-5540-4878-add9-5d45b9fe003c_1778877626.jpg	2026-05-16	2026-05-16	243
215	8	2026-04-26	41	f	40d2d524-b9ce-4682-8083-8e4bf35ea50c_1777230541.jpg	2026-05-16	2026-05-16	245
216	3	2026-05-20	106	t	18fa5e4b-0ebc-4aa1-ad7e-54d9828e5669_1779289128.jpg	2026-05-22	2026-05-22	249
217	3	2026-05-20	106	f	18fa5e4b-0ebc-4aa1-ad7e-54d9828e5669_1779289161.jpg	2026-05-22	2026-05-22	249
218	3	2026-05-20	106	t	4cace38f-e130-428f-ac22-329c1bbef37c_1779289696.jpg	2026-05-22	2026-05-22	250
219	3	2026-05-20	106	f	4cace38f-e130-428f-ac22-329c1bbef37c_1779289708.jpg	2026-05-22	2026-05-22	250
220	3	2026-05-20	106	t	b15d2b7d-04e0-4c02-910c-736fd1eee093_1779290043.jpg	2026-05-22	2026-05-22	251
221	3	2026-05-20	106	f	b15d2b7d-04e0-4c02-910c-736fd1eee093_1779290065.jpg	2026-05-22	2026-05-22	251
222	3	2026-05-21	37	t	0ee02cd0-b794-4d8f-a7ba-70fd29af2953_1779381026.jpg	2026-05-22	2026-05-22	252
223	3	2026-05-21	37	f	0ee02cd0-b794-4d8f-a7ba-70fd29af2953_1779381896.jpg	2026-05-22	2026-05-22	252
224	3	2026-05-21	37	t	4ae4a666-fe63-42b0-8b10-ba5e106f942b_1779382362.jpg	2026-05-22	2026-05-22	253
225	3	2026-05-21	37	f	4ae4a666-fe63-42b0-8b10-ba5e106f942b_1779382379.jpg	2026-05-22	2026-05-22	253
226	3	2026-05-21	37	t	1af682b2-2faf-4a7b-8ca4-fd2005967b77_1779382708.jpg	2026-05-22	2026-05-22	254
227	3	2026-05-21	37	f	1af682b2-2faf-4a7b-8ca4-fd2005967b77_1779382733.jpg	2026-05-22	2026-05-22	254
228	3	2026-05-21	37	t	0600c4eb-c3e2-436b-a15f-db5ee4ad32a9_1779382940.jpg	2026-05-22	2026-05-22	255
229	3	2026-05-21	37	f	0600c4eb-c3e2-436b-a15f-db5ee4ad32a9_1779382958.jpg	2026-05-22	2026-05-22	255
230	3	2026-05-21	37	t	77c978c1-9aac-4a96-8f11-7ebcd70f5855_1779383179.jpg	2026-05-22	2026-05-22	256
231	3	2026-05-21	37	f	77c978c1-9aac-4a96-8f11-7ebcd70f5855_1779383199.jpg	2026-05-22	2026-05-22	256
232	3	2026-05-21	37	t	8fda8f75-3455-4cd7-9d25-9536e84c54a3_1779384152.jpg	2026-05-22	2026-05-22	257
233	3	2026-05-21	37	f	8fda8f75-3455-4cd7-9d25-9536e84c54a3_1779384208.jpg	2026-05-22	2026-05-22	257
234	3	2026-05-21	37	t	26744b04-9cb6-4aac-816a-2b96e30a2671_1779384295.jpg	2026-05-22	2026-05-22	258
235	3	2026-05-21	37	f	26744b04-9cb6-4aac-816a-2b96e30a2671_1779384418.jpg	2026-05-22	2026-05-22	258
236	3	2026-05-21	37	t	d062a7e7-7099-416b-a924-0281272e09b8_1779384687.jpg	2026-05-22	2026-05-22	259
237	3	2026-05-21	37	f	d062a7e7-7099-416b-a924-0281272e09b8_1779384724.jpg	2026-05-22	2026-05-22	259
238	3	2026-05-21	37	t	22b89f80-40bb-4823-82ec-fca1fe3ebe73_1779384850.jpg	2026-05-22	2026-05-22	260
239	3	2026-05-21	37	f	22b89f80-40bb-4823-82ec-fca1fe3ebe73_1779384931.jpg	2026-05-22	2026-05-22	260
240	3	2026-05-21	37	t	952ec272-1bf5-4754-8ce5-581c711d9121_1779385075.jpg	2026-05-22	2026-05-22	261
241	3	2026-05-21	37	f	952ec272-1bf5-4754-8ce5-581c711d9121_1779385100.jpg	2026-05-22	2026-05-22	261
250	3	2026-05-22	37	t	20634b65-f9eb-43c8-95f2-7072f8ccbfd2_1779465815.jpg	2026-05-24	2026-05-24	268
244	3	2026-05-22	37	t	4ce0e403-76a9-417e-9a6c-b910dc90e6e9_1779463689.jpg	2026-05-24	2026-05-24	265
252	3	2026-05-22	37	t	95347f4c-65a0-4684-9bcd-278a731262bf_1779465948.jpg	2026-05-24	2026-05-24	269
248	3	2026-05-22	37	t	9d415420-267e-4b97-b531-b86ad6d8b607_1779465696.jpg	2026-05-24	2026-05-24	267
246	3	2026-05-22	37	t	ce3da67b-34db-48cd-ba4f-65cfb1cfe73f_1779465544.jpg	2026-05-24	2026-05-24	266
242	3	2026-05-22	37	t	dcbf55a4-bc17-4cab-9d0e-fa9614ec907a_1779463463.jpg	2026-05-24	2026-05-24	264
251	3	2026-05-22	37	f	20634b65-f9eb-43c8-95f2-7072f8ccbfd2_1779465860.jpg	2026-05-24	2026-05-24	268
245	3	2026-05-22	37	f	4ce0e403-76a9-417e-9a6c-b910dc90e6e9_1779463713.jpg	2026-05-24	2026-05-24	265
253	3	2026-05-22	37	f	95347f4c-65a0-4684-9bcd-278a731262bf_1779465956.jpg	2026-05-24	2026-05-24	269
249	3	2026-05-22	37	f	9d415420-267e-4b97-b531-b86ad6d8b607_1779465717.jpg	2026-05-24	2026-05-24	267
247	3	2026-05-22	37	f	ce3da67b-34db-48cd-ba4f-65cfb1cfe73f_1779465570.jpg	2026-05-24	2026-05-24	266
243	3	2026-05-22	37	f	dcbf55a4-bc17-4cab-9d0e-fa9614ec907a_1779463497.jpg	2026-05-24	2026-05-24	264
286	3	2026-05-22	37	t	00abd8e2-1fde-4d5d-9a92-7209c31f69fd_1779475004.jpg	2026-05-24	2026-05-24	286
290	3	2026-05-22	37	t	1ce86517-f004-4b62-883b-fda80aa055d4_1779475342.jpg	2026-05-24	2026-05-24	288
256	3	2026-05-22	37	t	29121901-a2bc-4b1c-9dc0-1a5fc7eaf32d_1779471877.jpg	2026-05-24	2026-05-24	271
294	3	2026-05-22	37	t	2b22035f-4222-42d1-9fdf-6d8e20d23011_1779475864.jpg	2026-05-24	2026-05-24	290
270	3	2026-05-22	37	t	3da734a4-f838-49a1-ab07-b93e908ba28f_1779473608.jpg	2026-05-24	2026-05-24	278
274	3	2026-05-22	37	t	6d85023d-f132-46f8-a569-04190f1332b7_1779473865.jpg	2026-05-24	2026-05-24	280
272	3	2026-05-22	37	t	6d93f2ce-1151-40fa-ad79-3b176e35fe0e_1779473735.jpg	2026-05-24	2026-05-24	279
264	3	2026-05-22	37	t	6fcc8ba0-00ad-43ca-8b7a-38ab6fec5d22_1779472798.jpg	2026-05-24	2026-05-24	275
276	3	2026-05-22	37	t	84b2803c-ac7b-4650-a461-a73913f2ae8b_1779474048.jpg	2026-05-24	2026-05-24	281
262	3	2026-05-22	37	t	8a219c6f-8212-472b-91d8-6b5fa911da64_1779472602.jpg	2026-05-24	2026-05-24	274
282	3	2026-05-22	37	t	949ff5da-f9b6-4911-a586-62f8295697bd_1779474737.jpg	2026-05-24	2026-05-24	284
292	3	2026-05-22	37	t	a5b86ae8-423d-42dd-bf40-3b30a23d1119_1779475573.jpg	2026-05-24	2026-05-24	289
278	3	2026-05-22	37	t	b056d171-a649-47ec-a3a8-1e7f7d52debf_1779474186.jpg	2026-05-24	2026-05-24	282
266	3	2026-05-22	37	t	b0f8244e-ec11-4eb3-a3bd-93599fdb93db_1779472979.jpg	2026-05-24	2026-05-24	276
258	3	2026-05-22	37	t	bceafc86-3001-4b56-8d1e-246019131fb3_1779472126.jpg	2026-05-24	2026-05-24	272
328	2	2026-05-29	47	f	6bd2207e-66f0-4ca4-8e86-239d83b6efb3_1780078178.jpg	2026-05-30	2026-05-30	139
280	3	2026-05-22	37	t	ea8edf93-dcfb-435c-879e-e42f682bd0e9_1779474604.jpg	2026-05-24	2026-05-24	283
260	3	2026-05-22	37	t	ecb34236-cb3a-4aa6-af1d-a275dfe73860_1779472297.jpg	2026-05-24	2026-05-24	273
288	3	2026-05-22	37	t	f5a1d10a-73c7-4380-ba2e-94629980311e_1779475232.jpg	2026-05-24	2026-05-24	287
254	3	2026-05-22	37	t	fa7557cc-2a28-4ead-9261-f0a7bf0851ac_1779466081.jpg	2026-05-24	2026-05-24	270
284	3	2026-05-22	37	t	fc693699-b96f-47b3-9519-76e7fbec5ff9_1779474876.jpg	2026-05-24	2026-05-24	285
287	3	2026-05-22	37	f	00abd8e2-1fde-4d5d-9a92-7209c31f69fd_1779475147.jpg	2026-05-24	2026-05-24	286
291	3	2026-05-22	37	f	1ce86517-f004-4b62-883b-fda80aa055d4_1779475380.jpg	2026-05-24	2026-05-24	288
257	3	2026-05-22	37	f	29121901-a2bc-4b1c-9dc0-1a5fc7eaf32d_1779471912.jpg	2026-05-24	2026-05-24	271
295	3	2026-05-22	37	f	2b22035f-4222-42d1-9fdf-6d8e20d23011_1779475886.jpg	2026-05-24	2026-05-24	290
271	3	2026-05-22	37	f	3da734a4-f838-49a1-ab07-b93e908ba28f_1779473651.jpg	2026-05-24	2026-05-24	278
275	3	2026-05-22	37	f	6d85023d-f132-46f8-a569-04190f1332b7_1779473967.jpg	2026-05-24	2026-05-24	280
273	3	2026-05-22	37	f	6d93f2ce-1151-40fa-ad79-3b176e35fe0e_1779473743.jpg	2026-05-24	2026-05-24	279
265	3	2026-05-22	37	f	6fcc8ba0-00ad-43ca-8b7a-38ab6fec5d22_1779472857.jpg	2026-05-24	2026-05-24	275
277	3	2026-05-22	37	f	84b2803c-ac7b-4650-a461-a73913f2ae8b_1779474069.jpg	2026-05-24	2026-05-24	281
263	3	2026-05-22	37	f	8a219c6f-8212-472b-91d8-6b5fa911da64_1779472615.jpg	2026-05-24	2026-05-24	274
283	3	2026-05-22	37	f	949ff5da-f9b6-4911-a586-62f8295697bd_1779474780.jpg	2026-05-24	2026-05-24	284
293	3	2026-05-22	37	f	a5b86ae8-423d-42dd-bf40-3b30a23d1119_1779475714.jpg	2026-05-24	2026-05-24	289
279	3	2026-05-22	37	f	b056d171-a649-47ec-a3a8-1e7f7d52debf_1779474206.jpg	2026-05-24	2026-05-24	282
267	3	2026-05-22	37	f	b0f8244e-ec11-4eb3-a3bd-93599fdb93db_1779473040.jpg	2026-05-24	2026-05-24	276
259	3	2026-05-22	37	f	bceafc86-3001-4b56-8d1e-246019131fb3_1779472169.jpg	2026-05-24	2026-05-24	272
269	3	2026-05-22	37	f	c23ba075-c3db-42f2-8538-53fb8016f2e0_1779473165.jpg	2026-05-24	2026-05-24	277
281	3	2026-05-22	37	f	ea8edf93-dcfb-435c-879e-e42f682bd0e9_1779474634.jpg	2026-05-24	2026-05-24	283
261	3	2026-05-22	37	f	ecb34236-cb3a-4aa6-af1d-a275dfe73860_1779472304.jpg	2026-05-24	2026-05-24	273
289	3	2026-05-22	37	f	f5a1d10a-73c7-4380-ba2e-94629980311e_1779475257.jpg	2026-05-24	2026-05-24	287
255	3	2026-05-22	37	f	fa7557cc-2a28-4ead-9261-f0a7bf0851ac_1779466152.jpg	2026-05-24	2026-05-24	270
285	3	2026-05-22	37	f	fc693699-b96f-47b3-9519-76e7fbec5ff9_1779474886.jpg	2026-05-24	2026-05-24	285
296	3	2026-05-27	41	f	6c48d7f8-e82a-44b4-b07f-1951137e8827_1779890074.jpg	2026-05-28	2026-05-30	298
301	3	2026-05-27	41	t	d6a6c1a4-8467-4436-978b-230eec0bd20d_1779893309.jpg	2026-05-28	2026-05-30	302
325	2	2026-05-28	55	f	8c542b0e-86bc-4c66-8f66-ff69e99d9d36_1780006591.jpg	2026-05-29	2026-05-30	303
326	2	2026-05-28	55	f	83bb93a1-b676-485c-85b7-60bd9ebe78fa_1780006908.jpg	2026-05-29	2026-05-30	304
335	3	2026-05-29	47	t	9d4bc17b-2871-4e61-92c1-9f392345110c_1780079211.jpg	2026-05-30	2026-05-30	309
334	3	2026-05-29	47	f	9d4bc17b-2871-4e61-92c1-9f392345110c_1780079193.jpg	2026-05-30	2026-05-30	309
268	3	2026-05-22	37	t	c23ba075-c3db-42f2-8538-53fb8016f2e0_1779473141.jpg	2026-05-24	2026-05-30	277
333	2	2026-05-29	47	t	f2f2d3c2-3d77-4871-b93a-d9bb04b1bb72_1780079019.jpg	2026-05-30	2026-05-30	141
327	2	2026-05-28	55	f	826b8088-6826-4b42-bae2-df1b630f6f2b_1780007544.jpg	2026-05-29	2026-05-30	307
332	2	2026-05-29	47	f	f2f2d3c2-3d77-4871-b93a-d9bb04b1bb72_1780078999.jpg	2026-05-30	2026-05-30	141
331	2	2026-05-29	47	t	363ab008-4204-4ea1-8cda-3a481cdc05d1_1780078565.jpg	2026-05-30	2026-05-30	140
330	2	2026-05-29	47	f	363ab008-4204-4ea1-8cda-3a481cdc05d1_1780078524.jpg	2026-05-30	2026-05-30	140
329	2	2026-05-29	47	f	6bd2207e-66f0-4ca4-8e86-239d83b6efb3_1780078214.jpg	2026-05-30	2026-05-30	139
309	2	2026-05-27	37	t	2f67916b-8331-40e0-aaee-611437eaebce_1779912006.jpg	2026-05-28	2026-05-28	146
310	2	2026-05-27	37	f	2f67916b-8331-40e0-aaee-611437eaebce_1779912065.jpg	2026-05-28	2026-05-28	146
311	2	2026-05-27	37	t	6e4ab54b-4d65-43df-b222-cce08b824bfa_1779912447.jpg	2026-05-28	2026-05-28	147
312	2	2026-05-27	37	f	6e4ab54b-4d65-43df-b222-cce08b824bfa_1779912463.jpg	2026-05-28	2026-05-28	147
313	2	2026-05-27	37	t	2e629725-b145-4b73-9c97-e1384d618ae9_1779912649.jpg	2026-05-28	2026-05-28	148
314	2	2026-05-27	37	f	2e629725-b145-4b73-9c97-e1384d618ae9_1779912665.jpg	2026-05-28	2026-05-28	148
315	2	2026-05-27	37	t	f8293fa2-a0e0-4e9a-98d7-16d23ecd409b_1779912869.jpg	2026-05-28	2026-05-28	149
35	2	2025-09-21	58	f	446c6cf8-8418-4b5c-8ff2-93ff0c81da6c_1758465618.jpg	2026-02-01	2026-05-08	22
40	2	2025-08-23	41	f	81ddc96a-86dc-4d5b-ba71-95088ea05a64_1755971659.jpg	2026-02-01	2026-05-08	28
41	2	2025-09-20	46	f	2b32668f-0e6c-47e1-afde-a91a668c5ce5_1758375271.jpg	2026-02-01	2026-05-08	28
43	2	2025-08-23	41	f	68318f99-f058-4f61-a3e8-2268106633c8_1755971801.jpg	2026-02-01	2026-05-08	29
44	2	2025-09-20	46	f	8624e75a-0413-467e-8d1f-48118816ac8c_1758375497.jpg	2026-02-01	2026-05-08	29
46	2	2025-08-23	41	f	9b40ddd7-0384-4d59-8c89-4e0378ff60df_1755972856.jpg	2026-02-01	2026-05-08	30
47	2	2025-09-20	46	f	cceb711b-184b-47a1-9bfe-45479d0a8fff_1758375704.jpg	2026-02-01	2026-05-08	30
48	2	2025-08-12	41	f	8b833c9b-2d45-4c91-bc22-dba1f21e1a98_1755026728.jpg	2026-02-01	2026-05-08	31
50	2	2025-08-23	41	f	f4f8a76f-a8a9-442c-9953-4ae61d583cfa_1755973248.jpg	2026-02-01	2026-05-08	31
51	2	2025-09-20	46	f	83604b60-06d1-4409-a507-67b657f5bea3_1758376126.jpg	2026-02-01	2026-05-08	31
53	2	2025-09-20	46	f	a9c12222-fe73-4bdf-930c-3a874930ffd6_1758376621.jpg	2026-02-01	2026-05-08	32
55	2	2025-08-23	41	f	51919098-03d8-468e-82bb-8315ca71e258_1755972271.jpg	2026-02-01	2026-05-08	33
56	2	2025-09-20	46	f	e087a879-501e-4652-aca1-562308bd8c06_1758377307.jpg	2026-02-01	2026-05-08	33
58	2	2025-09-20	46	f	8bf677eb-3815-4195-ba55-1c7d3ae95f7a_1758376864.jpg	2026-02-01	2026-05-08	34
59	2	2025-08-12	41	f	80bb7bb9-9660-4519-a0f3-b18ab9e57c6c_1755026606.jpg	2026-02-01	2026-05-08	35
60	2	2025-08-23	41	f	6c31b559-9f63-48e4-b7b8-257f72c9d9e5_1755972975.jpg	2026-02-01	2026-05-08	35
62	2	2025-09-20	46	f	d51d2857-3be2-4658-9356-258871cfe522_1758375880.jpg	2026-02-01	2026-05-08	35
64	2	2025-09-20	46	f	3082a348-cbc7-4b5c-84af-ff1ea5d68e30_1758377729.jpg	2026-02-01	2026-05-08	36
65	2	2025-08-23	41	f	664d1d03-4d0e-4def-9d6d-6454cedaee3e_1755971328.jpg	2026-02-01	2026-05-08	37
67	2	2025-09-20	46	f	d6970455-1298-46bd-99c9-945efcef4b82_1758378584.jpg	2026-02-01	2026-05-08	37
69	2	2025-09-20	46	f	5b8919cf-9d26-4bc4-a6e5-72bf028f4bc4_1758377478.jpg	2026-02-01	2026-05-08	38
71	2	2025-09-20	46	f	9fa80cfa-444b-43fa-bf16-105dc97095ca_1758378730.jpg	2026-02-01	2026-05-08	39
73	2	2025-09-20	46	f	778976a0-5354-4cb0-9c2b-53b8e8ed35b8_1758377148.jpg	2026-02-01	2026-05-08	40
74	2	2025-08-13	41	f	f0a9aaad-4dc2-4bfe-b8f2-741638b6a361_1755026306.jpg	2026-02-01	2026-05-08	41
36	2	2025-09-10	58	f	807b5e8c-5826-491c-9403-9bf15e7d4fa1_1757286353.jpg	2026-02-01	2026-05-08	23
38	2	2025-09-21	58	f	91bac597-e0c1-460c-a17d-d2b3f9234c87_1758465818.jpg	2026-02-01	2026-05-08	23
21	2	2025-08-23	41	t	066c59fb-0a0d-46a7-9d00-c7a2172e1ab3_1755976378.jpg	2026-02-01	2026-05-08	16
54	2	2025-08-23	41	t	51919098-03d8-468e-82bb-8315ca71e258_1755972256.jpg	2026-02-01	2026-05-08	33
34	2	2025-09-07	58	f	1180cd85-2447-4f49-9a9c-2d8eead5e5eb_1757286227.jpg	2026-02-01	2026-05-08	22
52	2	2025-08-23	41	t	55f9eaa8-7f63-43e7-b509-b00611170757_1755973428.jpg	2026-02-01	2026-05-08	32
75	2	2025-08-23	41	t	5d7e4103-194a-45a6-bb10-1f8d9d566420_1755971908.jpg	2026-02-01	2026-05-08	41
72	2	2025-08-23	41	t	641f0c42-ab39-41be-9dd3-243d4245afd0_1755972376.jpg	2026-02-01	2026-05-08	40
66	2	2025-08-23	41	t	664d1d03-4d0e-4def-9d6d-6454cedaee3e_1755971342.jpg	2026-02-01	2026-05-08	37
42	2	2025-08-23	41	t	68318f99-f058-4f61-a3e8-2268106633c8_1755971783.jpg	2026-02-01	2026-05-08	29
61	2	2025-08-23	41	t	6c31b559-9f63-48e4-b7b8-257f72c9d9e5_1755973121.jpg	2026-02-01	2026-05-08	35
68	2	2025-08-23	41	t	71e76e6d-14ab-46ae-b993-9fd721c9d72b_1755972144.jpg	2026-02-01	2026-05-08	38
57	2	2025-08-23	41	t	744daf4c-8849-4854-aee0-1878fe2d0c0e_1755973595.jpg	2026-02-01	2026-05-08	34
16	2	2025-08-23	41	t	915609da-80df-41f9-b76a-6b8d0afa90c1_1755975892.jpg	2026-02-01	2026-05-08	14
8	2	2025-08-13	41	f	3c0b3ac6-0e43-421a-91a6-8a48f6cc56f6_1755023838.jpg	2026-02-01	2026-05-08	12
10	2	2025-08-23	41	f	b82709cb-9828-444a-9ae0-c59d5da8d641_1755976794.jpg	2026-02-01	2026-05-08	12
11	2	2025-09-20	46	f	d5eb671f-3191-4194-9ec9-0277d6d8c465_1758383677.jpg	2026-02-01	2026-05-08	12
12	2	2025-08-13	41	f	42c4162d-ba2d-4147-86d7-d181170c6c56_1755023602.jpg	2026-02-01	2026-05-08	13
14	2	2025-09-20	46	f	0f57b8c8-44a0-44c7-a545-9d93a3b8ef94_1758383100.jpg	2026-02-01	2026-05-08	13
15	2	2025-08-13	41	f	8f54d9d2-32b9-4866-9260-fee961a2f6b5_1755022930.jpg	2026-02-01	2026-05-08	14
297	3	2026-05-27	41	t	8d04fe8d-9279-4a3a-bbf0-5ee7b385b848_1779890833.jpg	2026-05-28	2026-05-30	299
298	3	2026-05-27	41	f	8d04fe8d-9279-4a3a-bbf0-5ee7b385b848_1779890842.jpg	2026-05-28	2026-05-30	299
299	3	2026-05-27	41	t	ec520611-bbfa-4703-8afc-1d4e7e807615_1779892018.jpg	2026-05-28	2026-05-30	300
300	3	2026-05-27	41	t	83c5607c-defa-4ed8-859b-04aafe8c873a_1779892633.jpg	2026-05-28	2026-05-30	301
302	3	2026-05-27	55	f	45c1a451-fe30-41df-a925-52e61151cff9_1779919980.jpg	2026-05-28	2026-05-30	303
303	3	2026-05-27	55	f	45c1a451-fe30-41df-a925-52e61151cff9_1779920022.jpg	2026-05-28	2026-05-30	303
304	3	2026-05-27	55	f	5a9ca4d9-36f9-46c4-8203-98f6839cf533_1779920194.jpg	2026-05-28	2026-05-30	304
305	3	2026-05-27	55	f	14ed9f20-0b1d-4273-a3db-abffb088d0bd_1779920341.jpg	2026-05-28	2026-05-30	305
306	3	2026-05-27	55	f	1761f44a-528d-48fb-a097-ccf27cbbd0c0_1779920474.jpg	2026-05-28	2026-05-30	306
307	3	2026-05-27	55	f	dc540131-f1d0-4384-9887-9bd6fba68aa9_1779920602.jpg	2026-05-28	2026-05-30	307
308	3	2026-05-27	55	f	e7f5b16a-b5d5-458b-bffc-91a576a92685_1779920748.jpg	2026-05-28	2026-05-30	308
1	2	2025-10-03	41	f	880f6b62-2a5b-4ee1-a857-7750edb5d22e_1759506408.jpg	2026-02-01	2026-05-30	4
3	2	2025-11-19	41	t	647b9c5b-77d2-498b-90fc-407d96fe1d43_1763583019.jpg	2026-02-01	2026-05-30	1
27	2	2025-08-27	46	t	92d0418f-e988-4e18-aa2e-f4ec2aac5fd9_1756329660.jpg	2026-02-01	2026-05-08	19
45	2	2025-08-23	41	t	9b40ddd7-0384-4d59-8c89-4e0378ff60df_1755972843.jpg	2026-02-01	2026-05-08	30
13	2	2025-08-23	41	t	af28c114-9701-47b6-aba0-aff48ea7cf40_1755976486.jpg	2026-02-01	2026-05-08	13
63	2	2025-08-23	41	t	b794b042-3beb-42ae-b52c-ea003a7b9c45_1755972030.jpg	2026-02-01	2026-05-08	36
9	2	2025-08-23	41	t	b82709cb-9828-444a-9ae0-c59d5da8d641_1755976762.jpg	2026-02-01	2026-05-08	12
28	2	2025-08-29	46	t	c52afa06-304b-4c26-8005-6a65a6322c0b_1756329983.jpg	2026-02-01	2026-05-08	20
23	2	2025-08-12	41	t	c53ac1c3-1fb4-4dc3-9670-a7e728f22c7e_1755023111.jpg	2026-02-01	2026-05-08	17
26	2	2025-08-27	41	t	c861ad3a-aa98-4c57-a4a1-e8d1829dea13_1756329851.jpg	2026-02-01	2026-05-08	18
6	2	2025-11-19	41	t	cb7785ed-2b36-46af-9258-d248e8184972_1763583145.jpg	2026-02-01	2026-05-08	3
24	2	2025-08-23	41	t	e2bda8b2-1246-458d-ba91-0bdc375f3d77_1755976021.jpg	2026-02-01	2026-05-08	17
18	2	2025-08-14	41	t	e7cec417-694e-49b2-b4c9-a7aa801c3cfa_1755023712.jpg	2026-02-01	2026-05-08	15
49	2	2025-08-23	41	t	f4f8a76f-a8a9-442c-9953-4ae61d583cfa_1755973226.jpg	2026-02-01	2026-05-08	31
70	2	2025-08-23	41	t	fd9ae15f-2905-4d47-a23d-a18db2872944_1755971188.jpg	2026-02-01	2026-05-08	39
4	2	2025-11-19	41	f	ed45b058-aa0c-4fa5-845b-3873ae3bbdb2_1763582909.jpg	2026-02-01	2026-05-08	2
78	2	2025-08-24	46	f	2f357923-e81a-4ad8-80d7-6d2991dfc15f_1756066542.jpg	2026-02-01	2026-05-08	42
79	2	2025-09-23	46	f	560c4b3b-a4ca-4635-821e-3a5d3eff9e46_1758642092.jpg	2026-02-01	2026-05-08	42
81	2	2025-08-24	46	f	2baf2342-b9ac-49dc-bfa0-76d69770b14f_1756066410.jpg	2026-02-01	2026-05-08	43
82	2	2025-09-23	46	f	abc64509-40b7-44e8-a07c-c4761ab91850_1758641689.jpg	2026-02-01	2026-05-08	43
83	2	2025-09-23	46	f	abc64509-40b7-44e8-a07c-c4761ab91850_1758641744.jpg	2026-02-01	2026-05-08	43
85	2	2025-08-24	46	f	64a6bc9c-1305-44f8-b44c-6199223b6e97_1756066242.jpg	2026-02-01	2026-05-08	44
86	2	2025-09-23	46	f	5a63b767-c388-4e16-a807-22d67df464a8_1758641401.jpg	2026-02-01	2026-05-08	44
88	2	2025-08-24	46	f	48345538-255b-4bdd-9890-778360b67bea_1756065486.jpg	2026-02-01	2026-05-08	45
89	2	2025-09-23	46	f	ebfecf3e-74f9-497a-87a6-2879cd9acf95_1758641176.jpg	2026-02-01	2026-05-08	45
91	2	2025-08-24	46	f	adeab66d-ed7c-4579-b975-35d79ae5c113_1756065174.jpg	2026-02-01	2026-05-08	46
92	2	2025-09-23	46	f	80e02249-8767-4082-a86a-7476680963d7_1758640933.jpg	2026-02-01	2026-05-08	46
101	2	2025-08-25	41	f	ed9d8c86-4670-4126-a91e-b0b34ad7b17d_1756066463.jpg	2026-02-01	2026-05-08	49
76	2	2025-09-20	46	f	bce7f6b8-dfd1-4b87-9cef-6ef123b290fa_1758378050.jpg	2026-02-01	2026-05-08	41
102	2	2025-08-10	41	f	4ee50a6a-c794-4828-8fc5-4897672a7b12_1754786079.jpg	2026-02-01	2026-05-08	50
103	2	2025-08-25	41	f	c21a2420-2c04-412c-a55d-146c37bd1c9f_1756066602.jpg	2026-02-01	2026-05-08	50
104	2	2025-08-12	41	f	1ce0b482-4183-4e59-b93a-95d773a0e925_1754786002.jpg	2026-02-01	2026-05-08	51
105	2	2025-08-25	41	f	0b14c203-814b-4151-95e9-6411d673dea8_1756068178.jpg	2026-02-01	2026-05-08	51
106	2	2025-08-25	41	f	2793ee86-6478-4e64-bc65-c109eaaf5cf3_1756066705.jpg	2026-02-01	2026-05-08	51
107	2	2025-08-10	41	f	da235349-05b7-4bdc-aecc-ed08440181c1_1754785923.jpg	2026-02-01	2026-05-08	52
108	2	2025-08-25	41	f	8f1edab9-b480-4b64-8e54-fd06577545d7_1756065985.jpg	2026-02-01	2026-05-08	52
109	2	2025-08-12	41	f	e97e2f51-bdcd-48fc-a0a6-d7dcbda5ad74_1754785721.jpg	2026-02-01	2026-05-08	53
110	2	2025-08-25	41	f	66b7c4a0-d100-4cb5-9475-1cbf1265f705_1756066146.jpg	2026-02-01	2026-05-08	53
111	2	2025-08-12	41	f	d61e792e-13ae-48ca-93cd-a9c34fb1d1f5_1754786206.jpg	2026-02-01	2026-05-08	54
112	2	2025-08-25	41	f	ee366fbe-e353-44f1-943c-1cb363fe8e2e_1756067587.jpg	2026-02-01	2026-05-08	54
113	2	2025-08-25	41	f	ee366fbe-e353-44f1-943c-1cb363fe8e2e_1756067633.jpg	2026-02-01	2026-05-08	54
114	2	2025-08-12	41	f	5f03f9bf-713c-434d-8ca2-eb10f80c215b_1754786269.jpg	2026-02-01	2026-05-08	55
115	2	2025-08-25	41	f	e310563e-30c7-4707-91c0-e342af27a518_1756067451.jpg	2026-02-01	2026-05-08	55
116	2	2025-08-12	41	f	a7fe9980-8fa9-4bef-b860-e44da1c81504_1754786352.jpg	2026-02-01	2026-05-08	56
117	2	2025-08-25	41	f	e7bd208f-8a76-4a4e-a9cd-de31f12c42bd_1756067312.jpg	2026-02-01	2026-05-08	56
118	2	2025-08-10	41	f	c924825b-b1b6-446b-b05b-96f1e9eed294_1754786399.jpg	2026-02-01	2026-05-08	57
119	2	2025-08-25	41	f	4c0c64f3-d223-42aa-9ba3-0db22b489cad_1756067150.jpg	2026-02-01	2026-05-08	57
121	2	2025-09-22	54	f	50351ce8-0921-499d-a7d3-6c57a1d8a915_1758565131.jpg	2026-02-01	2026-05-08	58
123	2	2025-09-22	54	f	cfd25270-2de5-4119-a387-f6fce6ba5811_1758565273.jpg	2026-02-01	2026-05-08	59
125	2	2025-09-22	54	f	b55d96b1-6e5b-46f7-b7be-d0f2297d096e_1758564778.jpg	2026-02-01	2026-05-08	60
127	2	2025-09-22	54	f	ce84759d-f887-4d19-8ebb-3e6d7bcb4bec_1758564996.jpg	2026-02-01	2026-05-08	61
129	2	2025-09-22	55	f	754b6631-b6d2-4ae6-b3fd-55d23598fd58_1758562645.jpg	2026-02-01	2026-05-08	62
131	2	2025-09-22	55	f	461b1bc8-19c1-4a49-9a9a-cd4558b2fcf4_1758562864.jpg	2026-02-01	2026-05-08	63
133	2	2025-09-22	54	f	20eade62-6aa5-4e55-bfb2-7def2ff23dc5_1758562190.jpg	2026-02-01	2026-05-08	64
135	2	2025-09-22	54	f	79e6bc87-8406-431b-a4a7-6a9eaffda14e_1758561839.jpg	2026-02-01	2026-05-08	65
137	2	2025-09-22	54	f	555a57cd-51de-435c-aabe-3d7a17026e57_1758563541.jpg	2026-02-01	2026-05-08	66
139	2	2025-09-22	55	f	8ad59d26-45c6-477d-8083-86dcea565ebf_1758563019.jpg	2026-02-01	2026-05-08	67
141	2	2025-08-30	46	f	c08ad00d-b339-4d17-a0e1-84ee6cb316c6_1756575480.jpg	2026-02-01	2026-05-08	68
142	2	2025-09-22	54	f	0533f8a6-dc4d-4c01-a728-07280a484562_1758562347.jpg	2026-02-01	2026-05-08	68
144	2	2025-09-22	54	f	42f8c3a9-6188-4a74-bfc3-edfc2f1a6587_1758563367.jpg	2026-02-01	2026-05-08	69
146	2	2025-09-22	55	f	958359a9-71cf-4e0c-8b9e-46932c75ef7b_1758563202.jpg	2026-02-01	2026-05-08	70
148	2	2025-09-22	54	f	e2c9c665-cd21-432d-bd80-1415ae3a0174_1758561973.jpg	2026-02-01	2026-05-08	71
150	2	2025-09-22	55	f	46e646b5-2ed3-46b9-8fa2-1ca04e72f8df_1758564150.jpg	2026-02-01	2026-05-08	72
80	2	2025-08-24	46	t	2baf2342-b9ac-49dc-bfa0-76d69770b14f_1756066397.jpg	2026-02-01	2026-05-08	43
136	2	2025-08-30	46	t	2dc6b0b6-8f0e-41bd-a84a-ccf18445d8fd_1756574974.jpg	2026-02-01	2026-05-08	66
77	2	2025-08-24	46	t	2f357923-e81a-4ad8-80d7-6d2991dfc15f_1756066525.jpg	2026-02-01	2026-05-08	42
143	2	2025-08-30	46	t	39adcc03-0c02-43ff-9ebe-bd2278191899_1756574086.jpg	2026-02-01	2026-05-08	69
87	2	2025-08-24	46	t	48345538-255b-4bdd-9890-778360b67bea_1756065446.jpg	2026-02-01	2026-05-08	45
130	2	2025-08-30	46	t	48d9dab8-c0a7-4ac5-a0f3-1737a20dfb7c_1756573971.jpg	2026-02-01	2026-05-08	63
128	2	2025-08-30	46	t	50bf8c7a-2b22-4cab-9142-e056866656c8_1756573711.jpg	2026-02-01	2026-05-08	62
132	2	2025-08-30	46	t	5358cf8c-381c-4163-aab1-ced0de7ac1ac_1756575679.jpg	2026-02-01	2026-05-08	64
93	2	2025-08-24	46	t	572a95e8-8899-4d76-9d05-292666ec9718_1756064949.jpg	2026-02-01	2026-05-08	47
84	2	2025-08-24	46	t	64a6bc9c-1305-44f8-b44c-6199223b6e97_1756066119.jpg	2026-02-01	2026-05-08	44
149	2	2025-08-30	46	t	6797d4a2-666d-49c8-8bd1-1474f4fa4fdb_1756578667.jpg	2026-02-01	2026-05-08	72
134	2	2025-08-30	46	t	68bf6b47-2ec0-4488-8641-b04463ec7996_1756576013.jpg	2026-02-01	2026-05-08	65
126	2	2025-08-30	46	t	738efb65-2dfe-4c6d-82a9-1bfe58c4acf0_1756578104.jpg	2026-02-01	2026-05-08	61
120	2	2025-08-30	46	t	904f29e4-d15d-45eb-9a95-1ff070d1b62d_1756577776.jpg	2026-02-01	2026-05-08	58
96	2	2025-08-24	46	t	a1478222-49c4-4377-afc9-cef9508d987c_1756067483.jpg	2026-02-01	2026-05-08	48
124	2	2025-08-30	46	t	ac88c9e7-eb66-44e3-8262-92c6d867a6f6_1756578296.jpg	2026-02-01	2026-05-08	60
90	2	2025-08-24	46	t	adeab66d-ed7c-4579-b975-35d79ae5c113_1756065138.jpg	2026-02-01	2026-05-08	46
140	2	2025-08-30	46	t	c08ad00d-b339-4d17-a0e1-84ee6cb316c6_1756575376.jpg	2026-02-01	2026-05-08	68
138	2	2025-08-30	46	t	dfbc7790-66d5-4993-a432-4e77c189f9f0_1756574554.jpg	2026-02-01	2026-05-08	67
145	2	2025-08-30	46	t	e8db9679-a3d5-4ae2-92dc-f03dce8a0a92_1756574281.jpg	2026-02-01	2026-05-08	70
122	2	2025-08-30	46	t	f14918d8-b52a-4622-872d-ab014a947ac0_1756577998.jpg	2026-02-01	2026-05-08	59
152	2	2025-09-22	55	f	a0e169a3-1489-4355-b74e-30fe2c7aba84_1758564276.jpg	2026-02-01	2026-05-08	73
154	2	2025-09-22	54	f	dc19680b-ae1e-4b1f-8405-6f99b1e2ce5f_1758563815.jpg	2026-02-01	2026-05-08	74
156	2	2025-09-22	55	f	21049fdf-b751-4dc3-9689-97fd5767602a_1758564400.jpg	2026-02-01	2026-05-08	75
158	2	2025-09-22	54	f	abaaba02-8fa7-4639-852d-a0031ba5ae96_1758563676.jpg	2026-02-01	2026-05-08	76
160	2	2025-09-22	55	f	1c64566c-e41d-4d80-a836-b546bebf053c_1758564005.jpg	2026-02-01	2026-05-08	77
161	2	2025-10-05	42	f	db76b0f0-a1a5-11f0-be56-8b819a5c69df_1759639585.jpg	2026-02-01	2026-05-08	79
37	2	2025-09-10	58	f	807b5e8c-5826-491c-9403-9bf15e7d4fa1_1757286379.jpg	2026-02-01	2026-05-08	23
147	2	2025-08-30	46	t	22c03993-274a-4007-9d85-4a64aa2fc005_1756575843.jpg	2026-02-01	2026-05-08	71
157	2	2025-08-30	46	t	49f58f5e-6fe7-4f17-ac51-73d7a1e30caa_1756574833.jpg	2026-02-01	2026-05-08	76
39	2	2025-08-23	41	t	81ddc96a-86dc-4d5b-ba71-95088ea05a64_1755971628.jpg	2026-02-01	2026-05-08	28
159	2	2025-08-30	46	t	87689870-8031-4930-83aa-55dab946631e_1756579546.jpg	2026-02-01	2026-05-08	77
155	2	2025-08-30	46	t	8c030381-493a-4002-9f8f-2d6b1365f03b_1756579429.jpg	2026-02-01	2026-05-08	75
100	2	2025-08-10	41	t	b6516454-01a8-4c59-b49b-a8d5bc216762_1754786156.jpg	2026-02-01	2026-05-08	49
153	2	2025-08-30	46	t	bbda471f-2ab2-4981-9c4b-c3194a7f614c_1756575171.jpg	2026-02-01	2026-05-08	74
151	2	2025-08-30	46	t	dc930039-1126-47bc-8303-f7d7ec64f422_1756579167.jpg	2026-02-01	2026-05-08	73
2	2	2025-10-03	41	f	880f6b62-2a5b-4ee1-a857-7750edb5d22e_1759506443.jpg	2026-02-01	2026-05-08	4
7	2	2025-11-19	41	f	cb7785ed-2b36-46af-9258-d248e8184972_1763583157.jpg	2026-02-01	2026-05-08	3
17	2	2025-09-20	46	f	b3117852-3f3e-40e8-a469-a048314ce54f_1758382249.jpg	2026-02-01	2026-05-08	14
19	2	2025-09-20	46	f	be711900-58fa-4406-a62b-856e2240f930_1758383373.jpg	2026-02-01	2026-05-08	15
20	2	2025-08-13	41	f	4b8c2a90-0890-4a3d-8951-93043b02a8b1_1755023465.jpg	2026-02-01	2026-05-08	16
22	2	2025-09-20	46	f	6cb7fc67-03fb-422f-bdb6-57de54e932a9_1758383948.jpg	2026-02-01	2026-05-08	16
25	2	2025-09-20	46	f	6089fd53-27b5-4a99-b169-7bc6bea5bb92_1758382576.jpg	2026-02-01	2026-05-08	17
29	2	2025-09-07	58	f	2917289e-7598-49d4-8026-4d1da6e30492_1757285174.jpg	2026-02-01	2026-05-08	21
30	2	2025-09-07	58	f	2917289e-7598-49d4-8026-4d1da6e30492_1757285210.jpg	2026-02-01	2026-05-08	21
31	2	2025-09-14	58	f	f8f23c8e-e9e4-46cf-ad3d-30cf1dca0ca3_1757857221.jpg	2026-02-01	2026-05-08	21
32	2	2025-09-21	58	f	7d047667-30b7-4a00-901e-dc51ca15c7fb_1758465277.jpg	2026-02-01	2026-05-08	21
33	2	2025-09-07	58	f	1180cd85-2447-4f49-9a9c-2d8eead5e5eb_1757286173.jpg	2026-02-01	2026-05-08	22
94	2	2025-08-24	46	f	572a95e8-8899-4d76-9d05-292666ec9718_1756065024.jpg	2026-02-01	2026-05-08	47
95	2	2025-09-23	46	f	7df93bf6-f50b-4c7a-b72b-939891a30150_1758640702.jpg	2026-02-01	2026-05-08	47
97	2	2025-08-24	46	f	a1478222-49c4-4377-afc9-cef9508d987c_1756067500.jpg	2026-02-01	2026-05-08	48
98	2	2025-09-23	46	f	8a3fb8ed-2d7d-46e9-a5ee-5ce5fddc0564_1758642335.jpg	2026-02-01	2026-05-08	48
99	2	2025-09-23	46	f	8a3fb8ed-2d7d-46e9-a5ee-5ce5fddc0564_1758642355.jpg	2026-02-01	2026-05-08	48
316	2	2026-05-27	37	f	f8293fa2-a0e0-4e9a-98d7-16d23ecd409b_1779912888.jpg	2026-05-28	2026-05-28	149
319	2	2026-05-27	37	t	fcd8716f-8281-4d83-a238-17bb1bbf01b8_1779913032.jpg	2026-05-28	2026-05-28	150
320	2	2026-05-27	37	f	fcd8716f-8281-4d83-a238-17bb1bbf01b8_1779913070.jpg	2026-05-28	2026-05-28	150
321	2	2026-05-27	37	t	ad6f4677-7857-4e47-a114-b878345ba91a_1779913235.jpg	2026-05-28	2026-05-28	151
322	2	2026-05-27	37	f	ad6f4677-7857-4e47-a114-b878345ba91a_1779913248.jpg	2026-05-28	2026-05-28	151
323	2	2026-05-27	37	t	f5365606-dfa5-48b9-a98a-9afe7abf8b97_1779913421.jpg	2026-05-28	2026-05-28	152
324	2	2026-05-27	37	f	f5365606-dfa5-48b9-a98a-9afe7abf8b97_1779913435.jpg	2026-05-28	2026-05-28	152
339	3	2026-05-29	47	f	d65f77e1-e24c-4609-aca4-2e21d9d8ce60_1780079468.jpg	2026-05-30	2026-05-30	311
338	3	2026-05-29	47	t	d65f77e1-e24c-4609-aca4-2e21d9d8ce60_1780079452.jpg	2026-05-30	2026-05-30	311
337	3	2026-05-29	47	f	8411c8c7-d635-4b91-bf3d-c7e70994d74a_1780079348.jpg	2026-05-30	2026-05-30	310
336	3	2026-05-29	47	t	8411c8c7-d635-4b91-bf3d-c7e70994d74a_1780079334.jpg	2026-05-30	2026-05-30	310
341	3	2026-05-30	47	t	268587bc-24db-46a4-9e92-71426018e139_1780168867.jpg	2026-06-03	2026-06-03	312
342	3	2026-05-30	47	f	0276a527-80db-40ae-84ad-3f95aa4b785b_1780169059.jpg	2026-06-03	2026-06-03	313
343	3	2026-05-30	47	t	0276a527-80db-40ae-84ad-3f95aa4b785b_1780169075.jpg	2026-06-03	2026-06-03	313
374	2	2026-05-30	47	t	e08603c0-d65a-46da-b606-0bca76c4642f_1780169338.jpg	2026-06-03	2026-06-03	111
375	2	2026-05-30	47	f	e08603c0-d65a-46da-b606-0bca76c4642f_1780169350.jpg	2026-06-03	2026-06-03	111
376	2	2026-05-30	47	t	d74df9c3-121f-4ccc-b947-2e6020b82606_1780169973.jpg	2026-06-03	2026-06-03	113
377	2	2026-05-30	47	f	d74df9c3-121f-4ccc-b947-2e6020b82606_1780169989.jpg	2026-06-03	2026-06-03	113
378	2	2026-05-30	47	t	16590b93-0543-410e-9c52-d33e48f26e97_1780170129.jpg	2026-06-03	2026-06-03	114
379	2	2026-05-30	47	f	16590b93-0543-410e-9c52-d33e48f26e97_1780170148.jpg	2026-06-03	2026-06-03	114
380	2	2026-05-30	47	t	e0d9b564-1017-40d0-8d69-ee831be956a5_1780170332.jpg	2026-06-03	2026-06-03	115
381	2	2026-05-30	47	f	e0d9b564-1017-40d0-8d69-ee831be956a5_1780170348.jpg	2026-06-03	2026-06-03	115
349	3	2026-05-30	47	f	14e3d401-050f-447d-b161-397925adab23_1780170627.jpg	2026-06-03	2026-06-03	316
350	3	2026-05-30	47	t	514590fa-bf56-4ee7-acdf-f6d70701acec_1780170714.jpg	2026-06-03	2026-06-03	317
351	3	2026-05-30	47	f	514590fa-bf56-4ee7-acdf-f6d70701acec_1780170728.jpg	2026-06-03	2026-06-03	317
352	3	2026-05-30	47	t	a8653f77-f54e-42cf-963a-7ac3c897bfee_1780171382.jpg	2026-06-03	2026-06-03	318
353	3	2026-05-30	47	f	a8653f77-f54e-42cf-963a-7ac3c897bfee_1780171397.jpg	2026-06-03	2026-06-03	318
354	3	2026-05-30	47	t	d2819bab-72ac-4b02-a346-06a62eaea609_1780171580.jpg	2026-06-03	2026-06-03	319
355	3	2026-05-30	47	f	d2819bab-72ac-4b02-a346-06a62eaea609_1780171592.jpg	2026-06-03	2026-06-03	319
356	3	2026-05-30	47	t	e9a11ae5-d798-445d-b5e6-62af56885548_1780171714.jpg	2026-06-03	2026-06-03	320
357	3	2026-05-30	47	f	e9a11ae5-d798-445d-b5e6-62af56885548_1780171728.jpg	2026-06-03	2026-06-03	320
358	3	2026-05-30	47	t	f03a223d-4a23-4dda-864c-5159dc8c95bb_1780171826.jpg	2026-06-03	2026-06-03	321
359	3	2026-05-30	47	f	f03a223d-4a23-4dda-864c-5159dc8c95bb_1780171838.jpg	2026-06-03	2026-06-03	321
360	3	2026-05-30	47	t	48668b1e-b2ba-40c4-a26f-932a0dbe9fb4_1780171955.jpg	2026-06-03	2026-06-03	322
361	3	2026-05-30	47	f	48668b1e-b2ba-40c4-a26f-932a0dbe9fb4_1780171969.jpg	2026-06-03	2026-06-03	322
362	3	2026-05-30	47	t	35f4eb92-aa27-42ab-8559-75a92b4c8a68_1780172073.jpg	2026-06-03	2026-06-03	323
363	3	2026-05-30	47	f	35f4eb92-aa27-42ab-8559-75a92b4c8a68_1780172092.jpg	2026-06-03	2026-06-03	323
364	3	2026-05-30	47	t	95600a36-bcf3-4c52-b8da-f47bef9fd4b6_1780172257.jpg	2026-06-03	2026-06-03	324
365	3	2026-05-30	47	f	95600a36-bcf3-4c52-b8da-f47bef9fd4b6_1780172272.jpg	2026-06-03	2026-06-03	324
366	3	2026-05-30	47	t	a8557d6b-3a2e-4b20-9928-2384bab1f265_1780172384.jpg	2026-06-03	2026-06-03	325
367	3	2026-05-30	47	f	a8557d6b-3a2e-4b20-9928-2384bab1f265_1780172401.jpg	2026-06-03	2026-06-03	325
368	3	2026-05-30	47	t	7640ee84-1dc5-41a3-a0a8-d71773b0c4a6_1780172496.jpg	2026-06-03	2026-06-03	326
369	3	2026-05-30	47	f	7640ee84-1dc5-41a3-a0a8-d71773b0c4a6_1780172514.jpg	2026-06-03	2026-06-03	326
370	3	2026-05-30	47	t	3d93303f-3c87-4094-8de5-8d9c100a9775_1780172628.jpg	2026-06-03	2026-06-03	327
371	3	2026-05-30	47	f	3d93303f-3c87-4094-8de5-8d9c100a9775_1780172640.jpg	2026-06-03	2026-06-03	327
372	3	2026-05-30	47	t	cc95b027-8550-423e-ba0c-8901a493eb40_1780172808.jpg	2026-06-03	2026-06-03	328
373	3	2026-05-30	47	f	cc95b027-8550-423e-ba0c-8901a493eb40_1780172821.jpg	2026-06-03	2026-06-03	328
340	3	2026-05-30	47	f	268587bc-24db-46a4-9e92-71426018e139_1780168846.jpg	2026-06-03	2026-06-03	312
344	3	2026-05-30	47	t	356371c8-f496-43ba-8426-529100c97def_1780169466.jpg	2026-06-03	2026-06-03	314
345	3	2026-05-30	47	f	356371c8-f496-43ba-8426-529100c97def_1780169481.jpg	2026-06-03	2026-06-03	314
346	3	2026-05-30	47	t	d6e5dad8-38ee-462f-ad48-3bd892754c0d_1780170506.jpg	2026-06-03	2026-06-03	315
347	3	2026-05-30	47	f	d6e5dad8-38ee-462f-ad48-3bd892754c0d_1780170519.jpg	2026-06-03	2026-06-03	315
348	3	2026-05-30	47	t	14e3d401-050f-447d-b161-397925adab23_1780170613.jpg	2026-06-03	2026-06-03	316
382	3	2026-06-03	85	f	3a689de7-4275-4d6d-9c0e-0e0582da6898_1780517405.jpg	2026-06-07	2026-06-07	329
383	3	2026-06-03	85	f	b92bd9e5-1d7c-4d6a-8142-f97882d69a05_1780519534.jpg	2026-06-07	2026-06-07	330
384	3	2026-06-03	85	f	e5285b76-1959-4f29-bdd4-c7fd53510dfc_1780519786.jpg	2026-06-07	2026-06-07	331
385	3	2026-06-03	85	f	26166b54-f1dd-4038-8a5b-0c1a7f12b742_1780520005.jpg	2026-06-07	2026-06-07	332
386	3	2026-06-03	85	f	b4105f15-94fd-465f-b9e8-224117008875_1780520217.jpg	2026-06-07	2026-06-07	333
387	3	2026-06-03	85	f	2e051a8f-8fde-44e9-892a-e1b646b47d9d_1780520540.jpg	2026-06-07	2026-06-07	334
388	3	2026-06-03	85	f	b0056474-db4f-4b66-b3fe-9a1015d0d069_1780520734.jpg	2026-06-07	2026-06-07	335
389	3	2026-06-03	85	f	d8638689-09e1-4938-a1a4-8ee2dad3099b_1780520924.jpg	2026-06-07	2026-06-07	336
390	3	2026-06-03	85	f	6489e952-9189-454d-b0e7-558d1a30960c_1780521120.jpg	2026-06-07	2026-06-07	337
391	3	2026-06-03	85	f	b10b24db-807f-4c8b-95bf-6f68a25752c9_1780521331.jpg	2026-06-07	2026-06-07	338
392	3	2026-06-05	111	t	3a0a16af-c454-4ba4-928d-7909849ebda4_1780678800.jpg	2026-06-07	2026-06-07	339
393	3	2026-06-05	111	f	3a0a16af-c454-4ba4-928d-7909849ebda4_1780678917.jpg	2026-06-07	2026-06-07	339
394	3	2026-06-05	111	t	a09eaea5-1b4e-4836-95dd-154a5cdf3423_1780679335.jpg	2026-06-07	2026-06-07	340
395	3	2026-06-05	111	f	a09eaea5-1b4e-4836-95dd-154a5cdf3423_1780679354.jpg	2026-06-07	2026-06-07	340
396	3	2026-06-05	111	t	da7f53bc-c274-41fe-adbd-4bff346af2e9_1780679689.jpg	2026-06-07	2026-06-07	341
397	3	2026-06-05	111	f	da7f53bc-c274-41fe-adbd-4bff346af2e9_1780679705.jpg	2026-06-07	2026-06-07	341
398	3	2026-06-05	111	t	e3d24cab-427f-4141-a6b6-a571dfbf3760_1780680101.jpg	2026-06-07	2026-06-07	342
399	3	2026-06-05	111	f	e3d24cab-427f-4141-a6b6-a571dfbf3760_1780680119.jpg	2026-06-07	2026-06-07	342
400	3	2026-06-05	111	t	24e37b3d-d757-4607-a423-8f37b6e3980e_1780680429.jpg	2026-06-07	2026-06-07	343
401	3	2026-06-05	111	f	24e37b3d-d757-4607-a423-8f37b6e3980e_1780680445.jpg	2026-06-07	2026-06-07	343
402	3	2026-06-05	47	t	5afdf5b4-60b9-4ac4-816a-5107140ecc2a_1780680904.jpg	2026-06-07	2026-06-07	344
403	3	2026-06-05	47	f	5afdf5b4-60b9-4ac4-816a-5107140ecc2a_1780680922.jpg	2026-06-07	2026-06-07	344
404	3	2026-06-05	47	t	91dcd10e-8504-4a79-b6b2-7c8bc87eeca4_1780681687.jpg	2026-06-07	2026-06-07	345
405	3	2026-06-05	47	f	91dcd10e-8504-4a79-b6b2-7c8bc87eeca4_1780681703.jpg	2026-06-07	2026-06-07	345
406	3	2026-06-05	47	t	b2ced266-c3f9-489f-9cc6-f5e27eb78ec0_1780682081.jpg	2026-06-07	2026-06-07	346
407	3	2026-06-05	47	f	b2ced266-c3f9-489f-9cc6-f5e27eb78ec0_1780682101.jpg	2026-06-07	2026-06-07	346
408	3	2026-06-05	85	f	cd24c4df-74db-43b2-b73e-fb4b5152b045_1780682306.jpg	2026-06-07	2026-06-07	347
409	3	2026-06-05	85	t	cd24c4df-74db-43b2-b73e-fb4b5152b045_1780682344.jpg	2026-06-07	2026-06-07	347
410	3	2026-06-05	47	t	b3f2a82c-3d1a-49cb-afbb-f2bdc26e77e3_1780682372.jpg	2026-06-07	2026-06-07	348
411	3	2026-06-05	47	f	b3f2a82c-3d1a-49cb-afbb-f2bdc26e77e3_1780682387.jpg	2026-06-07	2026-06-07	348
412	3	2026-06-05	85	f	7be37891-1137-412f-9a7d-b4f35b38dcf7_1780682669.jpg	2026-06-07	2026-06-07	349
413	3	2026-06-05	85	f	c42eb87b-83ee-4ae0-b25c-9eb1a8de13fb_1780683159.jpg	2026-06-07	2026-06-07	350
414	3	2026-06-05	85	f	ba81b28e-fd07-4411-9340-2dc5311e1480_1780683383.jpg	2026-06-07	2026-06-07	351
415	3	2026-06-05	85	f	20ac7f96-55c2-443c-96f7-a65b116cc758_1780683844.jpg	2026-06-07	2026-06-07	352
416	3	2026-06-05	85	f	0425c8f0-0c7b-44d5-b6ef-0e8482000b4f_1780684063.jpg	2026-06-07	2026-06-07	353
417	3	2026-06-05	85	f	672f8db4-870d-412f-8bc5-435b8773a1fa_1780684514.jpg	2026-06-07	2026-06-07	354
418	3	2026-06-05	85	f	28c38250-a11f-49cc-b4f0-1fe8f372bce6_1780684682.jpg	2026-06-07	2026-06-07	355
420	3	2026-06-03	85	f	0b3ad797-05f1-44d0-be07-8dd55fa26a96_1780519261.jpg	2026-06-07	2026-06-07	329
421	3	2026-06-03	80	t	b3114ac5-c15c-452b-9d55-48a7fd5046a1_1780511018.jpg	2026-06-08	2026-06-08	356
423	3	2026-06-03	80	t	d4330e89-f15e-4ea3-88fa-36bd49daa71d_1780511241.jpg	2026-06-08	2026-06-08	357
425	3	2026-06-03	80	t	0854e81a-13bf-4b6a-8151-40fcc9a079cf_1780511632.jpg	2026-06-08	2026-06-08	358
427	3	2026-06-03	80	t	c156136a-5913-462c-afdb-882fa0c77dc6_1780511897.jpg	2026-06-08	2026-06-08	359
429	3	2026-06-03	80	t	14ff5e01-0f33-41a9-9fbd-b174d4ae3233_1780512052.jpg	2026-06-08	2026-06-08	360
431	3	2026-06-03	80	t	d22b9dab-9dd2-42a4-bed4-7ea8cdb9fc30_1780512208.jpg	2026-06-08	2026-06-08	361
433	3	2026-06-07	47	t	843ebb10-e808-4ad5-a575-af9ae5944e5f_1780859933.jpg	2026-06-08	2026-06-08	362
435	3	2026-06-07	47	t	948de811-72a2-4a5c-8bf7-7a9ee477f30a_1780860071.jpg	2026-06-08	2026-06-08	363
437	3	2026-06-07	47	t	66d3403c-8b62-4c23-8210-6c585fb6adc0_1780860232.jpg	2026-06-08	2026-06-08	364
439	3	2026-06-07	47	t	0ef9f3de-747f-451f-9cea-d2c1e80871a0_1780860363.jpg	2026-06-08	2026-06-08	365
441	3	2026-06-07	47	t	6937cbd7-3179-41eb-a20e-68b0e30e95ca_1780860620.jpg	2026-06-08	2026-06-08	366
443	3	2026-06-07	47	t	5c51c8bf-3619-4b42-b15c-4bdd6001bc78_1780860787.jpg	2026-06-08	2026-06-08	367
445	3	2026-06-07	47	t	2d8981d8-7887-44fd-8eb7-b6b696491add_1780861377.jpg	2026-06-08	2026-06-08	368
447	3	2026-06-07	47	t	a5063c75-9c52-4da8-835c-121f559972c0_1780861515.jpg	2026-06-08	2026-06-08	369
449	3	2026-06-07	47	t	2096926d-4ded-4498-b44f-fbebce2548b8_1780861695.jpg	2026-06-08	2026-06-08	370
451	3	2026-06-07	47	t	289e27f8-c9f0-4e0f-8244-f1d507879f05_1780861909.jpg	2026-06-08	2026-06-08	371
453	8	2026-06-07	47	f	78c71c1c-6255-4baa-b4b0-38ea134e1ae3_1780862349.jpg	2026-06-08	2026-06-08	372
454	8	2026-06-07	47	f	92c5cd81-5709-4d3c-b023-10863c64e531_1780862644.jpg	2026-06-08	2026-06-08	373
455	8	2026-06-07	47	f	92c5cd81-5709-4d3c-b023-10863c64e531_1780862670.jpg	2026-06-08	2026-06-08	373
422	3	2026-06-03	80	f	b3114ac5-c15c-452b-9d55-48a7fd5046a1_1780511061.jpg	2026-06-08	2026-06-08	356
424	3	2026-06-03	80	f	d4330e89-f15e-4ea3-88fa-36bd49daa71d_1780511258.jpg	2026-06-08	2026-06-08	357
426	3	2026-06-03	80	f	0854e81a-13bf-4b6a-8151-40fcc9a079cf_1780511656.jpg	2026-06-08	2026-06-08	358
428	3	2026-06-03	80	f	c156136a-5913-462c-afdb-882fa0c77dc6_1780511925.jpg	2026-06-08	2026-06-08	359
430	3	2026-06-03	80	f	14ff5e01-0f33-41a9-9fbd-b174d4ae3233_1780512116.jpg	2026-06-08	2026-06-08	360
432	3	2026-06-03	80	f	d22b9dab-9dd2-42a4-bed4-7ea8cdb9fc30_1780512235.jpg	2026-06-08	2026-06-08	361
434	3	2026-06-07	47	f	843ebb10-e808-4ad5-a575-af9ae5944e5f_1780859950.jpg	2026-06-08	2026-06-08	362
436	3	2026-06-07	47	f	948de811-72a2-4a5c-8bf7-7a9ee477f30a_1780860086.jpg	2026-06-08	2026-06-08	363
438	3	2026-06-07	47	f	66d3403c-8b62-4c23-8210-6c585fb6adc0_1780860248.jpg	2026-06-08	2026-06-08	364
440	3	2026-06-07	47	f	0ef9f3de-747f-451f-9cea-d2c1e80871a0_1780860388.jpg	2026-06-08	2026-06-08	365
442	3	2026-06-07	47	f	6937cbd7-3179-41eb-a20e-68b0e30e95ca_1780860638.jpg	2026-06-08	2026-06-08	366
444	3	2026-06-07	47	f	5c51c8bf-3619-4b42-b15c-4bdd6001bc78_1780860806.jpg	2026-06-08	2026-06-08	367
446	3	2026-06-07	47	f	2d8981d8-7887-44fd-8eb7-b6b696491add_1780861393.jpg	2026-06-08	2026-06-08	368
448	3	2026-06-07	47	f	a5063c75-9c52-4da8-835c-121f559972c0_1780861528.jpg	2026-06-08	2026-06-08	369
450	3	2026-06-07	47	f	2096926d-4ded-4498-b44f-fbebce2548b8_1780861710.jpg	2026-06-08	2026-06-08	370
452	3	2026-06-07	47	f	289e27f8-c9f0-4e0f-8244-f1d507879f05_1780861928.jpg	2026-06-08	2026-06-08	371
456	3	2026-06-05	85	f	4094cdd1-6a7e-4277-a4dc-032443565e55_1780682939.jpg	2026-06-10	2026-06-10	374
457	3	2026-06-05	85	f	7dca2234-be29-4441-bf96-69fa0f131c9e_1780684303.jpg	2026-06-10	2026-06-10	375
458	2	2026-06-09	47	f	97044cec-b459-4197-b1a0-0d420cdc141e_1781037485.jpg	2026-06-10	2026-06-10	121
459	2	2026-06-09	47	t	97044cec-b459-4197-b1a0-0d420cdc141e_1781037501.jpg	2026-06-10	2026-06-10	121
460	2	2026-06-09	47	t	f170f9e8-9427-42f5-af6d-a148ffd478ef_1781037606.jpg	2026-06-10	2026-06-10	122
461	2	2026-06-09	47	f	f170f9e8-9427-42f5-af6d-a148ffd478ef_1781037616.jpg	2026-06-10	2026-06-10	122
462	2	2026-06-09	47	t	bbac5ef7-e749-445b-8724-ec4a11b5ee90_1781037914.jpg	2026-06-10	2026-06-10	123
463	2	2026-06-09	47	f	bbac5ef7-e749-445b-8724-ec4a11b5ee90_1781037930.jpg	2026-06-10	2026-06-10	123
464	2	2026-06-09	47	t	72c0766e-b083-4c73-aff0-be08316b304a_1781038218.jpg	2026-06-10	2026-06-10	124
465	2	2026-06-09	47	f	72c0766e-b083-4c73-aff0-be08316b304a_1781038233.jpg	2026-06-10	2026-06-10	124
466	2	2026-06-09	47	t	2d5e2acc-a34c-4ffb-bab8-54558448cd75_1781038378.jpg	2026-06-10	2026-06-10	125
467	2	2026-06-09	47	f	2d5e2acc-a34c-4ffb-bab8-54558448cd75_1781038390.jpg	2026-06-10	2026-06-10	125
468	2	2026-06-09	47	t	38aee40c-9da0-42b3-9793-314e3f976a1f_1781038697.jpg	2026-06-10	2026-06-10	126
469	2	2026-06-09	47	f	38aee40c-9da0-42b3-9793-314e3f976a1f_1781038711.jpg	2026-06-10	2026-06-10	126
470	2	2026-06-09	47	t	50cce931-e545-48ce-8c37-3cf70e1d73ab_1781039324.jpg	2026-06-10	2026-06-10	129
471	2	2026-06-09	47	f	50cce931-e545-48ce-8c37-3cf70e1d73ab_1781039346.jpg	2026-06-10	2026-06-10	129
472	2	2026-06-09	47	t	56d0060e-ad7d-42ba-871f-cc422c92870e_1781039685.jpg	2026-06-10	2026-06-10	127
473	2	2026-06-09	47	f	56d0060e-ad7d-42ba-871f-cc422c92870e_1781039702.jpg	2026-06-10	2026-06-10	127
474	2	2026-06-09	47	t	449920ee-d9eb-4a1f-8d5f-3b9c2ba80a03_1781039956.jpg	2026-06-10	2026-06-10	128
475	2	2026-06-09	47	f	449920ee-d9eb-4a1f-8d5f-3b9c2ba80a03_1781039971.jpg	2026-06-10	2026-06-10	128
476	2	2026-06-09	47	t	c9e59793-8ef4-4739-ab35-0028e7438646_1781040580.jpg	2026-06-10	2026-06-10	130
477	2	2026-06-09	47	f	c9e59793-8ef4-4739-ab35-0028e7438646_1781040603.jpg	2026-06-10	2026-06-10	130
479	2	2026-06-10	47	f	59765a92-964a-4391-a20c-32ed202d4311_1781120232.jpg	2026-06-15	2026-06-25	90
480	2	2026-06-10	47	t	5f5525f2-f861-486b-8e8a-8a496c362c12_1781120385.jpg	2026-06-15	2026-06-25	91
481	2	2026-06-10	47	f	5f5525f2-f861-486b-8e8a-8a496c362c12_1781120401.jpg	2026-06-15	2026-06-25	91
482	2	2026-06-10	47	t	21a45a6f-4682-4b10-be45-b0374ed6cb8d_1781120652.jpg	2026-06-15	2026-06-25	92
483	2	2026-06-10	47	f	21a45a6f-4682-4b10-be45-b0374ed6cb8d_1781120667.jpg	2026-06-15	2026-06-25	92
484	2	2026-06-10	47	t	9e056585-2365-4a5c-b7e6-e9d9d4c5938f_1781120945.jpg	2026-06-15	2026-06-25	93
485	2	2026-06-10	47	f	9e056585-2365-4a5c-b7e6-e9d9d4c5938f_1781120960.jpg	2026-06-15	2026-06-25	93
486	2	2026-06-10	47	t	1896b157-cd1e-4932-8c57-11667fa29baa_1781121174.jpg	2026-06-15	2026-06-25	94
487	2	2026-06-10	47	f	1896b157-cd1e-4932-8c57-11667fa29baa_1781121188.jpg	2026-06-15	2026-06-25	94
488	2	2026-06-10	47	t	e845b6c2-7a5f-4e2f-b4e8-427d79427a67_1781122644.jpg	2026-06-15	2026-06-25	379
489	2	2026-06-10	47	f	e845b6c2-7a5f-4e2f-b4e8-427d79427a67_1781122664.jpg	2026-06-15	2026-06-25	379
490	2	2026-06-10	47	t	22036858-aa02-4c0f-98a9-c5e923b6bf84_1781122963.jpg	2026-06-15	2026-06-25	132
492	2	2026-06-10	47	f	e7caddff-d7e0-4190-b8c2-2361fdfa3211_1781123281.jpg	2026-06-15	2026-06-25	131
493	2	2026-06-10	47	t	e7caddff-d7e0-4190-b8c2-2361fdfa3211_1781123307.jpg	2026-06-15	2026-06-25	131
494	3	2026-06-12	37	t	9dd2b98c-fd3e-40fb-b1a5-7fa6443c3b97_1781281109.jpg	2026-06-15	2026-06-25	380
495	3	2026-06-12	37	f	9dd2b98c-fd3e-40fb-b1a5-7fa6443c3b97_1781281394.jpg	2026-06-15	2026-06-25	380
496	3	2026-06-12	37	t	f25760ac-3481-44c3-8bdc-766a4d40e418_1781281753.jpg	2026-06-15	2026-06-25	381
497	3	2026-06-12	37	f	f25760ac-3481-44c3-8bdc-766a4d40e418_1781281855.jpg	2026-06-15	2026-06-25	381
498	3	2026-06-12	37	t	9c6fb790-dd5e-477b-8fc2-0a287629113d_1781282546.jpg	2026-06-15	2026-06-25	382
499	3	2026-06-12	37	f	9c6fb790-dd5e-477b-8fc2-0a287629113d_1781282568.jpg	2026-06-15	2026-06-25	382
500	3	2026-06-12	37	t	30c89afd-32b8-45f4-8a54-0bded46f0797_1781283922.jpg	2026-06-15	2026-06-25	383
501	3	2026-06-12	37	t	8e44632b-089c-42cc-8a2a-b4c7a0e4546f_1781284211.jpg	2026-06-15	2026-06-25	384
502	3	2026-06-12	37	f	8e44632b-089c-42cc-8a2a-b4c7a0e4546f_1781284240.jpg	2026-06-15	2026-06-25	384
503	2	2026-06-13	47	f	d4a0c7c3-d3f6-4810-a989-cc38beb5697b_1781379467.jpg	2026-06-15	2026-06-25	146
504	2	2026-06-14	46	f	1746ec44-6d46-43ca-ae7a-4de53ebabb09_1781450409.jpg	2026-06-18	2026-06-25	47
505	2	2026-06-14	46	f	1746ec44-6d46-43ca-ae7a-4de53ebabb09_1781450471.jpg	2026-06-18	2026-06-25	47
506	2	2026-06-14	46	f	c751ff2a-73a5-44a2-861e-280581375942_1781450991.jpg	2026-06-18	2026-06-25	46
507	2	2026-06-14	46	f	c751ff2a-73a5-44a2-861e-280581375942_1781451032.jpg	2026-06-18	2026-06-25	46
508	2	2026-06-14	46	f	e4c4450b-0919-475b-85c0-4758d4c077d2_1781451330.jpg	2026-06-18	2026-06-25	45
509	2	2026-06-14	46	f	e4c4450b-0919-475b-85c0-4758d4c077d2_1781451349.jpg	2026-06-18	2026-06-25	45
510	2	2026-06-14	46	f	aebd4d5f-0943-4e1c-864a-0f2c5a58e6b0_1781452101.jpg	2026-06-18	2026-06-25	44
523	3	2026-06-14	105	f	23247848-b792-4e34-8fd3-4d40692bc9fd_1781722971.jpg	2026-06-18	2026-06-25	388
524	3	2026-06-14	105	f	992b3390-a7b1-4114-9125-007e900a2aec_1781714356.jpg	2026-06-18	2026-06-25	389
525	8	2026-06-15	47	f	7b941469-3f25-4cb8-8358-e4c577990f4d_1781563797.jpg	2026-06-18	2026-06-25	390
526	8	2026-06-15	47	f	7b941469-3f25-4cb8-8358-e4c577990f4d_1781563817.jpg	2026-06-18	2026-06-25	390
527	8	2026-06-15	47	f	a72d6644-f549-474d-a73c-0022f732acb4_1781565230.jpg	2026-06-18	2026-06-25	391
528	8	2026-06-15	47	f	a72d6644-f549-474d-a73c-0022f732acb4_1781565273.jpg	2026-06-18	2026-06-25	391
529	8	2026-06-16	47	f	b8a2e93a-2d9a-4284-9866-6f7119cbd048_1781642446.jpg	2026-06-18	2026-06-25	392
530	8	2026-06-16	47	f	b8a2e93a-2d9a-4284-9866-6f7119cbd048_1781642471.jpg	2026-06-18	2026-06-25	392
531	3	2026-06-17	105	f	293172b7-642c-4c49-a3cd-bbc191d9d0fe_1781714644.jpg	2026-06-18	2026-06-25	393
512	2	2026-06-14	46	f	c2606894-1dd8-4db2-9e11-a1dd2e02c3f5_1781453879.jpg	2026-06-18	2026-06-25	48
513	2	2026-06-14	46	f	c2606894-1dd8-4db2-9e11-a1dd2e02c3f5_1781453896.jpg	2026-06-18	2026-06-25	48
514	2	2026-06-14	46	f	cccd83e2-f5b2-4968-9573-1df93cda7b88_1781461478.jpg	2026-06-18	2026-06-25	42
515	2	2026-06-14	46	f	cccd83e2-f5b2-4968-9573-1df93cda7b88_1781461502.jpg	2026-06-18	2026-06-25	42
516	3	2026-06-14	105	f	36104181-8ac3-4d24-a629-7594e53d9da7_1781722639.jpg	2026-06-18	2026-06-25	385
517	3	2026-06-14	105	f	36104181-8ac3-4d24-a629-7594e53d9da7_1781722653.jpg	2026-06-18	2026-06-25	385
518	3	2026-06-14	105	f	528edf9e-c638-4a1e-9070-cb35489eeef5_1781722722.jpg	2026-06-18	2026-06-25	386
519	3	2026-06-14	105	f	528edf9e-c638-4a1e-9070-cb35489eeef5_1781722740.jpg	2026-06-18	2026-06-25	386
520	3	2026-06-14	105	f	967f19bd-a7ff-4974-a390-1ee0e1df4c84_1781722835.jpg	2026-06-18	2026-06-25	387
522	3	2026-06-14	105	f	23247848-b792-4e34-8fd3-4d40692bc9fd_1781722949.jpg	2026-06-18	2026-06-25	388
521	3	2026-06-14	105	f	967f19bd-a7ff-4974-a390-1ee0e1df4c84_1781722847.jpg	2026-06-18	2026-06-25	387
478	2	2026-06-10	47	t	59765a92-964a-4391-a20c-32ed202d4311_1781120217.jpg	2026-06-15	2026-06-25	90
491	2	2026-06-10	47	f	22036858-aa02-4c0f-98a9-c5e923b6bf84_1781122978.jpg	2026-06-15	2026-06-25	132
511	2	2026-06-14	46	f	aebd4d5f-0943-4e1c-864a-0f2c5a58e6b0_1781452130.jpg	2026-06-18	2026-06-25	44
532	3	2026-06-17	105	f	cea2e59c-6fc2-40dc-ac0f-c52994ad1d11_1781714922.jpg	2026-06-18	2026-06-25	394
533	3	2026-06-17	105	f	71ca50f7-0f6d-47a2-a4dc-2cbdf3401cf3_1781715059.jpg	2026-06-18	2026-06-25	395
534	3	2026-06-17	37	t	55659753-5a7a-43c0-9ac5-ccb35333f8fb_1781717759.jpg	2026-06-18	2026-06-25	396
535	3	2026-06-17	37	f	55659753-5a7a-43c0-9ac5-ccb35333f8fb_1781717826.jpg	2026-06-18	2026-06-25	396
536	3	2026-06-17	37	t	7ae3f5b6-52f6-4649-a791-d1791445d7b0_1781717959.jpg	2026-06-18	2026-06-25	397
537	3	2026-06-17	37	f	7ae3f5b6-52f6-4649-a791-d1791445d7b0_1781717993.jpg	2026-06-18	2026-06-25	397
538	3	2026-06-17	37	t	ceca0e20-5071-40d0-930b-e18ee5ed63f8_1781718115.jpg	2026-06-18	2026-06-25	398
540	3	2026-06-17	37	t	c3ece4ba-28af-401d-bea9-48f72460abf4_1781718251.jpg	2026-06-18	2026-06-25	399
542	3	2026-06-17	37	t	7c92c7c1-b5b1-414a-94bf-8111d8caaf45_1781718359.jpg	2026-06-18	2026-06-25	400
544	3	2026-06-17	37	t	72d6e78e-83c8-4199-8495-bb887a33e8e9_1781718697.jpg	2026-06-18	2026-06-25	401
553	2	2026-06-23	46	f	3b719787-ea67-4c20-b526-20a961042628_1782224491.jpg	2026-06-25	2026-06-25	36
554	2	2026-06-23	46	f	3b719787-ea67-4c20-b526-20a961042628_1782224536.jpg	2026-06-25	2026-06-25	36
555	2	2026-06-23	46	f	25ce7a99-5374-4f81-986f-8143502493e4_1782224930.jpg	2026-06-25	2026-06-25	41
556	2	2026-06-23	46	f	c45ca1e4-9a16-4284-87c4-acdb4608d1f2_1782225309.jpg	2026-06-25	2026-06-25	38
557	2	2026-06-23	46	f	c45ca1e4-9a16-4284-87c4-acdb4608d1f2_1782225373.jpg	2026-06-25	2026-06-25	38
558	2	2026-06-23	46	f	24018d9f-c188-410f-b5a3-8c11ebdca38b_1782225722.jpg	2026-06-25	2026-06-25	33
559	2	2026-06-23	46	f	4cee6381-3e1a-4d24-b99d-ea0a45c10cac_1782226517.jpg	2026-06-25	2026-06-25	30
560	2	2026-06-23	46	f	4cee6381-3e1a-4d24-b99d-ea0a45c10cac_1782226564.jpg	2026-06-25	2026-06-25	30
561	2	2026-06-23	46	f	782d4de3-eb35-4508-85d3-a8772ca47b1d_1782226962.jpg	2026-06-25	2026-06-25	35
562	2	2026-06-23	46	f	782d4de3-eb35-4508-85d3-a8772ca47b1d_1782227003.jpg	2026-06-25	2026-06-25	35
563	2	2026-06-23	46	f	de2d1db8-e14f-4cde-b4f3-fe285e6d8f32_1782227418.jpg	2026-06-25	2026-06-25	31
564	2	2026-06-23	46	f	bcf06317-23c7-44ec-b81f-08c2ef5eeef4_1782228118.jpg	2026-06-25	2026-06-25	32
565	2	2026-06-23	46	f	bcf06317-23c7-44ec-b81f-08c2ef5eeef4_1782228144.jpg	2026-06-25	2026-06-25	32
566	2	2026-06-23	46	f	54a7aff2-2327-4315-9c29-85b54d27accf_1782228507.jpg	2026-06-25	2026-06-25	34
539	3	2026-06-17	37	f	ceca0e20-5071-40d0-930b-e18ee5ed63f8_1781718136.jpg	2026-06-18	2026-06-25	398
541	3	2026-06-17	37	f	c3ece4ba-28af-401d-bea9-48f72460abf4_1781718266.jpg	2026-06-18	2026-06-25	399
543	3	2026-06-17	37	f	7c92c7c1-b5b1-414a-94bf-8111d8caaf45_1781718437.jpg	2026-06-18	2026-06-25	400
545	3	2026-06-17	37	f	72d6e78e-83c8-4199-8495-bb887a33e8e9_1781718712.jpg	2026-06-18	2026-06-25	401
546	2	2026-06-23	46	f	0ed549f5-b2c8-43ab-8fe6-b4b2946f131c_1782221394.jpg	2026-06-25	2026-06-25	39
547	2	2026-06-23	46	f	0ed549f5-b2c8-43ab-8fe6-b4b2946f131c_1782221421.jpg	2026-06-25	2026-06-25	39
548	2	2026-06-23	46	f	e739b73b-8932-4f2b-9c58-a3d0a1f95792_1782222479.jpg	2026-06-25	2026-06-25	37
549	2	2026-06-23	46	f	e739b73b-8932-4f2b-9c58-a3d0a1f95792_1782222497.jpg	2026-06-25	2026-06-25	37
550	2	2026-06-23	46	f	850fa20f-774a-49d5-a856-a5222e0af012_1782223181.jpg	2026-06-25	2026-06-25	28
551	2	2026-06-23	46	f	850fa20f-774a-49d5-a856-a5222e0af012_1782223201.jpg	2026-06-25	2026-06-25	28
552	2	2026-06-23	46	f	37317f31-045d-41c9-a861-1be62bc010e1_1782224008.jpg	2026-06-25	2026-06-25	29
585	2	2026-06-25	47	t	964c6589-054e-451a-bc1e-259b2021bef1_1782409937.jpg	2026-06-26	2026-06-28	109
583	2	2026-06-25	47	t	8af6124a-7823-4f6e-b9b2-7b7bb49e3a8d_1782409727.jpg	2026-06-26	2026-06-28	110
581	2	2026-06-25	47	t	46020084-af49-4ef5-8c60-e5b2c01c33e1_1782409090.jpg	2026-06-26	2026-06-28	108
579	2	2026-06-25	47	t	1a31b49d-fad7-4ee4-bfa2-e6f1297ba091_1782408763.jpg	2026-06-26	2026-06-28	107
577	2	2026-06-25	47	t	e5d90292-6943-4928-b61d-62cbbef0cf85_1782408393.jpg	2026-06-26	2026-06-28	106
575	2	2026-06-25	47	t	ee0a6b07-c38a-4dea-9200-4442bf2f93d8_1782408155.jpg	2026-06-26	2026-06-28	105
573	2	2026-06-25	47	t	a859e911-345a-4e9d-8c87-7ac17f196559_1782407887.jpg	2026-06-26	2026-06-28	104
571	2	2026-06-25	47	t	b15d5ff2-89c0-4aa9-8d30-78fd2db1dd90_1782407711.jpg	2026-06-26	2026-06-28	102
569	2	2026-06-25	47	t	59d213f8-41ef-4481-991e-d0999f816bc3_1782407367.jpg	2026-06-26	2026-06-28	103
568	2	2026-06-25	47	t	d907661c-6788-4aa3-8204-22d6c0d420d4_1782407157.jpg	2026-06-26	2026-06-28	101
587	3	2026-06-25	47	t	68ef7694-4306-477d-83dc-419f02073b78_1782411269.jpg	2026-06-26	2026-06-28	402
576	2	2026-06-25	47	f	ee0a6b07-c38a-4dea-9200-4442bf2f93d8_1782408177.jpg	2026-06-26	2026-06-28	105
574	2	2026-06-25	47	f	a859e911-345a-4e9d-8c87-7ac17f196559_1782407902.jpg	2026-06-26	2026-06-28	104
572	2	2026-06-25	47	f	b15d5ff2-89c0-4aa9-8d30-78fd2db1dd90_1782407733.jpg	2026-06-26	2026-06-28	102
570	2	2026-06-25	47	f	59d213f8-41ef-4481-991e-d0999f816bc3_1782407399.jpg	2026-06-26	2026-06-28	103
567	2	2026-06-25	47	f	d907661c-6788-4aa3-8204-22d6c0d420d4_1782407140.jpg	2026-06-26	2026-06-28	101
588	3	2026-06-25	47	f	68ef7694-4306-477d-83dc-419f02073b78_1782411290.jpg	2026-06-26	2026-06-28	402
586	2	2026-06-25	47	f	964c6589-054e-451a-bc1e-259b2021bef1_1782409957.jpg	2026-06-26	2026-06-28	109
584	2	2026-06-25	47	f	8af6124a-7823-4f6e-b9b2-7b7bb49e3a8d_1782409760.jpg	2026-06-26	2026-06-28	110
582	2	2026-06-25	47	f	46020084-af49-4ef5-8c60-e5b2c01c33e1_1782409108.jpg	2026-06-26	2026-06-28	108
580	2	2026-06-25	47	f	1a31b49d-fad7-4ee4-bfa2-e6f1297ba091_1782408778.jpg	2026-06-26	2026-06-28	107
578	2	2026-06-25	47	f	e5d90292-6943-4928-b61d-62cbbef0cf85_1782408407.jpg	2026-06-26	2026-06-28	106
601	3	2026-06-26	35	t	319c6169-2027-471a-a7c8-8f76d4ac84a2_1782482266.jpg	2026-06-28	2026-06-28	409
616	2	2026-06-26	47	t	bb7cfffe-6364-4f54-8255-1b0bc31f7616_1782505754.jpg	2026-06-28	2026-06-28	138
599	3	2026-06-26	35	t	2ed0109a-249b-4604-b090-4c3fc3588703_1782481434.jpg	2026-06-28	2026-06-28	408
614	2	2026-06-26	47	t	7314c324-afbc-4bd4-9d99-c379731366b6_1782505416.jpg	2026-06-28	2026-06-28	137
597	3	2026-06-26	35	t	f00edaf5-0642-494f-9933-36d6f86d11c4_1782480727.jpg	2026-06-28	2026-06-28	407
612	2	2026-06-26	47	t	aa42b009-3bc4-42ce-ab9f-f8fb9d80031e_1782505094.jpg	2026-06-28	2026-06-28	136
595	3	2026-06-26	35	t	024c0dd9-0284-4ac6-a243-2e2bd5b21610_1782479761.jpg	2026-06-28	2026-06-28	406
610	3	2026-06-26	47	t	c7b75932-499c-443e-8e81-b39dd7739156_1782504241.jpg	2026-06-28	2026-06-28	414
609	2	2026-06-26	47	t	6c0c398d-0817-42ef-8a8b-8b07a11763e4_1782503275.jpg	2026-06-28	2026-06-28	134
593	3	2026-06-26	41	t	f532d6a3-5ce9-43b6-a03e-1779bfc0b10f_1782479212.jpg	2026-06-28	2026-06-28	405
591	3	2026-06-25	47	t	cb297525-b64e-48f4-9011-19a920b1741b_1782414088.jpg	2026-06-26	2026-06-28	404
606	2	2026-06-26	47	t	68821adb-ca39-4fed-a299-6e51ec3818cf_1782502695.jpg	2026-06-28	2026-06-28	133
605	3	2026-06-26	41	t	f34de018-9241-4ff2-8ee8-002161e177b4_1782489942.jpg	2026-06-28	2026-06-28	413
604	3	2026-06-26	41	t	7c5e07d3-5b68-4392-b471-43043ad7e366_1782489168.jpg	2026-06-28	2026-06-28	412
603	3	2026-06-26	41	t	11204e31-139d-4bc5-889b-93e5403f8686_1782488426.jpg	2026-06-28	2026-06-28	411
618	3	2026-06-26	47	t	4267a128-b76b-4cb5-bf80-f20994abbb69_1782506715.jpg	2026-06-28	2026-06-28	415
589	3	2026-06-25	47	t	f90c63c2-a331-45a6-9c64-e799804239ef_1782412510.jpg	2026-06-26	2026-06-28	403
611	3	2026-06-26	47	f	c7b75932-499c-443e-8e81-b39dd7739156_1782504262.jpg	2026-06-28	2026-06-28	414
608	2	2026-06-26	47	f	6c0c398d-0817-42ef-8a8b-8b07a11763e4_1782503230.jpg	2026-06-28	2026-06-28	134
607	2	2026-06-26	47	f	68821adb-ca39-4fed-a299-6e51ec3818cf_1782502721.jpg	2026-06-28	2026-06-28	133
602	3	2026-06-26	35	f	319c6169-2027-471a-a7c8-8f76d4ac84a2_1782482275.jpg	2026-06-28	2026-06-28	409
600	3	2026-06-26	35	f	2ed0109a-249b-4604-b090-4c3fc3588703_1782481444.jpg	2026-06-28	2026-06-28	408
598	3	2026-06-26	35	f	f00edaf5-0642-494f-9933-36d6f86d11c4_1782480736.jpg	2026-06-28	2026-06-28	407
596	3	2026-06-26	35	f	024c0dd9-0284-4ac6-a243-2e2bd5b21610_1782479770.jpg	2026-06-28	2026-06-28	406
594	3	2026-06-26	41	f	f532d6a3-5ce9-43b6-a03e-1779bfc0b10f_1782479222.jpg	2026-06-28	2026-06-28	405
592	3	2026-06-25	47	f	cb297525-b64e-48f4-9011-19a920b1741b_1782414100.jpg	2026-06-26	2026-06-28	404
590	3	2026-06-25	47	f	f90c63c2-a331-45a6-9c64-e799804239ef_1782412521.jpg	2026-06-26	2026-06-28	403
619	3	2026-06-26	47	f	4267a128-b76b-4cb5-bf80-f20994abbb69_1782506727.jpg	2026-06-28	2026-06-28	415
617	2	2026-06-26	47	f	bb7cfffe-6364-4f54-8255-1b0bc31f7616_1782505773.jpg	2026-06-28	2026-06-28	138
615	2	2026-06-26	47	f	7314c324-afbc-4bd4-9d99-c379731366b6_1782505433.jpg	2026-06-28	2026-06-28	137
613	2	2026-06-26	47	f	aa42b009-3bc4-42ce-ab9f-f8fb9d80031e_1782505113.jpg	2026-06-28	2026-06-28	136
649	2	2026-07-13	46	f	006d72f1-431f-4050-98f6-b5a603adf7a2_1783950887.jpg	2026-07-20	2026-08-31	69
648	2	2026-07-13	46	f	006d72f1-431f-4050-98f6-b5a603adf7a2_1783950854.jpg	2026-07-20	2026-08-31	69
647	2	2026-07-13	41	f	559c2527-ccf5-4aa3-89ff-d3f48f0ba141_1783949423.jpg	2026-07-20	2026-08-31	59
646	2	2026-07-13	46	f	e04728c8-f73c-4a8f-a75b-1bbc0c79df07_1783949082.jpg	2026-07-20	2026-08-31	63
645	2	2026-07-13	46	f	e04728c8-f73c-4a8f-a75b-1bbc0c79df07_1783949041.jpg	2026-07-20	2026-08-31	63
657	2	2026-07-13	46	f	8ccebdcd-782f-4f86-b05c-527c7d7aed11_1783952371.jpg	2026-07-20	2026-08-31	74
656	2	2026-07-13	41	f	69c13184-6667-419f-b56c-a0bb8bd36c72_1783952073.jpg	2026-07-20	2026-08-31	77
655	2	2026-07-13	46	f	11f4c106-bfd4-4442-b489-e42471676f0f_1783951799.jpg	2026-07-20	2026-08-31	66
644	2	2026-07-13	41	f	ee7f40d6-1554-45b4-b16f-497201df70a6_1783948981.jpg	2026-07-20	2026-08-31	58
654	2	2026-07-13	46	f	11f4c106-bfd4-4442-b489-e42471676f0f_1783951769.jpg	2026-07-20	2026-08-31	66
653	2	2026-07-13	41	f	cb3b5129-206b-41fb-b12f-b40d508b3bdf_1783951614.jpg	2026-07-20	2026-08-31	75
643	2	2026-07-13	46	f	e7a28c37-dce5-49a4-8f8a-f8ba0fac2222_1783948740.jpg	2026-07-20	2026-08-31	68
642	2	2026-07-13	46	f	e7a28c37-dce5-49a4-8f8a-f8ba0fac2222_1783948698.jpg	2026-07-20	2026-08-31	68
641	2	2026-07-13	46	f	919e045d-1598-40ca-bc7e-a1f43a93c5bb_1783948497.jpg	2026-07-20	2026-08-31	64
640	2	2026-07-07	53	f	43aeff33-c100-4947-aeca-47598e3b8529_1783444982.jpg	2026-07-11	2026-08-31	19
639	2	2026-07-07	53	f	43aeff33-c100-4947-aeca-47598e3b8529_1783444962.jpg	2026-07-11	2026-08-31	19
638	2	2026-07-07	53	f	24306350-771a-44eb-954c-f202c5d1e69b_1783444493.jpg	2026-07-11	2026-08-31	20
637	2	2026-07-07	53	f	24306350-771a-44eb-954c-f202c5d1e69b_1783444438.jpg	2026-07-11	2026-08-31	20
636	2	2026-07-07	53	f	a5510288-7125-4b1d-960e-8304290a588a_1783443654.jpg	2026-07-11	2026-08-31	18
635	2	2026-07-07	53	f	a5510288-7125-4b1d-960e-8304290a588a_1783443575.jpg	2026-07-11	2026-08-31	18
634	2	2026-07-01	41	f	7a850475-2173-41b1-b7f4-231c358e4d91_1782932388.jpg	2026-07-11	2026-08-31	16
633	2	2026-07-01	41	f	f726f02c-d92e-4d32-8929-95f85f058255_1782932100.jpg	2026-07-11	2026-08-31	12
632	2	2026-07-01	41	f	b8206fa9-87c9-4db7-8548-5708474d17a0_1782931505.jpg	2026-07-11	2026-08-31	13
631	2	2026-07-01	46	f	fcaf57f5-5ed2-4e8d-9807-88acf0bab4a5_1782930874.jpg	2026-07-11	2026-08-31	17
630	2	2026-07-01	46	f	3f21e087-5ddd-4567-b909-4805415ade57_1782930008.jpg	2026-07-11	2026-08-31	14
652	2	2026-07-13	46	f	0e20cbb5-f76b-4eba-b52e-20d97a893f3e_1783951503.jpg	2026-07-20	2026-08-31	70
651	2	2026-07-13	46	f	0e20cbb5-f76b-4eba-b52e-20d97a893f3e_1783951486.jpg	2026-07-20	2026-08-31	70
650	2	2026-07-13	41	f	baea6bba-a0f8-4649-8978-2ddb76606b06_1783951286.jpg	2026-07-20	2026-08-31	72
664	3	2026-07-17	37	t	ce910f09-c3fa-43db-ba59-5c6f797333a1_1784313058.jpg	2026-07-20	2026-08-31	419
662	3	2026-07-17	37	t	7667c512-7896-4e62-a87e-223e1d28d1ed_1784312323.jpg	2026-07-20	2026-08-31	418
673	3	2026-07-17	37	t	7c6aa571-fc6b-40d5-91de-245a806539b9_1784307057.jpg	2026-07-26	2026-08-31	420
663	3	2026-07-17	37	f	7667c512-7896-4e62-a87e-223e1d28d1ed_1784312350.jpg	2026-07-20	2026-08-31	418
680	2	2026-08-30	53	f	c003af90-5b29-4cdb-bb31-e340ce4917f5_1788100854.jpg	2026-08-31	2026-08-31	20
661	2	2026-07-13	46	f	02580027-a33e-4210-861a-0b76db14b933_1783952745.jpg	2026-07-20	2026-08-31	76
679	2	2026-08-30	53	f	f5a2db40-878f-484d-8d89-738af590b20b_1788100571.jpg	2026-08-31	2026-08-31	18
660	2	2026-07-13	46	f	02580027-a33e-4210-861a-0b76db14b933_1783952711.jpg	2026-07-20	2026-08-31	76
678	2	2026-08-30	53	f	f5a2db40-878f-484d-8d89-738af590b20b_1788100550.jpg	2026-08-31	2026-08-31	18
659	2	2026-07-13	41	f	9fb3229d-9eeb-4515-80c0-b8613a4f8c47_1783952478.jpg	2026-07-20	2026-08-31	67
677	2	2026-08-29	41	f	0e933674-b6f2-4dea-a665-43687ed26a37_1788052255.jpg	2026-08-31	2026-08-31	19
658	2	2026-07-13	46	f	8ccebdcd-782f-4f86-b05c-527c7d7aed11_1783952388.jpg	2026-07-20	2026-08-31	74
676	2	2026-08-29	41	f	6f2ba5b4-accd-419d-9e81-999ea29d7abd_1788052173.jpg	2026-08-31	2026-08-31	18
675	2	2026-08-02	41	f	2e476128-d979-44e4-a631-237f68cbacc3_1785716081.jpg	2026-08-07	2026-08-31	21
674	3	2026-07-17	37	f	7c6aa571-fc6b-40d5-91de-245a806539b9_1784312027.jpg	2026-07-26	2026-08-31	420
672	2	2026-07-20	111	f	c8b1f93d-cb09-4c7f-83ff-8f24c2f559b2_1784558837.jpg	2026-07-22	2026-08-31	339
671	2	2026-07-20	111	f	c8b1f93d-cb09-4c7f-83ff-8f24c2f559b2_1784558818.jpg	2026-07-22	2026-08-31	339
670	2	2026-07-20	111	f	aa98d6b3-bf19-4b66-8a7a-f75b997016b5_1784558636.jpg	2026-07-22	2026-08-31	340
669	2	2026-07-20	111	f	aa98d6b3-bf19-4b66-8a7a-f75b997016b5_1784558600.jpg	2026-07-22	2026-08-31	340
668	2	2026-07-20	111	f	65b6a4eb-e326-44cc-9e9b-c05c5dc6a1f8_1784558361.jpg	2026-07-22	2026-08-31	341
667	2	2026-07-20	111	f	7fc27e2a-e1ca-4c19-ab62-151a1c526311_1784558146.jpg	2026-07-22	2026-08-31	342
666	2	2026-07-20	111	f	d246e4d5-4824-4034-98d0-af72bbe37c04_1784557890.jpg	2026-07-22	2026-08-31	343
682	2	2026-08-30	53	f	7a240ab1-56ad-4e45-9135-3787d1167932_1788101045.jpg	2026-08-31	2026-08-31	19
665	3	2026-07-17	37	f	ce910f09-c3fa-43db-ba59-5c6f797333a1_1784313075.jpg	2026-07-20	2026-08-31	419
681	2	2026-08-30	53	f	7a240ab1-56ad-4e45-9135-3787d1167932_1788101032.jpg	2026-08-31	2026-08-31	19
684	2	2026-09-01	42	f	33f5979a-2b8c-433b-aac3-15109d2a8f71_1788280897.jpg	2026-09-05	2026-09-12	80
685	2	2026-09-01	42	f	82fecc29-73b1-42b4-b369-3890377f6f67_1788281037.jpg	2026-09-05	2026-09-12	79
686	2	2026-09-01	42	f	a8b8fc70-073e-463e-ac1c-30bd388772f3_1788281148.jpg	2026-09-05	2026-09-12	78
687	2	2026-09-01	42	f	8f47beca-272e-4217-a749-74a5904bbace_1788282648.jpg	2026-09-05	2026-09-12	7
688	2	2026-09-01	42	f	8f8353d5-55de-4359-9086-8dfc62df136a_1788282955.jpg	2026-09-05	2026-09-12	9
689	2	2026-09-01	42	f	ffcbdd4c-d3c5-41b1-a7f1-92078be5c031_1788283074.jpg	2026-09-05	2026-09-12	10
690	2	2026-09-01	42	f	2522dab1-2cb4-4dc7-983c-2458eef0e53d_1788283203.jpg	2026-09-05	2026-09-12	11
691	2	2026-09-01	42	f	f4e8d3fb-5a73-4c39-accd-89f7ab94c4a0_1788283325.jpg	2026-09-05	2026-09-12	5
692	2	2026-09-01	42	f	23709bd0-224a-4fc3-a887-1d459ca96a93_1788283435.jpg	2026-09-05	2026-09-12	6
693	3	2026-09-01	42	f	71327279-70d0-4153-b928-e7035ffbeb16_1788286007.jpg	2026-09-05	2026-09-12	422
705	2	2026-09-08	46	f	c5500144-e9c5-498c-9ca3-b1a8b15cf5a4_1788898432.jpg	2026-09-09	2026-09-12	33
706	2	2026-09-08	46	f	067c405e-ba17-4bae-a08e-751dcbf14b57_1788898886.jpg	2026-09-09	2026-09-12	35
707	2	2026-09-08	46	f	067c405e-ba17-4bae-a08e-751dcbf14b57_1788898913.jpg	2026-09-09	2026-09-12	35
708	2	2026-09-08	41	f	21e9d671-1f0a-460a-bf32-d378d5a1a5c6_1788896675.jpg	2026-09-09	2026-09-12	28
709	2	2026-09-08	46	f	afc6adeb-d60a-42f5-a64d-c971269bf9ac_1788899612.jpg	2026-09-09	2026-09-12	32
710	2	2026-09-08	46	f	d04c0b07-0b5e-4b00-8cb1-91c05112d057_1788900091.jpg	2026-09-09	2026-09-12	34
712	2	2026-09-08	46	f	94ccb0ec-bd7f-4336-9816-f3ce8629b6f2_1788903741.jpg	2026-09-09	2026-09-12	46
713	2	2026-09-08	46	f	a57296df-793a-403a-8080-b1dd35de5d05_1788904236.jpg	2026-09-09	2026-09-12	44
714	2	2026-09-08	46	f	a57296df-793a-403a-8080-b1dd35de5d05_1788904265.jpg	2026-09-09	2026-09-12	44
715	2	2026-09-08	46	f	09e630c4-ae46-45ec-8a3d-cf3e9c3a16aa_1788904497.jpg	2026-09-09	2026-09-12	45
716	2	2026-09-08	46	f	09e630c4-ae46-45ec-8a3d-cf3e9c3a16aa_1788904534.jpg	2026-09-09	2026-09-12	45
717	2	2026-09-08	46	f	09f3258f-a07e-4d3d-b955-e629b17be47e_1788905066.jpg	2026-09-09	2026-09-12	42
718	2	2026-09-08	46	f	09f3258f-a07e-4d3d-b955-e629b17be47e_1788905145.jpg	2026-09-09	2026-09-12	42
719	2	2026-09-08	46	f	816d2a9c-fbdb-4c87-a4ed-3f5008cd5900_1788905840.jpg	2026-09-09	2026-09-12	48
720	2	2026-09-08	46	f	816d2a9c-fbdb-4c87-a4ed-3f5008cd5900_1788905859.jpg	2026-09-09	2026-09-12	48
704	2	2026-09-08	46	f	3dab6306-b37c-4344-9901-76c673fb08fd_1788897908.jpg	2026-09-09	2026-09-12	36
721	2	2026-09-08	46	f	0022ad21-6c75-479d-b939-a7d13b191e81_1788898168.jpg	2026-09-11	2026-09-12	38
722	2	2026-09-10	129	f	dc54807a-2a44-4be8-87d8-dca81be22520_1789048586.jpg	2026-09-12	2026-09-12	338
723	2	2026-09-10	129	f	dc54807a-2a44-4be8-87d8-dca81be22520_1789048607.jpg	2026-09-12	2026-09-12	338
724	2	2026-09-10	129	f	aca5ed84-37d5-401e-be41-d4aaf820f8e3_1789048825.jpg	2026-09-12	2026-09-12	337
725	2	2026-09-10	129	f	3a78cf91-37fa-4f68-a1ef-184aa0b0bee0_1789049006.jpg	2026-09-12	2026-09-12	336
726	2	2026-09-10	129	f	7d0f95cc-3a95-4919-a360-48853d633f0a_1789049240.jpg	2026-09-12	2026-09-12	335
694	2	2026-09-03	106	f	0960fbd5-a25a-4da5-897e-e6761e3df8fa_1788471800.jpg	2026-09-05	2026-09-12	249
695	2	2026-09-03	106	f	14e821fb-8301-49be-90d1-7b9ce8479990_1788471996.jpg	2026-09-05	2026-09-12	250
696	2	2026-09-03	106	f	7f553998-66a3-492b-93dd-4b72f9e2fd70_1788472162.jpg	2026-09-05	2026-09-12	251
697	2	2026-09-08	41	f	86f55139-fb3d-44d4-b04c-6a8182a2a118_1788895899.jpg	2026-09-09	2026-09-12	37
698	2	2026-09-08	41	f	26725a08-cce0-42f5-9614-5a0c9b991a99_1788896057.jpg	2026-09-09	2026-09-12	39
699	2	2026-09-08	41	f	4e40b0cf-f6ef-4523-bcec-6e508f75ce40_1788896343.jpg	2026-09-09	2026-09-12	28
700	2	2026-09-08	46	f	33547e99-f1f6-499d-a458-a14645236ab6_1788897199.jpg	2026-09-09	2026-09-12	29
701	2	2026-09-08	46	f	33547e99-f1f6-499d-a458-a14645236ab6_1788897243.jpg	2026-09-09	2026-09-12	29
702	2	2026-09-08	46	f	640b75e3-331a-4092-8d4a-06f22a962048_1788897607.jpg	2026-09-09	2026-09-12	41
703	2	2026-09-08	46	f	640b75e3-331a-4092-8d4a-06f22a962048_1788897620.jpg	2026-09-09	2026-09-12	41
683	2	2026-08-29	41	f	9b18a9bd-a002-4c75-adce-fce4028d0912_1788052308.jpg	2026-09-05	2026-09-12	20
711	2	2026-09-08	46	f	4747e34c-9bf5-41c4-9aa2-ea81e20ef8c0_1788903376.jpg	2026-09-09	2026-09-12	47
727	2	2026-09-10	129	f	7d0f95cc-3a95-4919-a360-48853d633f0a_1789049252.jpg	2026-09-12	2026-09-12	335
728	2	2026-09-10	129	f	801126d0-a4c1-4d31-b789-67cb7d98d339_1789049410.jpg	2026-09-12	2026-09-12	334
729	2	2026-09-10	129	f	cec66f2d-a768-49ef-ad67-bbc4fb8b8f2d_1789049951.jpg	2026-09-12	2026-09-12	333
730	2	2026-09-10	129	f	04de5172-be15-4a44-89da-3f201005917e_1789050279.jpg	2026-09-12	2026-09-12	332
731	2	2026-09-10	129	f	04de5172-be15-4a44-89da-3f201005917e_1789050291.jpg	2026-09-12	2026-09-12	332
732	2	2026-09-10	129	f	fc24cfce-429a-4cfd-8015-cdc37aa33122_1789050697.jpg	2026-09-12	2026-09-12	331
733	2	2026-09-10	129	f	536b289f-19dd-4258-bcc5-334583490228_1789051006.jpg	2026-09-12	2026-09-12	330
734	2	2026-09-10	129	f	bf1d4e03-6826-4419-907b-0c6d6a40ae5c_1789051338.jpg	2026-09-12	2026-09-12	329
735	2	2026-09-10	129	f	06889510-f1b4-4aa7-922b-446af1049c7d_1789058353.jpg	2026-09-12	2026-09-12	355
736	2	2026-09-10	129	f	b0493c79-aa75-46a7-8107-203d2720670f_1789058504.jpg	2026-09-12	2026-09-12	375
737	2	2026-09-10	129	f	d8cb4cfa-60e7-4316-9635-32ea15b1050e_1789058689.jpg	2026-09-12	2026-09-12	352
738	2	2026-09-10	129	f	328c776a-e24d-4de4-8c1c-9f85ab7f1a9f_1789058935.jpg	2026-09-12	2026-09-12	337
739	2	2026-09-10	129	f	4c48bed8-5714-4494-a19d-2fb385607931_1789059279.jpg	2026-09-12	2026-09-12	349
740	2	2026-09-10	129	f	cf66745f-a8a2-4c69-8c50-927d91edd35f_1789059494.jpg	2026-09-12	2026-09-12	347
741	2	2026-09-10	129	f	d30749b3-12a3-488a-953d-13bd75501323_1789059734.jpg	2026-09-12	2026-09-12	374
742	2	2026-09-10	129	f	1cef51f7-4677-4938-a37f-8aa940c79e96_1789060026.jpg	2026-09-12	2026-09-12	351
743	2	2026-09-10	129	f	36bb5aa6-a305-4045-ace5-efed073f7c35_1789060428.jpg	2026-09-12	2026-09-12	353
744	2	2026-09-10	129	f	2ba62b18-d69d-40f4-b48f-382d2350d128_1789060592.jpg	2026-09-12	2026-09-12	354
745	2	2026-09-14	46	f	e287f7dd-54d4-41e1-bc77-b109641d05d4_1789409279.jpg	2026-09-15	2026-10-08	14
746	2	2026-09-14	46	f	a9809bdd-13fa-45e6-b59c-57faced07d61_1789409576.jpg	2026-09-15	2026-10-08	17
747	2	2026-09-14	46	f	a75eb740-4e5f-45fd-858d-18e3105c4201_1789410302.jpg	2026-09-15	2026-10-08	12
748	2	2026-09-14	46	f	11ae57d0-7abc-4126-bbaf-59a412701b1f_1789410740.jpg	2026-09-15	2026-10-08	15
749	2	2026-09-14	46	t	11ae57d0-7abc-4126-bbaf-59a412701b1f_1789410774.jpg	2026-09-15	2026-10-08	15
750	2	2026-09-14	46	f	bc4d3a31-035f-411a-859a-c295c7a67941_1789411094.jpg	2026-09-15	2026-10-08	13
751	2	2026-09-19	41	f	9cad328b-9f31-4885-9b5a-bf67af63e5e8_1789842207.jpg	2026-09-23	2026-10-08	302
752	2	2026-09-19	41	f	66e3c5aa-f79e-4913-b087-b331cc0c0b2b_1789842565.jpg	2026-09-23	2026-10-08	300
753	2	2026-09-19	41	f	16bd58fc-d57f-42d2-b945-d7fcd43707d2_1789842799.jpg	2026-09-23	2026-10-08	299
754	2	2026-09-19	41	f	d3c7c2f0-130c-4ad0-ab48-21c1f6679c3e_1789842994.jpg	2026-09-23	2026-10-08	298
755	2	2026-09-19	41	f	d3c7c2f0-130c-4ad0-ab48-21c1f6679c3e_1789843044.jpg	2026-09-23	2026-10-08	298
756	2	2026-09-22	46	f	23c3381e-9d5a-4429-b1c7-c37a888c2d2b_1790098328.jpg	2026-09-23	2026-10-08	62
757	2	2026-09-22	46	f	e9586e9b-ccf1-4d8d-922f-88bdf6a94c01_1790098522.jpg	2026-09-23	2026-10-08	63
758	2	2026-09-22	46	f	e9586e9b-ccf1-4d8d-922f-88bdf6a94c01_1790098553.jpg	2026-09-23	2026-10-08	63
759	2	2026-09-22	46	f	a22f3b6b-0f9f-4e0b-bf45-84d8986e8891_1790098828.jpg	2026-09-23	2026-10-08	67
760	2	2026-09-22	46	f	a22f3b6b-0f9f-4e0b-bf45-84d8986e8891_1790098854.jpg	2026-09-23	2026-10-08	67
761	2	2026-09-22	41	f	d4cd0e49-c0fb-4161-b025-ef8fb57ac90d_1790099185.jpg	2026-09-23	2026-10-08	70
762	2	2026-09-22	41	f	29478bd1-c482-45b0-a458-a06b4ead7d18_1790099331.jpg	2026-09-23	2026-10-08	69
763	2	2026-09-22	41	f	29478bd1-c482-45b0-a458-a06b4ead7d18_1790099344.jpg	2026-09-23	2026-10-08	69
764	2	2026-09-22	41	f	99d040b3-dcde-4485-88d9-758fe7cb0066_1790099533.jpg	2026-09-23	2026-10-08	65
765	2	2026-09-22	41	f	44e8efd7-eedb-4fae-b1cd-8423949ae76d_1790099627.jpg	2026-09-23	2026-10-08	71
766	2	2026-09-22	41	f	369fa967-29cf-4d5e-91f2-846308355894_1790099722.jpg	2026-09-23	2026-10-08	64
767	2	2026-09-22	41	f	50f9a1d7-5476-4b3e-a62f-b1edd11d54d1_1790099828.jpg	2026-09-23	2026-10-08	68
768	2	2026-09-22	41	f	4c6f6069-5bc2-4b64-a68b-3216564ba95e_1790099934.jpg	2026-09-23	2026-10-08	76
769	2	2026-09-22	41	f	4c6f6069-5bc2-4b64-a68b-3216564ba95e_1790099945.jpg	2026-09-23	2026-10-08	76
770	2	2026-09-22	41	f	22197395-1717-4f98-8580-8457b5cd7270_1790100053.jpg	2026-09-23	2026-10-08	66
771	2	2026-09-22	41	f	22197395-1717-4f98-8580-8457b5cd7270_1790100064.jpg	2026-09-23	2026-10-08	66
772	2	2026-09-22	41	f	9ec54fa4-3e2d-418a-a781-8599f4d1e2fd_1790100193.jpg	2026-09-23	2026-10-08	74
773	2	2026-09-22	41	f	9ec54fa4-3e2d-418a-a781-8599f4d1e2fd_1790100205.jpg	2026-09-23	2026-10-08	74
774	2	2026-09-22	41	f	c10e453b-e9a3-4b34-be30-32a2fd4ea301_1790100513.jpg	2026-09-23	2026-10-08	77
775	2	2026-09-22	41	f	8e56dc24-a06d-4d92-827c-285f795ce5a2_1790100629.jpg	2026-09-23	2026-10-08	75
776	2	2026-09-22	41	f	8e56dc24-a06d-4d92-827c-285f795ce5a2_1790100640.jpg	2026-09-23	2026-10-08	75
777	2	2026-09-22	41	f	cf5a3488-196f-4f11-87eb-d894af48340d_1790100784.jpg	2026-09-23	2026-10-08	73
778	2	2026-09-22	41	f	59d8c7ec-a73b-4ba1-b972-c1a31fa1ed94_1790101061.jpg	2026-09-23	2026-10-08	72
779	2	2026-09-22	41	f	65311309-741a-4b01-967f-1cc81f0e415c_1790101442.jpg	2026-09-23	2026-10-08	61
780	2	2026-09-22	41	f	ce0faae6-019e-4229-854e-8faed6fbbbf8_1790101570.jpg	2026-09-23	2026-10-08	58
781	2	2026-09-22	41	f	d9ba2ce7-7879-4258-9b8f-b337f3a18a84_1790101776.jpg	2026-09-23	2026-10-08	59
782	2	2026-09-22	41	f	d9ba2ce7-7879-4258-9b8f-b337f3a18a84_1790101791.jpg	2026-09-23	2026-10-08	59
783	2	2026-09-22	41	f	edc3a338-814c-40bb-a5f0-aa1bd9039b10_1790101257.jpg	2026-09-24	2026-10-08	60
784	2	2026-09-22	41	f	edc3a338-814c-40bb-a5f0-aa1bd9039b10_1790101273.jpg	2026-09-24	2026-10-08	60
785	2	2026-09-26	58	f	65a61353-1b4a-46a3-951e-0120cb53bfb3_1790424470.jpg	2026-09-27	2026-10-08	22
786	2	2026-09-26	58	f	71fee479-5968-471a-b083-75b10921e34c_1790424755.jpg	2026-09-27	2026-10-08	23
787	2	2026-10-03	46	f	2e4fdc20-f193-4eeb-a72d-c4dae93cee70_1791050263.jpg	2026-10-04	2026-10-08	408
788	2	2026-10-03	46	f	fe43ae56-b68a-4588-92e2-4dc61e9d37fa_1791050423.jpg	2026-10-04	2026-10-08	407
789	2	2026-10-03	46	f	55611785-55db-46ab-85e4-fe35f6883983_1791050973.jpg	2026-10-04	2026-10-08	406
790	2	2026-10-03	46	f	a54fc8e3-60e5-4306-8685-3313a9531dcc_1791051423.jpg	2026-10-04	2026-10-08	409
791	2	2026-10-03	46	f	e822abdc-1be0-4b70-ac85-72d9782612a6_1791051764.jpg	2026-10-04	2026-10-08	405
\.


--
-- TOC entry 5325 (class 0 OID 763227)
-- Dependencies: 254
-- Data for Name: tree_planting_method_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.tree_planting_method_type (id, planting_method) FROM stdin;
1	short tube
2	tall tube
3	no tube
4	half tube
5	n/a
6	unknown
\.


--
-- TOC entry 5362 (class 0 OID 1351681)
-- Dependencies: 362
-- Data for Name: tree_tag; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.tree_tag (id, tag_id, date, volunteer_id, mother_tree_id, mother_tree_other, father_tree_id, father_tree_other, parent_tree_note, date_created, date_updated) FROM stdin;
2	HKR-0001	2026-11-14	40	2	\N	1	\N	A sample tree tag to jumpstart the SQL tree_tag table	2026-11-14	2026-11-14
\.


--
-- TOC entry 5306 (class 0 OID 762982)
-- Dependencies: 230
-- Data for Name: volunteer; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.volunteer (id, email, first_name, last_name, title, status_id, town_id, date_created, date_updated) FROM stdin;
65	mspiess@myfairpoint.net	Martha	Spiess	\N	1	\N	2026-03-11	2026-03-11
42	k.lea.sewell@gmail.com	K. Lea	Sewell	\N	1	310	2026-02-01	2026-03-11
34	deni.ranguelova@tacf.org	Deni	Ranguelova	\N	1	486	2026-02-01	2026-03-11
33	cspackard@gmail.com	Chris	Packard	Teacher, Bangor High School	1	\N	2026-02-01	2026-03-25
61	eva@cultivatingcommunity.org	Eva	Barinas	Gardens Engagement Manager	1	\N	2026-03-11	2026-03-25
94	slgroen@hotmail.com	Sarah	Groen	\N	1	\N	2026-04-23	2026-04-23
95	steve@wyonegonic.com	Steve	Sudduth	\N	1	\N	2026-04-23	2026-04-23
96	sckroll@me.com	Susan	Kroll	\N	1	\N	2026-04-23	2026-04-23
97	tinabaker11@netscape.net	Tina	Thurber	\N	1	\N	2026-04-23	2026-04-23
62	jhallowell@nhcshawks.org	Jessie	Hallowell	Teacher, North Haven Community School	1	\N	2026-03-11	2026-03-25
63	nhcp@northhavenconservation.org	John	Stevens	Executive Director, North Haven Conservation Partners	1	\N	2026-03-11	2026-03-25
66	mlarson@wolfesneck.org	Melody	Larson	\N	1	\N	2026-03-11	2026-03-25
68	suebeemer@cornerspringmontessori.com	Susan	Beamer	Director, Cornerspring Montessori School	1	\N	2026-03-11	2026-03-25
69	susantherio@cornerspringmontessori.com	Susan	Therio	Teacher, Cornerspring Montessori School	1	\N	2026-03-11	2026-03-25
64	koconnor@mcht.org	Kat	O'Connor	\N	2	\N	2026-03-11	2026-03-27
73	edgewoodlandscapes@gmail.com	Aaron	Parker	Manager, Mt Joy Community Orchard	1	\N	2026-03-27	2026-03-27
74	pjessen1@gmail.com	Paul	Jessen	\N	1	\N	2026-03-27	2026-03-27
75	silvan@cultivatingcommunity.org	Silvan	Shawe	Executive Director, Cultivating Community	1	\N	2026-03-27	2026-03-27
67	ryan.leshane@maine.edu	Ryan	Leshane	Camp Director, Blueberry Cove	1	\N	2026-03-11	2026-03-27
85	dave.griswold370@gmail.com	Dave	Griswold	\N	1	\N	2026-04-23	2026-04-23
87	edwardpontbriand@gmail.com	Edward	Pontbriand	\N	1	\N	2026-04-23	2026-04-23
89	floodandbird@gmail.com	Erin	Flood	\N	1	\N	2026-04-23	2026-04-23
92	michael@hallundbaek.com	Michael	Hallundbaek	\N	1	\N	2026-04-23	2026-04-23
86	allendmm@aol.com	David	Allen	\N	1	343	2026-04-23	2026-04-23
88	ericevans45@gmail.com	Eric	Evans	\N	1	69	2026-04-23	2026-04-23
93	arinazina@gmail.com	Nina	Pearlmutter	\N	1	214	2026-04-23	2026-04-23
91	alloutdoors.lt@gmail.com	Larry	Totten	\N	1	454	2026-04-23	2026-04-23
44	membership@lelt.org	Maggie	Lynn	\N	1	52	2026-02-01	2026-04-25
27	austin@frenchmanbay.org	Austin	Schuver	Land Steward	1	\N	2026-02-01	2026-02-01
28	brackliff@bbanature.org	Brandon	Rackliff	\N	1	483	2026-02-01	2026-02-01
29	breadcrumb@verizon.net	Randy	Sweeting	\N	1	158	2026-02-01	2026-02-01
30	breenzenmasse@comcast.net	Kathy	Breen	\N	1	52	2026-02-01	2026-02-01
31	bvucson@msn.com	Bev	Vucson	\N	1	371	2026-02-01	2026-02-01
32	carouselhorsefarm1@gmail.com	Tiffany	Payton	\N	1	79	2026-02-01	2026-02-01
36	dunlopjj@aol.com	Jeff	Dunlop	\N	1	468	2026-02-01	2026-02-01
37	eva.maineacf@gmail.com	Eva	Butler	\N	1	395	2026-02-01	2026-02-01
38	jamie.vanclief@tacf.org	Jamie	Van Clief	\N	1	486	2026-02-01	2026-02-01
39	jckwllms95@gmail.com	Jack	Williams	\N	1	\N	2026-02-01	2026-02-01
41	kimcolson.sebago@gmail.com	Kim	Colson	\N	1	371	2026-02-01	2026-02-01
43	ljohns@brewermaine.gov	Linda	Johns	Brewer City Planner	1	\N	2026-02-01	2026-02-01
45	malcolm@greatpondtrust.org	Malcolm	Richardson	Forester	1	\N	2026-02-01	2026-02-01
46	marjorieberkman@gmail.com	Marji	Berkman	\N	1	286	2026-02-01	2026-02-01
47	markmccollough25@gmail.com	Mark	McCollough	\N	1	180	2026-02-01	2026-02-01
48	mary.blackstone@uregina.ca	Mary	Blackstone	Ellsworth Tree Commission	1	\N	2026-02-01	2026-02-01
49	mebradley@comcast.net	Meg	Bradley	\N	1	52	2026-02-01	2026-02-01
50	mgallagher@maineaudubon.org	Melissa	Gallagher	Environmental Educator	1	\N	2026-02-01	2026-02-01
51	morgin.cleary@maineyouthfishandgame.org	Morgin	Cleary	Summer Camp Director	1	\N	2026-02-01	2026-02-01
52	nliu04088@gmail.com	Nathaniel	Liu	\N	1	52	2026-02-01	2026-02-01
54	powerofattraction10@gmail.com	Suz	Miller	\N	1	286	2026-02-01	2026-02-01
55	rwbuyers@gmail.com	Rebecca	Buyers	\N	1	413	2026-02-01	2026-02-01
56	savj1@yahoo.com	Chris	Jordan	\N	1	79	2026-02-01	2026-02-01
58	sotterson87@gmail.com	Sarah	Otterson	\N	1	324	2026-02-01	2026-02-01
59	stewardship@lelt.org	Jon	Evans	Stewardship Manager, Loon Echo Land Trust	1	52	2026-02-01	2026-02-01
26	sdillon@gwrlt.org	Shaun	Dillon	\N	1	\N	2026-02-01	2026-02-01
25	sparady2002@gmail.com	Sam	Parady	\N	1	\N	2026-02-01	2026-02-01
21	donna.j.mcgraw@maine.gov	Donna	McGraw	\N	1	\N	2026-02-01	2026-02-01
53	pickleattheshire@gmail.com	Amy	Brown	\N	1	79	2026-02-01	2026-02-01
24	rebekah.crabtree@opportunityalliance.org	Rebekah	Crabtree	\N	1	\N	2026-02-01	2026-03-10
22	johnerkkinen@gmail.com	John	Erkkinen	\N	1	\N	2026-02-01	2026-03-10
23	harry@lelt.org	Harry	Von Hasseln	\N	1	\N	2026-02-01	2026-03-10
72	adevine@mcht.org	Amanda	Devine	Stewardship Director, MCHT	1	\N	2026-03-27	2026-03-27
40	ken.rosenberry@gmail.com	Kenster	Rosenberry	Computer Programmer, Retired	2	485	2026-02-01	2026-03-27
78	joshua.kenney@maine.gov	Josh	Kenney	\N	1	\N	2026-04-14	2026-04-14
82	ashley.wahlers@tacf.org	Ashley	Wahlers	\N	1	\N	2026-04-23	2026-04-23
83	hagueew@yahoo.com	Beth	Hague	\N	1	\N	2026-04-23	2026-04-23
84	dansully99@gmail.com	Dan	Sullivan	\N	1	\N	2026-04-23	2026-04-23
81	grammieturtle@gmail.com	Albert	Faust	\N	1	473	2026-04-23	2026-04-23
98	aandgreed@gmail.com	Andrew	Reed	\N	1	426	2026-04-23	2026-04-23
100	tklak@une.edu	Thomas	Klak	\N	1	364	2026-04-23	2026-04-23
99	roth1969@gmail.com	Brian	Roth	\N	1	403	2026-04-23	2026-04-23
77	jbates@gsmaine.org	Jeremy	Bates	\N	1	\N	2026-04-14	2026-04-27
80	kennellj@gmail.com	Jack 	Kennel	\N	1	144	2026-04-15	2026-05-09
79	beckyjclough@gmail.com	Becky	Clough	\N	2	\N	2026-04-15	2026-05-15
60	adeci@mcht.org	Andrew	Deci	Regional Stewardship Manager, MCHT	1	\N	2026-03-11	2026-05-29
90	heidimhec@aol.com	Heidi	Farber	\N	1	224	2026-04-23	2026-04-29
103	theodore.hathaway@maine.gov	Theodore	Hathaway	\N	1	79	2026-05-08	2026-05-08
104	hvf@cultivatingcommunity.org	Brian	Kriebel	Site Manager, Hurricane Valley Farm	1	170	2026-05-11	2026-05-11
57	sam-cycleshire@outlook.com	Sam	Brown	\N	1	79	2026-02-01	2026-07-13
105	recumbo@gmail.com	Ethan	Davis	\N	1	16	2026-05-11	2026-05-11
109	nskelton@auburnmaine.gov	Noel	Skelton	Arborist, City of Auburn	1	\N	2026-05-11	2026-05-11
111	aaron.z.witham@maine.edu	Aaron	Witham	Director of Sustainability	1	\N	2026-05-11	2026-05-11
110	smurch@lewistonmaine.gov	Steve	Murch	Arborist, City of Lewiston	1	227	2026-05-11	2026-05-11
106	es@wfltmaine.org	Es	Sweeney	Community Tree Steward	1	307	2026-05-11	2026-05-13
112	chemjames@gmail.com	Cary	James	\N	1	23	2026-05-13	2026-05-13
113	downeastforestryllc@gmail.com	Brittany	Mauricette	\N	1	23	2026-05-13	2026-05-13
114	grunt9th@gmail.com	Peter	Hayden	\N	1	275	2026-05-13	2026-05-13
115	joshua.waguli@maine.edu	Joshua	Waguli	\N	1	395	2026-05-13	2026-05-13
116	mschnek@gmail.com	Mary	Schneckenburger	\N	1	237	2026-05-13	2026-05-13
117	ribeiro1paulo@gmail.com	Paulo	Ribeiro	\N	1	343	2026-05-13	2026-05-13
118	ronald.lemin@gmail.com	Ron	Lemin	\N	1	25	2026-05-13	2026-05-13
119	talinrowe95@gmail.com	Talin	Rowe	\N	1	285	2026-05-13	2026-05-13
120	mhess@orono.org	Megan	Hess	Tree Warden	1	\N	2026-05-20	2026-05-20
121	corinnamgr@roadrunner.com	Emillie	Lemire	\N	1	\N	2026-05-20	2026-05-20
123	jalbury@mcht.org	Joelle	Albury	\N	1	\N	2026-05-20	2026-05-20
122	emarshall@mcht.org	Emily	Marshall	\N	1	\N	2026-05-20	2026-05-20
124	marisanborn@gmail.com	Mari	Sanborn	\N	1	32	2026-06-10	2026-06-10
125	alexhegeman@protonmail.com	Alexander	Hegeman	\N	1	32	2026-06-10	2026-06-10
126	rhyan@lelt.org	Rhyan	Paquereau	\N	1	52	2026-07-09	2026-07-09
127	dkeefinmaine@gmail.com	Deb	Keef	\N	1	79	2026-07-12	2026-07-12
35	schor.jacob@gmail.com	Jacob	Schor	\N	1	286	2026-02-01	2026-07-13
128	lorrie.drinkwater@UNKNOWN.COM	Lorrie	Drinkwater	\N	1	481	2026-08-06	2026-08-06
129	sean@retreeus.org	Sean	O'Connell	\N	1	19	2026-08-31	2026-08-31
130	maspeiss@myfairpoint.net	Arthur and Martha	Spiess	\N	1	153	2026-11-21	2026-11-21
\.


--
-- TOC entry 5326 (class 0 OID 763239)
-- Dependencies: 255
-- Data for Name: volunteer_interest; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.volunteer_interest (id, volunteer_id, interest_id) FROM stdin;
1	56	1
2	41	1
3	41	2
4	41	3
5	41	4
6	41	5
7	41	6
8	44	5
9	46	1
10	55	1
11	57	1
12	41	7
13	65	1
\.


--
-- TOC entry 5327 (class 0 OID 763245)
-- Dependencies: 256
-- Data for Name: volunteer_interest_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.volunteer_interest_type (id, interest) FROM stdin;
1	water
2	weed
3	fertilize
4	prune
5	plant
6	events
7	chaser
\.


--
-- TOC entry 5329 (class 0 OID 763263)
-- Dependencies: 259
-- Data for Name: volunteer_phone; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.volunteer_phone (id, volunteer_id, phone_type_id, number) FROM stdin;
1	53	1	2075774682
2	31	1	9785027907
3	28	1	6038090466
4	28	3	6034659516
5	37	1	9167194854
6	39	1	8476512073
7	38	1	8282592030
8	40	1	8142348686
10	42	1	8587757976
11	44	1	2079440661
12	44	3	2076474352
13	46	1	6176286263
14	47	1	2078813889
16	32	1	2076274471
17	61	1	2076532065
18	66	1	2078654469 x109
19	67	1	6039693970
20	68	1	2073385800
24	69	1	2073385800
25	65	1	2072328270
26	73	1	2076532065
27	74	1	6466109086
28	75	1	2077477836
29	60	1	2077379693
31	80	1	3144402743‬
32	79	1	6038345962‬
33	55	1	2072564444‬
34	41	1	2075954533
9	41	2	9783929519
35	86	1	2073176760
36	88	1	2077066913
37	81	1	2074780096
38	81	2	2072235761
15	47	2	2078623477
39	93	1	9785028460
40	91	1	2078410538
41	98	1	2073136545
42	98	2	2079482125
43	99	1	7807091393
44	100	1	2073919496
45	90	1	2073298489
46	103	3	2076936231
47	54	1	2073702240
48	104	1	8564708816
49	106	1	7818599839‬
50	109	1	2073336601 x1144‬
51	111	1	2072100304
52	103	1	2075572572
53	120	1	2078896105
54	112	1	2074784500
55	113	1	2072142875
56	121	1	2072785200
57	123	1	2072362739
30	115	1	4049848234
58	124	1	9785189263
59	125	1	4438767448
60	128	1	2016501849
61	21	1	2076936231
\.


--
-- TOC entry 5330 (class 0 OID 763277)
-- Dependencies: 261
-- Data for Name: volunteer_status_type; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.volunteer_status_type (id, status) FROM stdin;
1	active
2	inactive
3	deceased
\.


--
-- TOC entry 5359 (class 0 OID 763538)
-- Dependencies: 322
-- Data for Name: z_test_url; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.z_test_url (id, url, date_created, date_updated) FROM stdin;
6	https://five.epicollect.net/api/internal/media/cam-tree-maintenance?type=photo&format=entry_original&name=abaaba02-8fa7-4639-852d-a0031ba5ae96_1758563676.jpg	2026-02-22	2026-02-22
7	https://www.psu.edu	2026-02-22	2026-02-22
8	This is not a URL	2026-02-22	2026-02-22
\.


--
-- TOC entry 5728 (class 0 OID 0)
-- Dependencies: 373
-- Name: cc_tree_access_level_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_access_level_type_id_seq', 3, true);


--
-- TOC entry 5729 (class 0 OID 0)
-- Dependencies: 371
-- Name: cc_tree_access_path_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_access_path_type_id_seq', 5, true);


--
-- TOC entry 5730 (class 0 OID 0)
-- Dependencies: 403
-- Name: cc_tree_blight_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_blight_id_seq', 7, true);


--
-- TOC entry 5731 (class 0 OID 0)
-- Dependencies: 391
-- Name: cc_tree_blight_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_blight_type_id_seq', 4, true);


--
-- TOC entry 5732 (class 0 OID 0)
-- Dependencies: 393
-- Name: cc_tree_classification_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_classification_type_id_seq', 5, true);


--
-- TOC entry 5733 (class 0 OID 0)
-- Dependencies: 405
-- Name: cc_tree_damage_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_damage_id_seq', 1, false);


--
-- TOC entry 5734 (class 0 OID 0)
-- Dependencies: 387
-- Name: cc_tree_damage_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_damage_type_id_seq', 3, true);


--
-- TOC entry 5735 (class 0 OID 0)
-- Dependencies: 383
-- Name: cc_tree_density_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_density_type_id_seq', 2, true);


--
-- TOC entry 5736 (class 0 OID 0)
-- Dependencies: 375
-- Name: cc_tree_form_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_form_type_id_seq', 2, true);


--
-- TOC entry 5737 (class 0 OID 0)
-- Dependencies: 379
-- Name: cc_tree_harvest_method_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_harvest_method_type_id_seq', 4, true);


--
-- TOC entry 5738 (class 0 OID 0)
-- Dependencies: 399
-- Name: cc_tree_health_assessment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_health_assessment_id_seq', 11, true);


--
-- TOC entry 5739 (class 0 OID 0)
-- Dependencies: 367
-- Name: cc_tree_health_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_health_type_id_seq', 4, true);


--
-- TOC entry 5740 (class 0 OID 0)
-- Dependencies: 397
-- Name: cc_tree_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_id_seq', 11, true);


--
-- TOC entry 5741 (class 0 OID 0)
-- Dependencies: 395
-- Name: cc_tree_nuts_present_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_nuts_present_type_id_seq', 3, true);


--
-- TOC entry 5742 (class 0 OID 0)
-- Dependencies: 401
-- Name: cc_tree_photo_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_photo_id_seq', 20, true);


--
-- TOC entry 5743 (class 0 OID 0)
-- Dependencies: 385
-- Name: cc_tree_planted_or_wild_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_planted_or_wild_type_id_seq', 3, true);


--
-- TOC entry 5744 (class 0 OID 0)
-- Dependencies: 377
-- Name: cc_tree_pollination_method_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_pollination_method_type_id_seq', 5, true);


--
-- TOC entry 5745 (class 0 OID 0)
-- Dependencies: 407
-- Name: cc_tree_sprouting_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_sprouting_id_seq', 7, true);


--
-- TOC entry 5746 (class 0 OID 0)
-- Dependencies: 389
-- Name: cc_tree_sprouting_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_sprouting_type_id_seq', 4, true);


--
-- TOC entry 5747 (class 0 OID 0)
-- Dependencies: 381
-- Name: cc_tree_sun_availability_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_sun_availability_type_id_seq', 3, true);


--
-- TOC entry 5748 (class 0 OID 0)
-- Dependencies: 369
-- Name: cc_tree_viewing_restriction_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.cc_tree_viewing_restriction_type_id_seq', 4, true);


--
-- TOC entry 5749 (class 0 OID 0)
-- Dependencies: 281
-- Name: docs_web_links_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.docs_web_links_id_seq', 5, true);


--
-- TOC entry 5750 (class 0 OID 0)
-- Dependencies: 283
-- Name: epicollect_record_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.epicollect_record_type_id_seq', 8, true);


--
-- TOC entry 5751 (class 0 OID 0)
-- Dependencies: 284
-- Name: hub_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.hub_id_seq', 21, true);


--
-- TOC entry 5752 (class 0 OID 0)
-- Dependencies: 285
-- Name: organization_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.organization_id_seq', 42, true);


--
-- TOC entry 5753 (class 0 OID 0)
-- Dependencies: 286
-- Name: phone_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.phone_type_id_seq', 3, true);


--
-- TOC entry 5754 (class 0 OID 0)
-- Dependencies: 287
-- Name: site_hub_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.site_hub_id_seq', 51, true);


--
-- TOC entry 5755 (class 0 OID 0)
-- Dependencies: 288
-- Name: site_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.site_id_seq', 51, true);


--
-- TOC entry 5756 (class 0 OID 0)
-- Dependencies: 289
-- Name: town_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.town_id_seq', 488, true);


--
-- TOC entry 5757 (class 0 OID 0)
-- Dependencies: 290
-- Name: tree_access_level_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.tree_access_level_type_id_seq', 3, true);


--
-- TOC entry 5758 (class 0 OID 0)
-- Dependencies: 291
-- Name: tree_access_method_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.tree_access_method_type_id_seq', 3, true);


--
-- TOC entry 5759 (class 0 OID 0)
-- Dependencies: 292
-- Name: tree_access_path_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.tree_access_path_type_id_seq', 5, true);


--
-- TOC entry 5760 (class 0 OID 0)
-- Dependencies: 293
-- Name: tree_care_action_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.tree_care_action_id_seq', 7239, true);


--
-- TOC entry 5761 (class 0 OID 0)
-- Dependencies: 294
-- Name: tree_care_action_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.tree_care_action_type_id_seq', 4, true);


--
-- TOC entry 5762 (class 0 OID 0)
-- Dependencies: 295
-- Name: tree_form_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.tree_form_type_id_seq', 2, true);


--
-- TOC entry 5763 (class 0 OID 0)
-- Dependencies: 296
-- Name: tree_health_assesment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.tree_health_assesment_id_seq', 996, true);


--
-- TOC entry 5764 (class 0 OID 0)
-- Dependencies: 297
-- Name: tree_health_nuts_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.tree_health_nuts_type_id_seq', 3, true);


--
-- TOC entry 5765 (class 0 OID 0)
-- Dependencies: 298
-- Name: tree_health_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.tree_health_type_id_seq', 5, true);


--
-- TOC entry 5766 (class 0 OID 0)
-- Dependencies: 299
-- Name: tree_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.tree_id_seq', 423, true);


--
-- TOC entry 5767 (class 0 OID 0)
-- Dependencies: 300
-- Name: tree_parent_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.tree_parent_type_id_seq', 65, true);


--
-- TOC entry 5768 (class 0 OID 0)
-- Dependencies: 301
-- Name: tree_photo_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.tree_photo_id_seq', 791, true);


--
-- TOC entry 5769 (class 0 OID 0)
-- Dependencies: 302
-- Name: tree_planting_method_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.tree_planting_method_type_id_seq', 6, true);


--
-- TOC entry 5770 (class 0 OID 0)
-- Dependencies: 361
-- Name: tree_tag_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.tree_tag_id_seq', 2, true);


--
-- TOC entry 5771 (class 0 OID 0)
-- Dependencies: 317
-- Name: volunteer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.volunteer_id_seq', 130, true);


--
-- TOC entry 5772 (class 0 OID 0)
-- Dependencies: 318
-- Name: volunteer_interest_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.volunteer_interest_id_seq', 13, true);


--
-- TOC entry 5773 (class 0 OID 0)
-- Dependencies: 319
-- Name: volunteer_interest_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.volunteer_interest_type_id_seq', 7, true);


--
-- TOC entry 5774 (class 0 OID 0)
-- Dependencies: 320
-- Name: volunteer_phone_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.volunteer_phone_id_seq', 61, true);


--
-- TOC entry 5775 (class 0 OID 0)
-- Dependencies: 321
-- Name: volunteer_status_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.volunteer_status_type_id_seq', 3, true);


--
-- TOC entry 5776 (class 0 OID 0)
-- Dependencies: 323
-- Name: z_test_url_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.z_test_url_id_seq', 10, true);


--
-- TOC entry 4929 (class 2606 OID 1441812)
-- Name: cc_tree_access_level_type cc_tree_access_level_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_access_level_type
    ADD CONSTRAINT cc_tree_access_level_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4926 (class 2606 OID 1441801)
-- Name: cc_tree_access_path_type cc_tree_access_path_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_access_path_type
    ADD CONSTRAINT cc_tree_access_path_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4978 (class 2606 OID 1515604)
-- Name: cc_tree_blight cc_tree_blight_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_blight
    ADD CONSTRAINT cc_tree_blight_pkey PRIMARY KEY (id);


--
-- TOC entry 4956 (class 2606 OID 1450015)
-- Name: cc_tree_blight_type cc_tree_blight_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_blight_type
    ADD CONSTRAINT cc_tree_blight_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4959 (class 2606 OID 1490964)
-- Name: cc_tree_classification_type cc_tree_classification_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_classification_type
    ADD CONSTRAINT cc_tree_classification_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4981 (class 2606 OID 1515627)
-- Name: cc_tree_damage cc_tree_damage_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_damage
    ADD CONSTRAINT cc_tree_damage_pkey PRIMARY KEY (id);


--
-- TOC entry 4950 (class 2606 OID 1449993)
-- Name: cc_tree_damage_type cc_tree_damage_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_damage_type
    ADD CONSTRAINT cc_tree_damage_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4944 (class 2606 OID 1441889)
-- Name: cc_tree_density_type cc_tree_density_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_density_type
    ADD CONSTRAINT cc_tree_density_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4932 (class 2606 OID 1441823)
-- Name: cc_tree_form_type cc_tree_form_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_form_type
    ADD CONSTRAINT cc_tree_form_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4938 (class 2606 OID 1441857)
-- Name: cc_tree_harvest_method_type cc_tree_harvest_method_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_harvest_method_type
    ADD CONSTRAINT cc_tree_harvest_method_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4972 (class 2606 OID 1515541)
-- Name: cc_tree_health_assessment cc_tree_health_assessment_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_health_assessment
    ADD CONSTRAINT cc_tree_health_assessment_pkey PRIMARY KEY (id);


--
-- TOC entry 4920 (class 2606 OID 1425417)
-- Name: cc_tree_health_type cc_tree_health_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_health_type
    ADD CONSTRAINT cc_tree_health_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4962 (class 2606 OID 1499166)
-- Name: cc_tree_nuts_present_type cc_tree_nuts_present_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_nuts_present_type
    ADD CONSTRAINT cc_tree_nuts_present_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4975 (class 2606 OID 1515581)
-- Name: cc_tree_photo cc_tree_photo_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_photo
    ADD CONSTRAINT cc_tree_photo_pkey PRIMARY KEY (id);


--
-- TOC entry 4967 (class 2606 OID 1507351)
-- Name: cc_tree cc_tree_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree
    ADD CONSTRAINT cc_tree_pkey PRIMARY KEY (id);


--
-- TOC entry 4946 (class 2606 OID 1441900)
-- Name: cc_tree_planted_or_wild_type cc_tree_planted_or_wild_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_planted_or_wild_type
    ADD CONSTRAINT cc_tree_planted_or_wild_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4934 (class 2606 OID 1441846)
-- Name: cc_tree_pollination_method_type cc_tree_pollination_method_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_pollination_method_type
    ADD CONSTRAINT cc_tree_pollination_method_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4984 (class 2606 OID 1515651)
-- Name: cc_tree_sprouting cc_tree_sprouting_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_sprouting
    ADD CONSTRAINT cc_tree_sprouting_pkey PRIMARY KEY (id);


--
-- TOC entry 4952 (class 2606 OID 1450004)
-- Name: cc_tree_sprouting_type cc_tree_sprouting_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_sprouting_type
    ADD CONSTRAINT cc_tree_sprouting_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4940 (class 2606 OID 1441868)
-- Name: cc_tree_sun_availability_type cc_tree_sun_availability_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_sun_availability_type
    ADD CONSTRAINT cc_tree_sun_availability_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4922 (class 2606 OID 1433619)
-- Name: cc_tree_viewing_restriction_type cc_tree_viewing_restriction_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_viewing_restriction_type
    ADD CONSTRAINT cc_tree_viewing_restriction_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4910 (class 2606 OID 763549)
-- Name: docs_web_link docs_web_links_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.docs_web_link
    ADD CONSTRAINT docs_web_links_pkey PRIMARY KEY (id);


--
-- TOC entry 4912 (class 2606 OID 763551)
-- Name: epicollect_import_date epicollect_import_date_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.epicollect_import_date
    ADD CONSTRAINT epicollect_import_date_pkey PRIMARY KEY (epicollect_project);


--
-- TOC entry 4859 (class 2606 OID 763553)
-- Name: epicollect_record_type epicollect_record_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.epicollect_record_type
    ADD CONSTRAINT epicollect_record_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4832 (class 2606 OID 763555)
-- Name: hub hub_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.hub
    ADD CONSTRAINT hub_pkey PRIMARY KEY (id);


--
-- TOC entry 4840 (class 2606 OID 763557)
-- Name: organization organization_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.organization
    ADD CONSTRAINT organization_pkey PRIMARY KEY (id);


--
-- TOC entry 4903 (class 2606 OID 763559)
-- Name: phone_type phone_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.phone_type
    ADD CONSTRAINT phone_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4852 (class 2606 OID 763561)
-- Name: site_hub site_hub_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.site_hub
    ADD CONSTRAINT site_hub_pkey PRIMARY KEY (id);


--
-- TOC entry 4843 (class 2606 OID 763563)
-- Name: site site_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.site
    ADD CONSTRAINT site_pkey PRIMARY KEY (id);


--
-- TOC entry 4857 (class 2606 OID 763565)
-- Name: state state_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.state
    ADD CONSTRAINT state_pkey PRIMARY KEY (code);


--
-- TOC entry 4846 (class 2606 OID 763567)
-- Name: town town_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.town
    ADD CONSTRAINT town_pkey PRIMARY KEY (id);


--
-- TOC entry 4879 (class 2606 OID 763569)
-- Name: tree_access_level_type tree_access_level_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_access_level_type
    ADD CONSTRAINT tree_access_level_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4882 (class 2606 OID 763571)
-- Name: tree_access_method_type tree_access_method_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_access_method_type
    ADD CONSTRAINT tree_access_method_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4885 (class 2606 OID 763573)
-- Name: tree_access_path_type tree_access_path_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_access_path_type
    ADD CONSTRAINT tree_access_path_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4862 (class 2606 OID 763575)
-- Name: tree_care_action tree_care_action_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_care_action
    ADD CONSTRAINT tree_care_action_pkey PRIMARY KEY (id);


--
-- TOC entry 4865 (class 2606 OID 763577)
-- Name: tree_care_action_type tree_care_action_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_care_action_type
    ADD CONSTRAINT tree_care_action_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4888 (class 2606 OID 763579)
-- Name: tree_form_type tree_form_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_form_type
    ADD CONSTRAINT tree_form_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4867 (class 2606 OID 763581)
-- Name: tree_health_assessment tree_health_assesment_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_health_assessment
    ADD CONSTRAINT tree_health_assesment_pkey PRIMARY KEY (id);


--
-- TOC entry 4870 (class 2606 OID 763583)
-- Name: tree_health_nuts_type tree_health_nuts_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_health_nuts_type
    ADD CONSTRAINT tree_health_nuts_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4873 (class 2606 OID 763585)
-- Name: tree_health_type tree_health_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_health_type
    ADD CONSTRAINT tree_health_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4891 (class 2606 OID 763587)
-- Name: tree_parent_type tree_parent_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_parent_type
    ADD CONSTRAINT tree_parent_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4876 (class 2606 OID 763589)
-- Name: tree_photo tree_photo_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_photo
    ADD CONSTRAINT tree_photo_pkey PRIMARY KEY (id);


--
-- TOC entry 4849 (class 2606 OID 763591)
-- Name: tree tree_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree
    ADD CONSTRAINT tree_pkey PRIMARY KEY (id);


--
-- TOC entry 4893 (class 2606 OID 763593)
-- Name: tree_planting_method_type tree_planting_method_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_planting_method_type
    ADD CONSTRAINT tree_planting_method_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4916 (class 2606 OID 1351693)
-- Name: tree_tag tree_tag_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_tag
    ADD CONSTRAINT tree_tag_pkey PRIMARY KEY (id);


--
-- TOC entry 4896 (class 2606 OID 763595)
-- Name: volunteer_interest volunteer_interest_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.volunteer_interest
    ADD CONSTRAINT volunteer_interest_pkey PRIMARY KEY (id);


--
-- TOC entry 4900 (class 2606 OID 763597)
-- Name: volunteer_interest_type volunteer_interest_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.volunteer_interest_type
    ADD CONSTRAINT volunteer_interest_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4905 (class 2606 OID 763599)
-- Name: volunteer_phone volunteer_phone_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.volunteer_phone
    ADD CONSTRAINT volunteer_phone_pkey PRIMARY KEY (id);


--
-- TOC entry 4836 (class 2606 OID 763601)
-- Name: volunteer volunteer_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.volunteer
    ADD CONSTRAINT volunteer_pkey PRIMARY KEY (id);


--
-- TOC entry 4907 (class 2606 OID 763603)
-- Name: volunteer_status_type volunteer_status_type_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.volunteer_status_type
    ADD CONSTRAINT volunteer_status_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4914 (class 2606 OID 763605)
-- Name: z_test_url z_test_url_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.z_test_url
    ADD CONSTRAINT z_test_url_pkey PRIMARY KEY (id);


--
-- TOC entry 4927 (class 1259 OID 1441813)
-- Name: cc_tree_access_level_type_access_level_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_access_level_type_access_level_unique ON public.cc_tree_access_level_type USING btree (access_level);


--
-- TOC entry 4924 (class 1259 OID 1441802)
-- Name: cc_tree_access_path_type_access_path_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_access_path_type_access_path_unique ON public.cc_tree_access_path_type USING btree (access_path);


--
-- TOC entry 4976 (class 1259 OID 1515615)
-- Name: cc_tree_blight_health_assessment_id_and_blight_id_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_blight_health_assessment_id_and_blight_id_unique ON public.cc_tree_blight USING btree (health_assessment_id, blight_id);


--
-- TOC entry 4954 (class 1259 OID 1450016)
-- Name: cc_tree_blight_type_blight_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_blight_type_blight_unique ON public.cc_tree_blight_type USING btree (blight);


--
-- TOC entry 4963 (class 1259 OID 1507414)
-- Name: cc_tree_cc_tree_id_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_cc_tree_id_unique ON public.cc_tree USING btree (cc_tree_id);


--
-- TOC entry 4957 (class 1259 OID 1490965)
-- Name: cc_tree_classification_type_classification_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_classification_type_classification_unique ON public.cc_tree_classification_type USING btree (classification);


--
-- TOC entry 4979 (class 1259 OID 1515638)
-- Name: cc_tree_damage_health_assessment_id_and_damage_id_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_damage_health_assessment_id_and_damage_id_unique ON public.cc_tree_damage USING btree (health_assessment_id, damage_id);


--
-- TOC entry 4948 (class 1259 OID 1449994)
-- Name: cc_tree_damage_type_damage_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_damage_type_damage_unique ON public.cc_tree_damage_type USING btree (damage);


--
-- TOC entry 4942 (class 1259 OID 1441890)
-- Name: cc_tree_density_type_density_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_density_type_density_unique ON public.cc_tree_density_type USING btree (density);


--
-- TOC entry 4964 (class 1259 OID 1507413)
-- Name: cc_tree_epicollect_uuid_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_epicollect_uuid_unique ON public.cc_tree USING btree (epicollect_uuid);


--
-- TOC entry 4930 (class 1259 OID 1441824)
-- Name: cc_tree_form_type_form_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_form_type_form_unique ON public.cc_tree_form_type USING btree (form);


--
-- TOC entry 4965 (class 1259 OID 1507412)
-- Name: cc_tree_geog_index; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX cc_tree_geog_index ON public.cc_tree USING gist (geog);


--
-- TOC entry 4936 (class 1259 OID 1441858)
-- Name: cc_tree_harvest_method_type_harvest_method_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_harvest_method_type_harvest_method_unique ON public.cc_tree_harvest_method_type USING btree (harvest_method);


--
-- TOC entry 4970 (class 1259 OID 1515562)
-- Name: cc_tree_health_assessment_epicollect_uuid_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_health_assessment_epicollect_uuid_unique ON public.cc_tree_health_assessment USING btree (epicollect_uuid);


--
-- TOC entry 4918 (class 1259 OID 1425418)
-- Name: cc_tree_health_type_health_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_health_type_health_unique ON public.cc_tree_health_type USING btree (health);


--
-- TOC entry 4960 (class 1259 OID 1499167)
-- Name: cc_tree_nuts_present_type_nuts_present_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_nuts_present_type_nuts_present_unique ON public.cc_tree_nuts_present_type USING btree (nuts_present);


--
-- TOC entry 4973 (class 1259 OID 1515592)
-- Name: cc_tree_photo_filename_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_photo_filename_unique ON public.cc_tree_photo USING btree (filename);


--
-- TOC entry 4947 (class 1259 OID 1441901)
-- Name: cc_tree_planted_or_wild_type_planted_or_wild_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_planted_or_wild_type_planted_or_wild_unique ON public.cc_tree_planted_or_wild_type USING btree (planted_or_wild);


--
-- TOC entry 4935 (class 1259 OID 1441847)
-- Name: cc_tree_pollination_method_type_pollination_method_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_pollination_method_type_pollination_method_unique ON public.cc_tree_pollination_method_type USING btree (pollination_method);


--
-- TOC entry 4982 (class 1259 OID 1515662)
-- Name: cc_tree_sprouting_health_assessment_id_and_sprouting_id_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_sprouting_health_assessment_id_and_sprouting_id_unique ON public.cc_tree_sprouting USING btree (health_assessment_id, sprouting_id);


--
-- TOC entry 4953 (class 1259 OID 1450005)
-- Name: cc_tree_sprouting_type_sprouting_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_sprouting_type_sprouting_unique ON public.cc_tree_sprouting_type USING btree (sprouting);


--
-- TOC entry 4941 (class 1259 OID 1441869)
-- Name: cc_tree_sun_availability_type_sun_availability_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_sun_availability_type_sun_availability_unique ON public.cc_tree_sun_availability_type USING btree (sun_availability);


--
-- TOC entry 4968 (class 1259 OID 1507415)
-- Name: cc_tree_tacf_tree_id_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_tacf_tree_id_unique ON public.cc_tree USING btree (tacf_tree_id);


--
-- TOC entry 4969 (class 1259 OID 1507416)
-- Name: cc_tree_treesnap_tree_id_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_treesnap_tree_id_unique ON public.cc_tree USING btree (treesnap_tree_id);


--
-- TOC entry 4923 (class 1259 OID 1433620)
-- Name: cc_tree_viewing_restriction_type_viewing_restriction_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX cc_tree_viewing_restriction_type_viewing_restriction_unique ON public.cc_tree_viewing_restriction_type USING btree (viewing_restriction);


--
-- TOC entry 4860 (class 1259 OID 763606)
-- Name: epicollect_record_type_record_type_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX epicollect_record_type_record_type_unique ON public.epicollect_record_type USING btree (record_type);


--
-- TOC entry 4830 (class 1259 OID 763607)
-- Name: hub_name_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX hub_name_unique ON public.hub USING btree (name);


--
-- TOC entry 4837 (class 1259 OID 763608)
-- Name: organization_code_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX organization_code_unique ON public.organization USING btree (code);


--
-- TOC entry 4838 (class 1259 OID 763609)
-- Name: organization_name_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX organization_name_unique ON public.organization USING btree (name);


--
-- TOC entry 4901 (class 1259 OID 763610)
-- Name: phone_type_label_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX phone_type_label_unique ON public.phone_type USING btree (label);


--
-- TOC entry 4853 (class 1259 OID 763611)
-- Name: site_hub_site_id_and_hub_id_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX site_hub_site_id_and_hub_id_unique ON public.site_hub USING btree (site_id, hub_id);


--
-- TOC entry 4841 (class 1259 OID 763612)
-- Name: site_name_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX site_name_unique ON public.site USING btree (name);


--
-- TOC entry 4854 (class 1259 OID 763613)
-- Name: state_code_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX state_code_unique ON public.state USING btree (code);


--
-- TOC entry 4855 (class 1259 OID 763614)
-- Name: state_name_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX state_name_unique ON public.state USING btree (name);


--
-- TOC entry 4844 (class 1259 OID 763615)
-- Name: town_name_and_state_code_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX town_name_and_state_code_unique ON public.town USING btree (name, state_code);


--
-- TOC entry 4877 (class 1259 OID 763616)
-- Name: tree_access_level_type_access_level_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX tree_access_level_type_access_level_unique ON public.tree_access_level_type USING btree (access_level);


--
-- TOC entry 4880 (class 1259 OID 763617)
-- Name: tree_access_method_type_access_method_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX tree_access_method_type_access_method_unique ON public.tree_access_method_type USING btree (access_method);


--
-- TOC entry 4883 (class 1259 OID 763618)
-- Name: tree_access_path_type_access_path_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX tree_access_path_type_access_path_unique ON public.tree_access_path_type USING btree (access_path);


--
-- TOC entry 4863 (class 1259 OID 763619)
-- Name: tree_care_action_type_care_action_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX tree_care_action_type_care_action_unique ON public.tree_care_action_type USING btree (care_action);


--
-- TOC entry 4886 (class 1259 OID 763620)
-- Name: tree_form_type_form_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX tree_form_type_form_unique ON public.tree_form_type USING btree (form);


--
-- TOC entry 4847 (class 1259 OID 763621)
-- Name: tree_geog_index; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX tree_geog_index ON public.tree USING gist (geog);


--
-- TOC entry 4868 (class 1259 OID 763622)
-- Name: tree_health_nuts_type_nuts_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX tree_health_nuts_type_nuts_unique ON public.tree_health_nuts_type USING btree (nuts);


--
-- TOC entry 4871 (class 1259 OID 763623)
-- Name: tree_health_type_health_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX tree_health_type_health_unique ON public.tree_health_type USING btree (health);


--
-- TOC entry 4889 (class 1259 OID 763624)
-- Name: tree_parent_type_parent_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX tree_parent_type_parent_unique ON public.tree_parent_type USING btree (parent);


--
-- TOC entry 4874 (class 1259 OID 763625)
-- Name: tree_photo_filename_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX tree_photo_filename_unique ON public.tree_photo USING btree (filename);


--
-- TOC entry 4894 (class 1259 OID 763626)
-- Name: tree_planting_method_type_planting_method_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX tree_planting_method_type_planting_method_unique ON public.tree_planting_method_type USING btree (planting_method);


--
-- TOC entry 4850 (class 1259 OID 763627)
-- Name: tree_site_id_and_tag_id_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX tree_site_id_and_tag_id_unique ON public.tree USING btree (site_id, tag_id);


--
-- TOC entry 4917 (class 1259 OID 1351694)
-- Name: tree_tag_tag_id_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX tree_tag_tag_id_unique ON public.tree_tag USING btree (tag_id);


--
-- TOC entry 4833 (class 1259 OID 763628)
-- Name: volunteer_email_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX volunteer_email_unique ON public.volunteer USING btree (email);


--
-- TOC entry 4834 (class 1259 OID 763629)
-- Name: volunteer_first_name_and_last_name_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX volunteer_first_name_and_last_name_unique ON public.volunteer USING btree (first_name, last_name);


--
-- TOC entry 4898 (class 1259 OID 763630)
-- Name: volunteer_interest_type_interest_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX volunteer_interest_type_interest_unique ON public.volunteer_interest_type USING btree (interest);


--
-- TOC entry 4897 (class 1259 OID 763631)
-- Name: volunteer_interest_volunteer_id_and_interest_id_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX volunteer_interest_volunteer_id_and_interest_id_unique ON public.volunteer_interest USING btree (volunteer_id, interest_id);


--
-- TOC entry 4908 (class 1259 OID 763632)
-- Name: volunteer_status_type_status_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX volunteer_status_type_status_unique ON public.volunteer_status_type USING btree (status);


--
-- TOC entry 5063 (class 2620 OID 1507417)
-- Name: cc_tree camtrees_manage_dates; Type: TRIGGER; Schema: public; Owner: neondb_owner
--

CREATE TRIGGER camtrees_manage_dates BEFORE INSERT OR UPDATE ON public.cc_tree FOR EACH ROW EXECUTE FUNCTION public.camtrees_manage_dates();


--
-- TOC entry 5067 (class 2620 OID 1515616)
-- Name: cc_tree_blight camtrees_manage_dates; Type: TRIGGER; Schema: public; Owner: neondb_owner
--

CREATE TRIGGER camtrees_manage_dates BEFORE INSERT OR UPDATE ON public.cc_tree_blight FOR EACH ROW EXECUTE FUNCTION public.camtrees_manage_dates();


--
-- TOC entry 5068 (class 2620 OID 1515639)
-- Name: cc_tree_damage camtrees_manage_dates; Type: TRIGGER; Schema: public; Owner: neondb_owner
--

CREATE TRIGGER camtrees_manage_dates BEFORE INSERT OR UPDATE ON public.cc_tree_damage FOR EACH ROW EXECUTE FUNCTION public.camtrees_manage_dates();


--
-- TOC entry 5065 (class 2620 OID 1515563)
-- Name: cc_tree_health_assessment camtrees_manage_dates; Type: TRIGGER; Schema: public; Owner: neondb_owner
--

CREATE TRIGGER camtrees_manage_dates BEFORE INSERT OR UPDATE ON public.cc_tree_health_assessment FOR EACH ROW EXECUTE FUNCTION public.camtrees_manage_dates();


--
-- TOC entry 5066 (class 2620 OID 1515593)
-- Name: cc_tree_photo camtrees_manage_dates; Type: TRIGGER; Schema: public; Owner: neondb_owner
--

CREATE TRIGGER camtrees_manage_dates BEFORE INSERT OR UPDATE ON public.cc_tree_photo FOR EACH ROW EXECUTE FUNCTION public.camtrees_manage_dates();


--
-- TOC entry 5069 (class 2620 OID 1515663)
-- Name: cc_tree_sprouting camtrees_manage_dates; Type: TRIGGER; Schema: public; Owner: neondb_owner
--

CREATE TRIGGER camtrees_manage_dates BEFORE INSERT OR UPDATE ON public.cc_tree_sprouting FOR EACH ROW EXECUTE FUNCTION public.camtrees_manage_dates();


--
-- TOC entry 5053 (class 2620 OID 763633)
-- Name: hub camtrees_manage_dates; Type: TRIGGER; Schema: public; Owner: neondb_owner
--

CREATE TRIGGER camtrees_manage_dates BEFORE INSERT OR UPDATE ON public.hub FOR EACH ROW EXECUTE FUNCTION public.camtrees_manage_dates();


--
-- TOC entry 5055 (class 2620 OID 763634)
-- Name: organization camtrees_manage_dates; Type: TRIGGER; Schema: public; Owner: neondb_owner
--

CREATE TRIGGER camtrees_manage_dates BEFORE INSERT OR UPDATE ON public.organization FOR EACH ROW EXECUTE FUNCTION public.camtrees_manage_dates();


--
-- TOC entry 5056 (class 2620 OID 763635)
-- Name: site camtrees_manage_dates; Type: TRIGGER; Schema: public; Owner: neondb_owner
--

CREATE TRIGGER camtrees_manage_dates BEFORE INSERT OR UPDATE ON public.site FOR EACH ROW EXECUTE FUNCTION public.camtrees_manage_dates();


--
-- TOC entry 5057 (class 2620 OID 763636)
-- Name: tree camtrees_manage_dates; Type: TRIGGER; Schema: public; Owner: neondb_owner
--

CREATE TRIGGER camtrees_manage_dates BEFORE INSERT OR UPDATE ON public.tree FOR EACH ROW EXECUTE FUNCTION public.camtrees_manage_dates();


--
-- TOC entry 5058 (class 2620 OID 763637)
-- Name: tree_care_action camtrees_manage_dates; Type: TRIGGER; Schema: public; Owner: neondb_owner
--

CREATE TRIGGER camtrees_manage_dates BEFORE INSERT OR UPDATE ON public.tree_care_action FOR EACH ROW EXECUTE FUNCTION public.camtrees_manage_dates();


--
-- TOC entry 5059 (class 2620 OID 763638)
-- Name: tree_health_assessment camtrees_manage_dates; Type: TRIGGER; Schema: public; Owner: neondb_owner
--

CREATE TRIGGER camtrees_manage_dates BEFORE INSERT OR UPDATE ON public.tree_health_assessment FOR EACH ROW EXECUTE FUNCTION public.camtrees_manage_dates();


--
-- TOC entry 5060 (class 2620 OID 763639)
-- Name: tree_photo camtrees_manage_dates; Type: TRIGGER; Schema: public; Owner: neondb_owner
--

CREATE TRIGGER camtrees_manage_dates BEFORE INSERT OR UPDATE ON public.tree_photo FOR EACH ROW EXECUTE FUNCTION public.camtrees_manage_dates();


--
-- TOC entry 5062 (class 2620 OID 1351695)
-- Name: tree_tag camtrees_manage_dates; Type: TRIGGER; Schema: public; Owner: neondb_owner
--

CREATE TRIGGER camtrees_manage_dates BEFORE INSERT OR UPDATE ON public.tree_tag FOR EACH ROW EXECUTE FUNCTION public.camtrees_manage_dates();


--
-- TOC entry 5054 (class 2620 OID 763640)
-- Name: volunteer camtrees_manage_dates; Type: TRIGGER; Schema: public; Owner: neondb_owner
--

CREATE TRIGGER camtrees_manage_dates BEFORE INSERT OR UPDATE ON public.volunteer FOR EACH ROW EXECUTE FUNCTION public.camtrees_manage_dates();


--
-- TOC entry 5061 (class 2620 OID 763641)
-- Name: z_test_url camtrees_manage_dates; Type: TRIGGER; Schema: public; Owner: neondb_owner
--

CREATE TRIGGER camtrees_manage_dates BEFORE INSERT OR UPDATE ON public.z_test_url FOR EACH ROW EXECUTE FUNCTION public.camtrees_manage_dates();


--
-- TOC entry 5064 (class 2620 OID 1507418)
-- Name: cc_tree camtrees_set_cc_tree_id; Type: TRIGGER; Schema: public; Owner: neondb_owner
--

CREATE TRIGGER camtrees_set_cc_tree_id BEFORE INSERT ON public.cc_tree FOR EACH ROW EXECUTE FUNCTION public.camtrees_set_cc_tree_id();


--
-- TOC entry 5029 (class 2606 OID 1507372)
-- Name: cc_tree cc_tree_access_level_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree
    ADD CONSTRAINT cc_tree_access_level_id_fkey FOREIGN KEY (access_level_id) REFERENCES public.cc_tree_access_level_type(id);


--
-- TOC entry 5030 (class 2606 OID 1507367)
-- Name: cc_tree cc_tree_access_path_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree
    ADD CONSTRAINT cc_tree_access_path_id_fkey FOREIGN KEY (access_path_id) REFERENCES public.cc_tree_access_path_type(id);


--
-- TOC entry 5047 (class 2606 OID 1515610)
-- Name: cc_tree_blight cc_tree_blight_blight_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_blight
    ADD CONSTRAINT cc_tree_blight_blight_id_fkey FOREIGN KEY (blight_id) REFERENCES public.cc_tree_blight_type(id);


--
-- TOC entry 5048 (class 2606 OID 1515605)
-- Name: cc_tree_blight cc_tree_blight_health_assessment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_blight
    ADD CONSTRAINT cc_tree_blight_health_assessment_id_fkey FOREIGN KEY (health_assessment_id) REFERENCES public.cc_tree_health_assessment(id);


--
-- TOC entry 5031 (class 2606 OID 1507377)
-- Name: cc_tree cc_tree_classification_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree
    ADD CONSTRAINT cc_tree_classification_id_fkey FOREIGN KEY (classification_id) REFERENCES public.cc_tree_classification_type(id);


--
-- TOC entry 5049 (class 2606 OID 1515633)
-- Name: cc_tree_damage cc_tree_damage_damage_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_damage
    ADD CONSTRAINT cc_tree_damage_damage_id_fkey FOREIGN KEY (damage_id) REFERENCES public.cc_tree_damage_type(id);


--
-- TOC entry 5050 (class 2606 OID 1515628)
-- Name: cc_tree_damage cc_tree_damage_health_assessment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_damage
    ADD CONSTRAINT cc_tree_damage_health_assessment_id_fkey FOREIGN KEY (health_assessment_id) REFERENCES public.cc_tree_health_assessment(id);


--
-- TOC entry 5032 (class 2606 OID 1507382)
-- Name: cc_tree cc_tree_form_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree
    ADD CONSTRAINT cc_tree_form_id_fkey FOREIGN KEY (form_id) REFERENCES public.cc_tree_form_type(id);


--
-- TOC entry 5033 (class 2606 OID 1507392)
-- Name: cc_tree cc_tree_harvest_method_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree
    ADD CONSTRAINT cc_tree_harvest_method_id_fkey FOREIGN KEY (harvest_method_id) REFERENCES public.cc_tree_harvest_method_type(id);


--
-- TOC entry 5041 (class 2606 OID 1515557)
-- Name: cc_tree_health_assessment cc_tree_health_assessment_cc_tree_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_health_assessment
    ADD CONSTRAINT cc_tree_health_assessment_cc_tree_id_fkey FOREIGN KEY (cc_tree_id) REFERENCES public.cc_tree(id);


--
-- TOC entry 5042 (class 2606 OID 1515547)
-- Name: cc_tree_health_assessment cc_tree_health_assessment_health_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_health_assessment
    ADD CONSTRAINT cc_tree_health_assessment_health_id_fkey FOREIGN KEY (health_id) REFERENCES public.cc_tree_health_type(id);


--
-- TOC entry 5043 (class 2606 OID 1515552)
-- Name: cc_tree_health_assessment cc_tree_health_assessment_nuts_present_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_health_assessment
    ADD CONSTRAINT cc_tree_health_assessment_nuts_present_id_fkey FOREIGN KEY (nuts_present_id) REFERENCES public.cc_tree_nuts_present_type(id);


--
-- TOC entry 5044 (class 2606 OID 1515542)
-- Name: cc_tree_health_assessment cc_tree_health_assessment_volunteer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_health_assessment
    ADD CONSTRAINT cc_tree_health_assessment_volunteer_id_fkey FOREIGN KEY (volunteer_id) REFERENCES public.volunteer(id);


--
-- TOC entry 5045 (class 2606 OID 1515587)
-- Name: cc_tree_photo cc_tree_photo_cc_tree_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_photo
    ADD CONSTRAINT cc_tree_photo_cc_tree_id_fkey FOREIGN KEY (cc_tree_id) REFERENCES public.cc_tree(id);


--
-- TOC entry 5046 (class 2606 OID 1515582)
-- Name: cc_tree_photo cc_tree_photo_volunteer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_photo
    ADD CONSTRAINT cc_tree_photo_volunteer_id_fkey FOREIGN KEY (volunteer_id) REFERENCES public.volunteer(id);


--
-- TOC entry 5034 (class 2606 OID 1507407)
-- Name: cc_tree cc_tree_planted_or_wild_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree
    ADD CONSTRAINT cc_tree_planted_or_wild_id_fkey FOREIGN KEY (planted_or_wild_id) REFERENCES public.cc_tree_planted_or_wild_type(id);


--
-- TOC entry 5035 (class 2606 OID 1507387)
-- Name: cc_tree cc_tree_pollination_method_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree
    ADD CONSTRAINT cc_tree_pollination_method_id_fkey FOREIGN KEY (pollination_method_id) REFERENCES public.cc_tree_pollination_method_type(id);


--
-- TOC entry 5051 (class 2606 OID 1515652)
-- Name: cc_tree_sprouting cc_tree_sprouting_health_assessment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_sprouting
    ADD CONSTRAINT cc_tree_sprouting_health_assessment_id_fkey FOREIGN KEY (health_assessment_id) REFERENCES public.cc_tree_health_assessment(id);


--
-- TOC entry 5052 (class 2606 OID 1515657)
-- Name: cc_tree_sprouting cc_tree_sprouting_sprouting_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree_sprouting
    ADD CONSTRAINT cc_tree_sprouting_sprouting_id_fkey FOREIGN KEY (sprouting_id) REFERENCES public.cc_tree_sprouting_type(id);


--
-- TOC entry 5036 (class 2606 OID 1507397)
-- Name: cc_tree cc_tree_sun_availability_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree
    ADD CONSTRAINT cc_tree_sun_availability_id_fkey FOREIGN KEY (sun_availability_id) REFERENCES public.cc_tree_sun_availability_type(id);


--
-- TOC entry 5037 (class 2606 OID 1507402)
-- Name: cc_tree cc_tree_tree_density_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree
    ADD CONSTRAINT cc_tree_tree_density_id_fkey FOREIGN KEY (tree_density_id) REFERENCES public.cc_tree_density_type(id);


--
-- TOC entry 5038 (class 2606 OID 1507362)
-- Name: cc_tree cc_tree_tree_town_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree
    ADD CONSTRAINT cc_tree_tree_town_id_fkey FOREIGN KEY (tree_town_id) REFERENCES public.town(id);


--
-- TOC entry 5039 (class 2606 OID 1507357)
-- Name: cc_tree cc_tree_viewing_restriction_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree
    ADD CONSTRAINT cc_tree_viewing_restriction_id_fkey FOREIGN KEY (viewing_restriction_id) REFERENCES public.cc_tree_viewing_restriction_type(id);


--
-- TOC entry 5040 (class 2606 OID 1507352)
-- Name: cc_tree cc_tree_volunteer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.cc_tree
    ADD CONSTRAINT cc_tree_volunteer_id_fkey FOREIGN KEY (volunteer_id) REFERENCES public.volunteer(id);


--
-- TOC entry 4985 (class 2606 OID 763642)
-- Name: hub hub_captain_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.hub
    ADD CONSTRAINT hub_captain_fkey FOREIGN KEY (captain_id) REFERENCES public.volunteer(id);


--
-- TOC entry 4986 (class 2606 OID 763647)
-- Name: hub hub_lieutenant_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.hub
    ADD CONSTRAINT hub_lieutenant_fkey FOREIGN KEY (lieutenant_id) REFERENCES public.volunteer(id);


--
-- TOC entry 4989 (class 2606 OID 763652)
-- Name: organization organization_volunteer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.organization
    ADD CONSTRAINT organization_volunteer_id_fkey FOREIGN KEY (volunteer_id) REFERENCES public.volunteer(id);


--
-- TOC entry 5008 (class 2606 OID 763657)
-- Name: site_hub site_hub_hub_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.site_hub
    ADD CONSTRAINT site_hub_hub_id_fkey FOREIGN KEY (hub_id) REFERENCES public.hub(id);


--
-- TOC entry 5009 (class 2606 OID 763662)
-- Name: site_hub site_hub_site_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.site_hub
    ADD CONSTRAINT site_hub_site_id_fkey FOREIGN KEY (site_id) REFERENCES public.site(id);


--
-- TOC entry 4990 (class 2606 OID 763667)
-- Name: site site_organization_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.site
    ADD CONSTRAINT site_organization_id_fkey FOREIGN KEY (organization_id) REFERENCES public.organization(id);


--
-- TOC entry 4991 (class 2606 OID 763672)
-- Name: site site_primary_caretaker_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.site
    ADD CONSTRAINT site_primary_caretaker_id_fkey FOREIGN KEY (primary_caretaker_id) REFERENCES public.volunteer(id);


--
-- TOC entry 4992 (class 2606 OID 763677)
-- Name: site site_secondary_caretaker_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.site
    ADD CONSTRAINT site_secondary_caretaker_id_fkey FOREIGN KEY (secondary_caretaker_id) REFERENCES public.volunteer(id);


--
-- TOC entry 4993 (class 2606 OID 763682)
-- Name: site site_town_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.site
    ADD CONSTRAINT site_town_id_fkey FOREIGN KEY (town_id) REFERENCES public.town(id);


--
-- TOC entry 4994 (class 2606 OID 763687)
-- Name: site site_volunteer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.site
    ADD CONSTRAINT site_volunteer_id_fkey FOREIGN KEY (volunteer_id) REFERENCES public.volunteer(id);


--
-- TOC entry 4995 (class 2606 OID 763692)
-- Name: town town_state_code_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.town
    ADD CONSTRAINT town_state_code_fkey FOREIGN KEY (state_code) REFERENCES public.state(code);


--
-- TOC entry 4996 (class 2606 OID 763697)
-- Name: tree tree_access_level_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree
    ADD CONSTRAINT tree_access_level_type_id_fkey FOREIGN KEY (access_level_id) REFERENCES public.tree_access_level_type(id);


--
-- TOC entry 4997 (class 2606 OID 763702)
-- Name: tree tree_access_method_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree
    ADD CONSTRAINT tree_access_method_type_id_fkey FOREIGN KEY (access_method_id) REFERENCES public.tree_access_method_type(id);


--
-- TOC entry 4998 (class 2606 OID 763707)
-- Name: tree tree_access_path_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree
    ADD CONSTRAINT tree_access_path_type_id_fkey FOREIGN KEY (access_path_id) REFERENCES public.tree_access_path_type(id);


--
-- TOC entry 5010 (class 2606 OID 763712)
-- Name: tree_care_action tree_care_action_care_action_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_care_action
    ADD CONSTRAINT tree_care_action_care_action_id_fkey FOREIGN KEY (care_action_id) REFERENCES public.tree_care_action_type(id);


--
-- TOC entry 5011 (class 2606 OID 763717)
-- Name: tree_care_action tree_care_action_epicollect_record_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_care_action
    ADD CONSTRAINT tree_care_action_epicollect_record_type_id_fkey FOREIGN KEY (epicollect_record_type_id) REFERENCES public.epicollect_record_type(id);


--
-- TOC entry 5012 (class 2606 OID 763722)
-- Name: tree_care_action tree_care_action_tree_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_care_action
    ADD CONSTRAINT tree_care_action_tree_id_fkey FOREIGN KEY (tree_id) REFERENCES public.tree(id);


--
-- TOC entry 5013 (class 2606 OID 763727)
-- Name: tree_care_action tree_care_action_volunteer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_care_action
    ADD CONSTRAINT tree_care_action_volunteer_id_fkey FOREIGN KEY (volunteer_id) REFERENCES public.volunteer(id);


--
-- TOC entry 4999 (class 2606 OID 763732)
-- Name: tree tree_epicollect_record_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree
    ADD CONSTRAINT tree_epicollect_record_type_id_fkey FOREIGN KEY (epicollect_record_type_id) REFERENCES public.epicollect_record_type(id);


--
-- TOC entry 5000 (class 2606 OID 763737)
-- Name: tree tree_father_tree_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree
    ADD CONSTRAINT tree_father_tree_id_fkey FOREIGN KEY (father_tree_id) REFERENCES public.tree_parent_type(id);


--
-- TOC entry 5001 (class 2606 OID 763742)
-- Name: tree tree_form_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree
    ADD CONSTRAINT tree_form_id_fkey FOREIGN KEY (form_id) REFERENCES public.tree_form_type(id);


--
-- TOC entry 5014 (class 2606 OID 763747)
-- Name: tree_health_assessment tree_health_assesment_epicollect_record_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_health_assessment
    ADD CONSTRAINT tree_health_assesment_epicollect_record_type_id_fkey FOREIGN KEY (epicollect_record_type_id) REFERENCES public.epicollect_record_type(id);


--
-- TOC entry 5015 (class 2606 OID 763752)
-- Name: tree_health_assessment tree_health_assesment_health_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_health_assessment
    ADD CONSTRAINT tree_health_assesment_health_id_fkey FOREIGN KEY (health_id) REFERENCES public.tree_health_type(id);


--
-- TOC entry 5016 (class 2606 OID 763757)
-- Name: tree_health_assessment tree_health_assesment_nuts_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_health_assessment
    ADD CONSTRAINT tree_health_assesment_nuts_id_fkey FOREIGN KEY (nuts_id) REFERENCES public.tree_health_nuts_type(id);


--
-- TOC entry 5017 (class 2606 OID 763762)
-- Name: tree_health_assessment tree_health_assesment_volunteer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_health_assessment
    ADD CONSTRAINT tree_health_assesment_volunteer_id_fkey FOREIGN KEY (volunteer_id) REFERENCES public.volunteer(id);


--
-- TOC entry 5018 (class 2606 OID 763767)
-- Name: tree_health_assessment tree_health_assessment_tree_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_health_assessment
    ADD CONSTRAINT tree_health_assessment_tree_id_fkey FOREIGN KEY (tree_id) REFERENCES public.tree(id);


--
-- TOC entry 5002 (class 2606 OID 763772)
-- Name: tree tree_mother_tree_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree
    ADD CONSTRAINT tree_mother_tree_id_fkey FOREIGN KEY (mother_tree_id) REFERENCES public.tree_parent_type(id);


--
-- TOC entry 5019 (class 2606 OID 763777)
-- Name: tree_photo tree_photo_epicollect_record_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_photo
    ADD CONSTRAINT tree_photo_epicollect_record_type_id_fkey FOREIGN KEY (epicollect_record_type_id) REFERENCES public.epicollect_record_type(id);


--
-- TOC entry 5020 (class 2606 OID 763782)
-- Name: tree_photo tree_photo_tree_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_photo
    ADD CONSTRAINT tree_photo_tree_id_fkey FOREIGN KEY (tree_id) REFERENCES public.tree(id);


--
-- TOC entry 5021 (class 2606 OID 763787)
-- Name: tree_photo tree_photo_volunteer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_photo
    ADD CONSTRAINT tree_photo_volunteer_id_fkey FOREIGN KEY (volunteer_id) REFERENCES public.volunteer(id);


--
-- TOC entry 5003 (class 2606 OID 763792)
-- Name: tree tree_planting_method_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree
    ADD CONSTRAINT tree_planting_method_id_fkey FOREIGN KEY (planting_method_id) REFERENCES public.tree_planting_method_type(id);


--
-- TOC entry 5004 (class 2606 OID 763797)
-- Name: tree tree_primary_caretaker_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree
    ADD CONSTRAINT tree_primary_caretaker_id_fkey FOREIGN KEY (primary_caretaker_id) REFERENCES public.volunteer(id);


--
-- TOC entry 5005 (class 2606 OID 763802)
-- Name: tree tree_secondary_caretaker_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree
    ADD CONSTRAINT tree_secondary_caretaker_id_fkey FOREIGN KEY (secondary_caretaker_id) REFERENCES public.volunteer(id);


--
-- TOC entry 5006 (class 2606 OID 763807)
-- Name: tree tree_site_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree
    ADD CONSTRAINT tree_site_id_fkey FOREIGN KEY (site_id) REFERENCES public.site(id);


--
-- TOC entry 5026 (class 2606 OID 1351696)
-- Name: tree_tag tree_tag_father_tree_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_tag
    ADD CONSTRAINT tree_tag_father_tree_id_fkey FOREIGN KEY (father_tree_id) REFERENCES public.tree_parent_type(id);


--
-- TOC entry 5027 (class 2606 OID 1351701)
-- Name: tree_tag tree_tag_mother_tree_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_tag
    ADD CONSTRAINT tree_tag_mother_tree_id_fkey FOREIGN KEY (mother_tree_id) REFERENCES public.tree_parent_type(id);


--
-- TOC entry 5028 (class 2606 OID 1351706)
-- Name: tree_tag tree_tag_volunteer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree_tag
    ADD CONSTRAINT tree_tag_volunteer_id_fkey FOREIGN KEY (volunteer_id) REFERENCES public.volunteer(id);


--
-- TOC entry 5007 (class 2606 OID 763812)
-- Name: tree tree_volunteer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tree
    ADD CONSTRAINT tree_volunteer_id_fkey FOREIGN KEY (volunteer_id) REFERENCES public.volunteer(id);


--
-- TOC entry 5022 (class 2606 OID 763817)
-- Name: volunteer_interest volunteer_interest_interest_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.volunteer_interest
    ADD CONSTRAINT volunteer_interest_interest_id_fkey FOREIGN KEY (interest_id) REFERENCES public.volunteer_interest_type(id);


--
-- TOC entry 5023 (class 2606 OID 763822)
-- Name: volunteer_interest volunteer_interest_volunteer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.volunteer_interest
    ADD CONSTRAINT volunteer_interest_volunteer_id_fkey FOREIGN KEY (volunteer_id) REFERENCES public.volunteer(id);


--
-- TOC entry 5024 (class 2606 OID 763827)
-- Name: volunteer_phone volunteer_phone_phone_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.volunteer_phone
    ADD CONSTRAINT volunteer_phone_phone_type_id_fkey FOREIGN KEY (phone_type_id) REFERENCES public.phone_type(id);


--
-- TOC entry 5025 (class 2606 OID 763832)
-- Name: volunteer_phone volunteer_phone_volunteer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.volunteer_phone
    ADD CONSTRAINT volunteer_phone_volunteer_id_fkey FOREIGN KEY (volunteer_id) REFERENCES public.volunteer(id);


--
-- TOC entry 4987 (class 2606 OID 763837)
-- Name: volunteer volunteer_status_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.volunteer
    ADD CONSTRAINT volunteer_status_id_fkey FOREIGN KEY (status_id) REFERENCES public.volunteer_status_type(id);


--
-- TOC entry 4988 (class 2606 OID 763842)
-- Name: volunteer volunteer_town_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.volunteer
    ADD CONSTRAINT volunteer_town_id_fkey FOREIGN KEY (town_id) REFERENCES public.town(id);


--
-- TOC entry 3565 (class 826 OID 802817)
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: cloud_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE cloud_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO neon_superuser WITH GRANT OPTION;


--
-- TOC entry 3566 (class 826 OID 802816)
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: cloud_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE cloud_admin IN SCHEMA public GRANT ALL ON TABLES TO neon_superuser WITH GRANT OPTION;


-- Completed on 2026-12-29 11:19:40 EST

--
-- PostgreSQL database dump complete
--

\unrestrict Xct4hRQJsBHufvtSqRKpqqGuMFDwxCbeE8J9ar32ZngM6K57gke9Vp3mzcyYr77

--
-- Database "empty_db_for_connection_by_github_action" dump
--

--
-- PostgreSQL database dump
--

\restrict UPCrrm54UsC4GtAmsH94wIESEQHlMajUEJPBG6Gg0lPsSs6k5zX958SelolTxHv

-- Dumped from database version 18.7 (70668ff2)
-- Dumped by pg_dump version 18.1 (Postgres.app)

-- Started on 2026-12-29 11:19:40 EST

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 3418 (class 1262 OID 40960)
-- Name: empty_db_for_connection_by_github_action; Type: DATABASE; Schema: -; Owner: neondb_owner
--

CREATE DATABASE empty_db_for_connection_by_github_action WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = builtin LOCALE = 'C.UTF-8' BUILTIN_LOCALE = 'C.UTF-8';


ALTER DATABASE empty_db_for_connection_by_github_action OWNER TO neondb_owner;

\unrestrict UPCrrm54UsC4GtAmsH94wIESEQHlMajUEJPBG6Gg0lPsSs6k5zX958SelolTxHv
\connect empty_db_for_connection_by_github_action
\restrict UPCrrm54UsC4GtAmsH94wIESEQHlMajUEJPBG6Gg0lPsSs6k5zX958SelolTxHv

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 3419 (class 0 OID 0)
-- Dependencies: 3418
-- Name: DATABASE empty_db_for_connection_by_github_action; Type: ACL; Schema: -; Owner: neondb_owner
--

GRANT ALL ON DATABASE empty_db_for_connection_by_github_action TO neon_superuser;


--
-- TOC entry 2047 (class 826 OID 40962)
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: cloud_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE cloud_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO neon_superuser WITH GRANT OPTION;


--
-- TOC entry 2048 (class 826 OID 40961)
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: cloud_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE cloud_admin IN SCHEMA public GRANT ALL ON TABLES TO neon_superuser WITH GRANT OPTION;


-- Completed on 2026-12-29 11:19:43 EST

--
-- PostgreSQL database dump complete
--

\unrestrict UPCrrm54UsC4GtAmsH94wIESEQHlMajUEJPBG6Gg0lPsSs6k5zX958SelolTxHv

--
-- Database "postgres" dump
--

\connect postgres

--
-- PostgreSQL database dump
--

\restrict wvtlocfykadGTfD2YPI9UgF20tSPfxejA9sDnWQgTXrUygiwWVRfGtQPPcgULJJ

-- Dumped from database version 18.7 (70668ff2)
-- Dumped by pg_dump version 18.1 (Postgres.app)

-- Started on 2026-12-29 11:19:43 EST

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 8 (class 2615 OID 16392)
-- Name: neon; Type: SCHEMA; Schema: -; Owner: cloud_admin
--

CREATE SCHEMA neon;


ALTER SCHEMA neon OWNER TO cloud_admin;

--
-- TOC entry 9 (class 2615 OID 16498)
-- Name: neon_migration; Type: SCHEMA; Schema: -; Owner: cloud_admin
--

CREATE SCHEMA neon_migration;


ALTER SCHEMA neon_migration OWNER TO cloud_admin;

--
-- TOC entry 3 (class 3079 OID 16439)
-- Name: neon; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS neon WITH SCHEMA neon;


--
-- TOC entry 3548 (class 0 OID 0)
-- Dependencies: 3
-- Name: EXTENSION neon; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION neon IS 'cloud storage for PostgreSQL';


--
-- TOC entry 2 (class 3079 OID 16395)
-- Name: pg_stat_statements; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_stat_statements WITH SCHEMA public;


--
-- TOC entry 3549 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION pg_stat_statements; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pg_stat_statements IS 'track planning and execution statistics of all SQL statements executed';


--
-- TOC entry 291 (class 1255 OID 16521)
-- Name: get_compute_primary_memory_bytes(); Type: FUNCTION; Schema: public; Owner: cloud_admin
--

CREATE FUNCTION public.get_compute_primary_memory_bytes() RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
    result BIGINT;
    flag_enabled BOOLEAN;
BEGIN
    -- Check if this is a replica (primary should never emit this metric)
    IF NOT pg_catalog.pg_is_in_recovery() THEN
        RETURN NULL;
    END IF;

    -- Check if the autoscaling state transfer flag is enabled
    -- The flag is exposed as a PostgreSQL GUC by compute_ctl
    -- Note: current_setting returns NULL if the setting doesn't exist (with missing_ok=true)
    -- We treat NULL as "flag not enabled" to be safe
    flag_enabled := pg_catalog.current_setting('neon.autoscaling_state_transfer_enabled', true) = 'on';
    IF flag_enabled IS NULL OR NOT flag_enabled THEN
        RETURN NULL;
    END IF;

    -- Get the value from the table
    SELECT (value)::bigint INTO result
    FROM public.lakebase_attributes
    WHERE name = 'primary_memory' AND value IS NOT NULL;

    -- Return NULL if no row found (COALESCE not used - we want NULL to not emit metric)
    RETURN result;
EXCEPTION WHEN OTHERS THEN
    RETURN NULL;
END;
$$;


ALTER FUNCTION public.get_compute_primary_memory_bytes() OWNER TO cloud_admin;

--
-- TOC entry 292 (class 1255 OID 16497)
-- Name: health_check_write_succeeds(); Type: FUNCTION; Schema: public; Owner: cloud_admin
--

CREATE FUNCTION public.health_check_write_succeeds() RETURNS integer
    LANGUAGE plpgsql
    AS $$
BEGIN
INSERT INTO public.health_check VALUES (1, now())
ON CONFLICT (id) DO UPDATE
    SET updated_at = now();

RETURN 1;
EXCEPTION WHEN OTHERS THEN
RAISE EXCEPTION '[NEON_SMGR] health_check failed: [%] %', SQLSTATE, SQLERRM;
RETURN 0;
END;
$$;


ALTER FUNCTION public.health_check_write_succeeds() OWNER TO cloud_admin;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 231 (class 1259 OID 16499)
-- Name: migration_id; Type: TABLE; Schema: neon_migration; Owner: cloud_admin
--

CREATE TABLE neon_migration.migration_id (
    key integer NOT NULL,
    id bigint DEFAULT 0 NOT NULL
);


ALTER TABLE neon_migration.migration_id OWNER TO cloud_admin;

--
-- TOC entry 230 (class 1259 OID 16489)
-- Name: health_check; Type: TABLE; Schema: public; Owner: cloud_admin
--

CREATE TABLE public.health_check (
    id integer NOT NULL,
    updated_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.health_check OWNER TO cloud_admin;

--
-- TOC entry 229 (class 1259 OID 16488)
-- Name: health_check_id_seq; Type: SEQUENCE; Schema: public; Owner: cloud_admin
--

ALTER TABLE public.health_check ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.health_check_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 232 (class 1259 OID 16511)
-- Name: lakebase_attributes; Type: TABLE; Schema: public; Owner: cloud_admin
--

CREATE TABLE public.lakebase_attributes (
    name text NOT NULL,
    value jsonb,
    last_updated timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.lakebase_attributes OWNER TO cloud_admin;

--
-- TOC entry 3541 (class 0 OID 16499)
-- Dependencies: 231
-- Data for Name: migration_id; Type: TABLE DATA; Schema: neon_migration; Owner: cloud_admin
--

COPY neon_migration.migration_id (key, id) FROM stdin;
0	19
\.


--
-- TOC entry 3540 (class 0 OID 16489)
-- Dependencies: 230
-- Data for Name: health_check; Type: TABLE DATA; Schema: public; Owner: cloud_admin
--

COPY public.health_check (id, updated_at) FROM stdin;
1	2026-12-29 16:19:11.923028+00
\.


--
-- TOC entry 3542 (class 0 OID 16511)
-- Dependencies: 232
-- Data for Name: lakebase_attributes; Type: TABLE DATA; Schema: public; Owner: cloud_admin
--

COPY public.lakebase_attributes (name, value, last_updated) FROM stdin;
\.


--
-- TOC entry 3553 (class 0 OID 0)
-- Dependencies: 229
-- Name: health_check_id_seq; Type: SEQUENCE SET; Schema: public; Owner: cloud_admin
--

SELECT pg_catalog.setval('public.health_check_id_seq', 1, false);


--
-- TOC entry 3374 (class 2606 OID 16506)
-- Name: migration_id migration_id_pkey; Type: CONSTRAINT; Schema: neon_migration; Owner: cloud_admin
--

ALTER TABLE ONLY neon_migration.migration_id
    ADD CONSTRAINT migration_id_pkey PRIMARY KEY (key);


--
-- TOC entry 3372 (class 2606 OID 16495)
-- Name: health_check health_check_pkey; Type: CONSTRAINT; Schema: public; Owner: cloud_admin
--

ALTER TABLE ONLY public.health_check
    ADD CONSTRAINT health_check_pkey PRIMARY KEY (id);


--
-- TOC entry 3376 (class 2606 OID 16520)
-- Name: lakebase_attributes lakebase_attributes_pkey; Type: CONSTRAINT; Schema: public; Owner: cloud_admin
--

ALTER TABLE ONLY public.lakebase_attributes
    ADD CONSTRAINT lakebase_attributes_pkey PRIMARY KEY (name);


--
-- TOC entry 3378 (class 2620 OID 16507)
-- Name: migration_id neon_migration_id_superuser_check; Type: TRIGGER; Schema: neon_migration; Owner: cloud_admin
--

CREATE TRIGGER neon_migration_id_superuser_check BEFORE INSERT OR DELETE OR UPDATE OR TRUNCATE ON neon_migration.migration_id FOR EACH STATEMENT EXECUTE FUNCTION neon.neon_check_for_superuser();


--
-- TOC entry 3377 (class 2620 OID 16496)
-- Name: health_check neon_health_check_superuser_check; Type: TRIGGER; Schema: public; Owner: cloud_admin
--

CREATE TRIGGER neon_health_check_superuser_check BEFORE INSERT OR DELETE OR UPDATE OR TRUNCATE ON public.health_check FOR EACH STATEMENT EXECUTE FUNCTION neon.neon_check_for_superuser();


--
-- TOC entry 3550 (class 0 OID 0)
-- Dependencies: 246
-- Name: FUNCTION pg_export_snapshot(); Type: ACL; Schema: pg_catalog; Owner: cloud_admin
--

GRANT ALL ON FUNCTION pg_catalog.pg_export_snapshot() TO neon_superuser;


--
-- TOC entry 3551 (class 0 OID 0)
-- Dependencies: 245
-- Name: FUNCTION pg_log_standby_snapshot(); Type: ACL; Schema: pg_catalog; Owner: cloud_admin
--

GRANT ALL ON FUNCTION pg_catalog.pg_log_standby_snapshot() TO neon_superuser;


--
-- TOC entry 3552 (class 0 OID 0)
-- Dependencies: 258
-- Name: FUNCTION pg_show_replication_origin_status(OUT local_id oid, OUT external_id text, OUT remote_lsn pg_lsn, OUT local_lsn pg_lsn); Type: ACL; Schema: pg_catalog; Owner: cloud_admin
--

GRANT ALL ON FUNCTION pg_catalog.pg_show_replication_origin_status(OUT local_id oid, OUT external_id text, OUT remote_lsn pg_lsn, OUT local_lsn pg_lsn) TO neon_superuser;


-- Completed on 2026-12-29 11:19:47 EST

--
-- PostgreSQL database dump complete
--

\unrestrict wvtlocfykadGTfD2YPI9UgF20tSPfxejA9sDnWQgTXrUygiwWVRfGtQPPcgULJJ

-- Completed on 2026-12-29 11:19:47 EST

--
-- PostgreSQL database cluster dump complete
--

