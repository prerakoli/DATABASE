UPDATE sites s
SET s.state_ref=
(
SELECT REF(st)
FROM states st
WHERE st.state='MADHESH'
)
WHERE s.site_id=1;

UPDATE sites s
SET s.state_ref=
(
SELECT REF(st)
FROM states st
WHERE st.state='GANDAKI'
)
WHERE s.site_id=2;

UPDATE sites s
SET s.state_ref=
(
SELECT REF(st)
FROM states st
WHERE st.state='ONTARIO'
)
WHERE s.site_id=3;

UPDATE sites s
SET s.state_ref=
(
SELECT REF(st)
FROM states st
WHERE st.state='NEW SOUTH WALES'
)
WHERE s.site_id=4;

UPDATE sites s
SET s.state_ref=
(
SELECT REF(st)
FROM states st
WHERE st.state='BAVARIA'
)
WHERE s.site_id=5;

COMMIT;

SELECT site_id,state_ref
FROM sites;
