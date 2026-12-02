-- Triple Chocolate Chip Cookies + Banana Chocolate Cake.
-- Hand-entered (no PDFs). Adds to the public lineup; does not unpublish other items.
-- Run in the Supabase SQL Editor.

-- ---------------------------------------------------------------------------
-- 1. New ingredient (unpriced until Library)
-- ---------------------------------------------------------------------------
insert into raw_ingredients (id, name, category, base_unit, suggested_store, package_size, round_to, round_label, pack_price, pack_qty, pack_qty_unit)
values ('white-chocolate-bar', 'White Chocolate Bar', 'flavor', 'g', null, null, null, null, null, null, null)
on conflict (id) do update set
  name = excluded.name,
  category = excluded.category,
  base_unit = excluded.base_unit;

-- ---------------------------------------------------------------------------
-- 2. Triple Chocolate Chip Cookies (7 × 6 oz)
-- ---------------------------------------------------------------------------
insert into item_components (id, name, category, yield_amount, yield_unit, notes)
values (
  'comp-triple-chocolate-chip-cookies',
  'Triple Chocolate Chip Cookies',
  'dough',
  7,
  'cookies',
  'Hand-entered · 6 oz cookies · stated yield 7 · yolks costed as whole eggs (1 egg + 2 yolks = 3 eggs)'
)
on conflict (id) do update set
  name = excluded.name,
  category = excluded.category,
  yield_amount = excluded.yield_amount,
  yield_unit = excluded.yield_unit,
  notes = excluded.notes;

delete from component_lines where component_id = 'comp-triple-chocolate-chip-cookies';
insert into component_lines (component_id, ingredient_id, qty_text, detail, grams, count, tsp, sort) values
  ('comp-triple-chocolate-chip-cookies', 'all-purpose-flour', '355 g', '2 3/4 cups', 355, null, null, 0),
  ('comp-triple-chocolate-chip-cookies', 'dutch-cocoa-powder', '50 g', '1/2 cup Dutch-process', 50, null, null, 1),
  ('comp-triple-chocolate-chip-cookies', 'baking-powder', '2 tsp', '8 g', null, null, 2, 2),
  ('comp-triple-chocolate-chip-cookies', 'baking-soda', '1 tsp', '6 g', null, null, 1, 3),
  ('comp-triple-chocolate-chip-cookies', 'kosher-salt', '1/2 tsp', '3 g fine salt', null, null, 0.5, 4),
  ('comp-triple-chocolate-chip-cookies', 'corn-starch', '4 g', '1 1/4 tsp', 4, null, null, 5),
  ('comp-triple-chocolate-chip-cookies', 'espresso-powder', '1 tsp', '6 g', null, null, 1, 6),
  ('comp-triple-chocolate-chip-cookies', 'unsalted-butter', '227 g', '2 sticks / 1 cup, cold, cubed', 227, null, null, 7),
  ('comp-triple-chocolate-chip-cookies', 'light-brown-sugar', '200 g', '1 cup packed', 200, null, null, 8),
  ('comp-triple-chocolate-chip-cookies', 'granulated-sugar', '120 g', '2/3 cup', 120, null, null, 9),
  ('comp-triple-chocolate-chip-cookies', 'eggs', '1 ea + 2 yolks', '1 large + 2 yolks · ≈84 g', null, 3, null, 10),
  ('comp-triple-chocolate-chip-cookies', 'mexican-vanilla-extract', '1 tsp', 'Mexican', null, null, 1, 11),
  ('comp-triple-chocolate-chip-cookies', 'semi-sweet-chocolate-chips', '5 oz', '142 g', 142, null, null, 12),
  ('comp-triple-chocolate-chip-cookies', 'white-chocolate-bar', '5 oz', '142 g bar · unpriced', 142, null, null, 13);

insert into menu_items (
  id, name, brand_name, flavor_tag, is_primary, is_placeholder, publish_to_site,
  assembly_notes, category, yield_amount, yield_unit, labor_hours, margin_pct, discount_pct
)
values (
  'mi-triple-chocolate-chip-cookies',
  'Triple Chocolate Chip Cookies',
  'Triple Chocolate Chip Cookies',
  'triple-chocolate-chip-cookies',
  false, false, true,
  null,
  'dough', 7, 'cookies', null, null, null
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

delete from menu_item_components where menu_item_id = 'mi-triple-chocolate-chip-cookies';
insert into menu_item_components (menu_item_id, component_id, scale, sort) values
  ('mi-triple-chocolate-chip-cookies', 'comp-triple-chocolate-chip-cookies', 1, 0);

-- ---------------------------------------------------------------------------
-- 3. Banana cake
-- ---------------------------------------------------------------------------
insert into item_components (id, name, category, yield_amount, yield_unit, notes)
values (
  'comp-banana-cake',
  'Banana Cake',
  'cake',
  1,
  'cake',
  'Hand-entered · 1.5× the 3-banana base so one batch fills three layers · still 1 cake'
)
on conflict (id) do update set
  name = excluded.name,
  category = excluded.category,
  yield_amount = excluded.yield_amount,
  yield_unit = excluded.yield_unit,
  notes = excluded.notes;

delete from component_lines where component_id = 'comp-banana-cake';
insert into component_lines (component_id, ingredient_id, qty_text, detail, grams, count, tsp, sort) values
  ('comp-banana-cake', 'bananas', '4 1/2 ea', 'ripe, mashed · 1.5 × 3', null, 4.5, null, 0),
  ('comp-banana-cake', 'all-purpose-flour', '3 cups', '≈375 g · 1.5 × 2 cups', 375, null, null, 1),
  ('comp-banana-cake', 'baking-soda', '2 1/4 tsp', '1.5 × 1 1/2 tsp', null, null, 2.25, 2),
  ('comp-banana-cake', 'kosher-salt', '3/4 tsp', '1.5 × 1/2 tsp', null, null, 0.75, 3),
  ('comp-banana-cake', 'cinnamon', '3/4 tsp', '1.5 × 1/2 tsp', null, null, 0.75, 4),
  ('comp-banana-cake', 'unsalted-butter', '3/4 cup', 'softened · 170 g · 1.5 × 1/2 cup', 170, null, null, 5),
  ('comp-banana-cake', 'granulated-sugar', '2 1/4 cups', '≈450 g · 1.5 × 1 1/2 cups', 450, null, null, 6),
  ('comp-banana-cake', 'eggs', '3 ea', 'large · 1.5 × 2', null, 3, null, 7),
  ('comp-banana-cake', 'mexican-vanilla-extract', '1 1/2 tsp', '1.5 × 1 tsp', null, null, 1.5, 8),
  ('comp-banana-cake', 'buttermilk', '1 1/2 cups', '≈368 g · 1.5 × 1 cup', 367.5, null, null, 9);

-- ---------------------------------------------------------------------------
-- 4. Chocolate buttercream (not Fluffy Chocolate Frosting: half the chocolate and cocoa)
-- ---------------------------------------------------------------------------
insert into item_components (id, name, category, yield_amount, yield_unit, notes)
values (
  'comp-chocolate-buttercream',
  'Chocolate Buttercream',
  'frosting',
  1,
  'batch',
  'Hand-entered · 2 oz chocolate mapped to unsweetened baking chocolate · cocoa mapped to Dutch cocoa · lighter than Fluffy Chocolate Frosting (4 oz + 1/2 cup cocoa)'
)
on conflict (id) do update set
  name = excluded.name,
  category = excluded.category,
  yield_amount = excluded.yield_amount,
  yield_unit = excluded.yield_unit,
  notes = excluded.notes;

delete from component_lines where component_id = 'comp-chocolate-buttercream';
insert into component_lines (component_id, ingredient_id, qty_text, detail, grams, count, tsp, sort) values
  ('comp-chocolate-buttercream', 'unsalted-butter', '2 cups', '4 sticks, softened · 454 g', 454, null, null, 0),
  ('comp-chocolate-buttercream', 'powdered-sugar', '6 cups', 'sifted · ≈720 g', 720, null, null, 1),
  ('comp-chocolate-buttercream', 'mexican-vanilla-extract', '1 tsp', 'or vanilla bean paste', null, null, 1, 2),
  ('comp-chocolate-buttercream', 'kosher-salt', 'pinch', 'fine salt ≈1/16 tsp', null, null, 0.06, 3),
  ('comp-chocolate-buttercream', 'unsweetened-baking-chocolate', '2 oz', '57 g · recipe said Chocolate · unpriced', 57, null, null, 4),
  ('comp-chocolate-buttercream', 'dutch-cocoa-powder', '1/4 cup', '≈20 g', 20, null, null, 5);

insert into menu_items (
  id, name, brand_name, flavor_tag, is_primary, is_placeholder, publish_to_site,
  assembly_notes, category, yield_amount, yield_unit, sub_yield, labor_hours, margin_pct, discount_pct
)
values (
  'mi-banana-chocolate-cake',
  'Banana Cake with Chocolate Buttercream',
  'Banana Chocolate Cake',
  'banana-chocolate-cake',
  false, false, true,
  'Three-layer banana cake (1.5× batter) + chocolate buttercream · 8 slices',
  'cake', 1, 'cake', 8, null, null, null
)
on conflict (id) do update set
  name = excluded.name,
  brand_name = excluded.brand_name,
  flavor_tag = excluded.flavor_tag,
  assembly_notes = excluded.assembly_notes,
  category = excluded.category,
  yield_amount = excluded.yield_amount,
  yield_unit = excluded.yield_unit,
  sub_yield = excluded.sub_yield,
  publish_to_site = excluded.publish_to_site;

delete from menu_item_components where menu_item_id = 'mi-banana-chocolate-cake';
insert into menu_item_components (menu_item_id, component_id, scale, sort) values
  ('mi-banana-chocolate-cake', 'comp-banana-cake', 1, 0),
  ('mi-banana-chocolate-cake', 'comp-chocolate-buttercream', 1, 1);
