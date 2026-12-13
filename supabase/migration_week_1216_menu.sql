-- Orange Cranberry Cake (white chocolate buttercream wrap) + Snickerdoodle Cookies.
-- Hand-entered from this week's raw recipes. Lineup: replace.
-- Run in the Supabase SQL Editor.

-- ---------------------------------------------------------------------------
-- 1. New ingredients (unpriced until Library)
-- ---------------------------------------------------------------------------
insert into raw_ingredients (id, name, category, base_unit, suggested_store, package_size, round_to, round_label, pack_price, pack_qty, pack_qty_unit)
values
  ('fresh-cranberries', 'Fresh Cranberries', 'produce', 'g', null, null, null, null, null, null, null),
  ('cream-of-tartar', 'Cream of Tartar', 'dry', 'tsp', null, null, null, null, null, null, null)
on conflict (id) do update set
  name = excluded.name,
  category = excluded.category,
  base_unit = excluded.base_unit;

-- ---------------------------------------------------------------------------
-- 2. Orange Cranberry Cake
-- ---------------------------------------------------------------------------
insert into item_components (id, name, category, yield_amount, yield_unit, notes)
values (
  'comp-orange-cranberry-cake',
  'Orange Cranberry Cake',
  'cake',
  1,
  'cake',
  'Hand-entered · layer cake · zest + juice from 4 oranges · oil mapped to avocado oil'
)
on conflict (id) do update set
  name = excluded.name,
  category = excluded.category,
  yield_amount = excluded.yield_amount,
  yield_unit = excluded.yield_unit,
  notes = excluded.notes;

delete from component_lines where component_id = 'comp-orange-cranberry-cake';
insert into component_lines (component_id, ingredient_id, qty_text, detail, grams, count, tsp, sort) values
  ('comp-orange-cranberry-cake', 'unsalted-butter', '1/2 cup', '113 g, softened', 113, null, null, 0),
  ('comp-orange-cranberry-cake', 'granulated-sugar', '1 3/4 cups', '350 g', 350, null, null, 1),
  ('comp-orange-cranberry-cake', 'orange', '4 ea', '2 Tbsp zest from 3–4 + 1/2 cup (120 ml) juice from 1–2', null, 4, null, 2),
  ('comp-orange-cranberry-cake', 'avocado-oil', '1/3 cup', '90 ml vegetable or canola · mapped to avocado oil', 90, null, null, 3),
  ('comp-orange-cranberry-cake', 'eggs', '4 ea', 'large, room temperature', null, 4, null, 4),
  ('comp-orange-cranberry-cake', 'mexican-vanilla-extract', '1 Tbsp', null, null, null, 3, 5),
  ('comp-orange-cranberry-cake', 'all-purpose-flour', '2 3/4 cups', '388 g batter', 388, null, null, 6),
  ('comp-orange-cranberry-cake', 'baking-powder', '2 tsp', null, null, null, 2, 7),
  ('comp-orange-cranberry-cake', 'baking-soda', '1/2 tsp', null, null, null, 0.5, 8),
  ('comp-orange-cranberry-cake', 'kosher-salt', '1/2 tsp', null, null, null, 0.5, 9),
  ('comp-orange-cranberry-cake', 'buttermilk', '1 cup', '240 ml', 240, null, null, 10),
  ('comp-orange-cranberry-cake', 'fresh-cranberries', '2 cups', '340 g / 12 oz · unpriced', 340, null, null, 11),
  ('comp-orange-cranberry-cake', 'all-purpose-flour', '1 Tbsp', 'toss with cranberries · ≈8 g', 8, null, null, 12);

-- ---------------------------------------------------------------------------
-- 3. White Chocolate Buttercream (component only)
-- ---------------------------------------------------------------------------
insert into item_components (id, name, category, yield_amount, yield_unit, notes)
values (
  'comp-white-chocolate-buttercream',
  'White Chocolate Buttercream',
  'frosting',
  1,
  'batch',
  'Hand-entered · 8 oz chopped white chocolate · frosting component only'
)
on conflict (id) do update set
  name = excluded.name,
  category = excluded.category,
  yield_amount = excluded.yield_amount,
  yield_unit = excluded.yield_unit,
  notes = excluded.notes;

delete from component_lines where component_id = 'comp-white-chocolate-buttercream';
insert into component_lines (component_id, ingredient_id, qty_text, detail, grams, count, tsp, sort) values
  ('comp-white-chocolate-buttercream', 'white-chocolate-bar', '8 oz', '227 g chopped · unpriced', 227, null, null, 0),
  ('comp-white-chocolate-buttercream', 'unsalted-butter', '2 cups', '454 g, softened', 454, null, null, 1),
  ('comp-white-chocolate-buttercream', 'kosher-salt', '1/2 tsp', null, null, null, 0.5, 2),
  ('comp-white-chocolate-buttercream', 'powdered-sugar', '6 cups', '720 g', 720, null, null, 3),
  ('comp-white-chocolate-buttercream', 'mexican-vanilla-extract', '2 tsp', null, null, null, 2, 4);

insert into menu_items (
  id, name, brand_name, flavor_tag, is_primary, is_placeholder, publish_to_site,
  assembly_notes, category, yield_amount, yield_unit, labor_hours, margin_pct, discount_pct
)
values (
  'mi-orange-cranberry-cake',
  'Orange Cranberry Cake with White Chocolate Buttercream',
  'Orange Cranberry Cake with White Chocolate Buttercream',
  'orange-cranberry-cake',
  false, false, true,
  'Orange cranberry cake + white chocolate buttercream',
  'cake', 1, 'cake', null, null, null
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

delete from menu_item_components where menu_item_id = 'mi-orange-cranberry-cake';
insert into menu_item_components (menu_item_id, component_id, scale, sort) values
  ('mi-orange-cranberry-cake', 'comp-orange-cranberry-cake', 1, 0),
  ('mi-orange-cranberry-cake', 'comp-white-chocolate-buttercream', 1, 1);

-- ---------------------------------------------------------------------------
-- 4. Snickerdoodle Cookies (Levain-style, 6)
-- ---------------------------------------------------------------------------
insert into item_components (id, name, category, yield_amount, yield_unit, notes)
values (
  'comp-snickerdoodle-cookies',
  'Snickerdoodle Cookies',
  'dough',
  6,
  'cookies',
  'Hand-entered · Levain-style · cold butter · yolks costed as whole eggs (1 egg + 2 yolks = 3 eggs)'
)
on conflict (id) do update set
  name = excluded.name,
  category = excluded.category,
  yield_amount = excluded.yield_amount,
  yield_unit = excluded.yield_unit,
  notes = excluded.notes;

delete from component_lines where component_id = 'comp-snickerdoodle-cookies';
insert into component_lines (component_id, ingredient_id, qty_text, detail, grams, count, tsp, sort) values
  ('comp-snickerdoodle-cookies', 'all-purpose-flour', '405 g', '3 1/4 cups', 405, null, null, 0),
  ('comp-snickerdoodle-cookies', 'cream-of-tartar', '1 1/2 tsp', '6 g · unpriced', null, null, 1.5, 1),
  ('comp-snickerdoodle-cookies', 'baking-powder', '1/2 tsp', '2 g', null, null, 0.5, 2),
  ('comp-snickerdoodle-cookies', 'baking-soda', '1 tsp', '5 g', null, null, 1, 3),
  ('comp-snickerdoodle-cookies', 'corn-starch', '1 1/4 tsp', '4 g', 4, null, null, 4),
  ('comp-snickerdoodle-cookies', 'kosher-salt', '1/2 tsp', '3 g', null, null, 0.5, 5),
  ('comp-snickerdoodle-cookies', 'cinnamon', '3 tsp', '6 g', null, null, 3, 6),
  ('comp-snickerdoodle-cookies', 'unsalted-butter', '227 g', '2 sticks, cold', 227, null, null, 7),
  ('comp-snickerdoodle-cookies', 'light-brown-sugar', '200 g', '1 cup', 200, null, null, 8),
  ('comp-snickerdoodle-cookies', 'granulated-sugar', '120 g', '1/2 cup', 120, null, null, 9),
  ('comp-snickerdoodle-cookies', 'eggs', '1 ea + 2 yolks', '1 large + 2 yolks · 34 g yolks', null, 3, null, 10),
  ('comp-snickerdoodle-cookies', 'mexican-vanilla-extract', '2 tsp', '10 g', null, null, 2, 11);

insert into menu_items (
  id, name, brand_name, flavor_tag, is_primary, is_placeholder, publish_to_site,
  assembly_notes, category, yield_amount, yield_unit, labor_hours, margin_pct, discount_pct
)
values (
  'mi-snickerdoodle-cookies',
  'Snickerdoodle Cookies',
  'Snickerdoodle Cookies',
  'snickerdoodle-cookies',
  false, false, true,
  null,
  'dough', 6, 'cookies', null, null, null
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

delete from menu_item_components where menu_item_id = 'mi-snickerdoodle-cookies';
insert into menu_item_components (menu_item_id, component_id, scale, sort) values
  ('mi-snickerdoodle-cookies', 'comp-snickerdoodle-cookies', 1, 0);

-- ---------------------------------------------------------------------------
-- 5. Publish lineup (replace)
-- ---------------------------------------------------------------------------
update menu_items set publish_to_site = true
where id in (
  'mi-orange-cranberry-cake',
  'mi-snickerdoodle-cookies'
);

update menu_items set publish_to_site = false
where id not in (
  'mi-orange-cranberry-cake',
  'mi-snickerdoodle-cookies'
);
