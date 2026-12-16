-- Cranberry Orange Bread (glaze inline) + republish Almond Croissant Bars.
-- Almond formula is NOT overwritten — PDF differs from the library; confirm before replace.
-- Lineup: replace.
-- Run in the Supabase SQL Editor.

-- ---------------------------------------------------------------------------
-- 1. New ingredients (unpriced until Library)
-- ---------------------------------------------------------------------------
insert into raw_ingredients (id, name, category, base_unit, suggested_store, package_size, round_to, round_label, pack_price, pack_qty, pack_qty_unit)
values
  ('greek-yogurt', 'Greek Yogurt', 'dairy', 'g', null, null, null, null, null, null, null),
  ('orange-juice', 'Orange Juice', 'wet', 'g', null, null, null, null, null, null, null)
on conflict (id) do update set
  name = excluded.name,
  category = excluded.category,
  base_unit = excluded.base_unit;

-- ---------------------------------------------------------------------------
-- 2. Cranberry Orange Bread (slice loaf, glaze inline)
-- ---------------------------------------------------------------------------
insert into item_components (id, name, category, yield_amount, yield_unit, notes)
values (
  'comp-cranberry-orange-bread',
  'Cranberry Orange Bread',
  'dough',
  10,
  'slices',
  'Recime · Moist Cranberry Orange Bread with Orange Glaze · 9x5 loaf · glaze inline · serves 10'
)
on conflict (id) do update set
  name = excluded.name,
  category = excluded.category,
  yield_amount = excluded.yield_amount,
  yield_unit = excluded.yield_unit,
  notes = excluded.notes;

delete from component_lines where component_id = 'comp-cranberry-orange-bread';
insert into component_lines (component_id, ingredient_id, qty_text, detail, grams, count, tsp, sort) values
  ('comp-cranberry-orange-bread', 'greek-yogurt', '1/2 cup', '100 g · unpriced', 100, null, null, 0),
  ('comp-cranberry-orange-bread', 'avocado-oil', '1/2 cup', '112 g · recipe: avocado, canola, or vegetable', 112, null, null, 1),
  ('comp-cranberry-orange-bread', 'eggs', '2 ea', null, null, 2, null, 2),
  ('comp-cranberry-orange-bread', 'milk', '1/2 cup', '122 g', 122, null, null, 3),
  ('comp-cranberry-orange-bread', 'granulated-sugar', '2/3 cup', '133 g', 133, null, null, 4),
  ('comp-cranberry-orange-bread', 'mexican-vanilla-extract', '1 tsp', '4 g', null, null, 1, 5),
  ('comp-cranberry-orange-bread', 'orange-juice', '1/4 cup', '62 g batter · unpriced', 62, null, null, 6),
  ('comp-cranberry-orange-bread', 'orange', '2 ea', '2 Tbsp batter zest (12 g) + 1 tsp glaze zest (2 g)', null, 2, null, 7),
  ('comp-cranberry-orange-bread', 'all-purpose-flour', '2 cups', '250 g', 250, null, null, 8),
  ('comp-cranberry-orange-bread', 'kosher-salt', '1/2 tsp', '3 g', null, null, 0.5, 9),
  ('comp-cranberry-orange-bread', 'baking-powder', '1 tsp', '5 g', null, null, 1, 10),
  ('comp-cranberry-orange-bread', 'baking-soda', '1/2 tsp', '2 g', null, null, 0.5, 11),
  ('comp-cranberry-orange-bread', 'fresh-cranberries', '1 cup', '100 g fresh or frozen · unpriced', 100, null, null, 12),
  ('comp-cranberry-orange-bread', 'powdered-sugar', '3/4 cup', '94 g glaze', 94, null, null, 13),
  ('comp-cranberry-orange-bread', 'orange-juice', '2 Tbsp', '34 g glaze · unpriced', 34, null, null, 14);

insert into menu_items (
  id, name, brand_name, flavor_tag, is_primary, is_placeholder, publish_to_site,
  assembly_notes, category, yield_amount, yield_unit, labor_hours, margin_pct, discount_pct
)
values (
  'mi-cranberry-orange-bread',
  'Cranberry Orange Bread with Orange Glaze',
  'Cranberry Orange Bread',
  'cranberry-orange-bread',
  false, false, true,
  '9x5 loaf + orange glaze',
  'dough', 10, 'slices', null, null, null
)
on conflict (id) do update set
  name = excluded.name,
  brand_name = excluded.brand_name,
  flavor_tag = excluded.flavor_tag,
  assembly_notes = excluded.assembly_notes,
  category = excluded.category,
  yield_amount = excluded.yield_amount,
  yield_unit = excluded.yield_unit,
  publish_to_site = excluded.publish_to_site;

delete from menu_item_components where menu_item_id = 'mi-cranberry-orange-bread';
insert into menu_item_components (menu_item_id, component_id, scale, sort) values
  ('mi-cranberry-orange-bread', 'comp-cranberry-orange-bread', 1, 0);

-- ---------------------------------------------------------------------------
-- 3. Publish lineup (replace)
-- Almond Croissant Bars keep the existing library formula until you confirm a replace.
-- ---------------------------------------------------------------------------
update menu_items set publish_to_site = true
where id in (
  'mi-almond-croissant-bars',
  'mi-cranberry-orange-bread'
);

update menu_items set publish_to_site = false
where id not in (
  'mi-almond-croissant-bars',
  'mi-cranberry-orange-bread'
);
