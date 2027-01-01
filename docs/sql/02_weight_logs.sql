-- Practice data only. This DELETES all rows first, so never run it on real data.
TRUNCATE farms, cages, rabbits, weight_logs;

-- One farm and one cage
INSERT INTO farms (name, phone) VALUES ('Green Valley', '+94 77 123 4567');

INSERT INTO cages (farm_id, number)
SELECT id, 'A-04' FROM farms;

-- Hazel is R-0004
INSERT INTO rabbits (farm_id, cage_id, number, name, sex, birth_date)
SELECT farm_id, id, 'R-0004', 'Hazel', 'FEMALE', '2026-01-03'
FROM cages WHERE number = 'A-04';

-- Hazel dies and becomes D1-0004
UPDATE rabbits
SET status = 'DECEASED', date_of_death = current_date, death_no = 1
WHERE number = 'R-0004' AND status = 'ACTIVE';

-- Luna gets the free number R-0004
INSERT INTO rabbits (farm_id, number, name, sex)
SELECT id, 'R-0004', 'Luna', 'FEMALE' FROM farms;

-- Hazel's three weights, found by number and death_no, not by name
INSERT INTO weight_logs (rabbit_id, weight_kg, weighed_on)
SELECT rabbits.id, w.kg, w.day
FROM rabbits
CROSS JOIN (VALUES
  (5.8, date '2026-10-01'),
  (6.0, date '2026-11-01'),
  (6.2, date '2026-12-01')
) AS w (kg, day)
WHERE rabbits.number = 'R-0004' AND rabbits.death_no = 1;

-- Show every rabbit with its label and weights
SELECT
  CASE
    WHEN rabbits.status = 'DECEASED'
      THEN replace(rabbits.number, 'R-', 'D' || rabbits.death_no || '-')
    ELSE rabbits.number
  END AS label,
  rabbits.name,
  weight_logs.weighed_on,
  weight_logs.weight_kg
FROM rabbits
LEFT JOIN weight_logs ON weight_logs.rabbit_id = rabbits.id
ORDER BY label, weight_logs.weighed_on;