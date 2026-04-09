---@meta

---@class assert
---@overload fun(v: any, msg?: string): any
assert = {}

---assert a value is not nil
---return the value, so this can be chained
---@generic T
---@param v T
---@param msg? string
---@param stack_level? integer
---@return T
function assert:some(v, msg, stack_level) end

---assert two values are equal
---@generic T
---@param a T
---@param b T
---@param msg? string
---@param stack_level? integer
---@return T
function assert:equal(a, b, msg, stack_level) end

---assert two values are not equal
---@generic T
---@param a T
---@param b T
---@param msg? string
---@param stack_level? integer
---@return T
function assert:not_equal(a, b, msg, stack_level) end

---assert a value is of a certain type
---@generic T
---@param a T
---@param t string
---@param msg? string
---@param stack_level? integer
---@return T
function assert:type(a, t, msg, stack_level) end

---assert a value is nil or a certain type.
---useful for optional parameters.
---@generic T
---@param a T
---@param t string
---@param msg? string
---@param stack_level? integer
---@return T
function assert:type_or_nil(a, t, msg, stack_level) end

---assert a value is one of those in a table of options
---@generic T
---@param a T
---@param t T[]
---@param msg? string
---@param stack_level? integer
---@return T
function assert:one_of(a, t, msg, stack_level) end

---replace everything in assert with nop functions that just return their second argument, for near-zero overhead on release
function assert:nop() end

---@class pretty
pretty = {}

---@class PrettyConfig
---@field indent? boolean|number|string
---@field depth? number
---@field per_line? number

---pretty-print something directly
---@param input any
---@param config? PrettyConfig
function pretty.print(input, config) end

---pretty-format something into a string
---@param input any
---@param config? PrettyConfig
---@return string
function pretty.string(input, config) end

---@class string

---split a string on a delimiter into an ordered table
---@param self string
---@param delim? string delimiter (defaults to empty string, which splits into individual characters)
---@param limit? number maximum number of splits (defaults to unlimited)
---@return string[]
function string.split(self, delim, limit) end

---trim all whitespace off the head and tail of a string.
---specifically trims space, tab, newline, and carriage return characters.
---ignores form feeds, vertical tabs, and backspaces.
---only generates one string of garbage in the case there's actually space to trim.
---@param s string
---@return string
function string.trim(s) end

---trim the start of a string
---@param s string
---@return string
function string.ltrim(s) end

---trim the end of a string
---@param s string
---@return string
function string.rtrim(s) end

---@param s string
---@param keep_trailing_empty? boolean
---@return string
function string.deindent(s, keep_trailing_empty) end

string.dedent = string.deindent

---apply a template to a string.
---supports $template style values, given as a table or function.
---ie `("hello $name"):apply_template({name = "tom"}) == "hello tom"`
---@param s string
---@param sub table|fun(key: string): string
---@return string
function string.apply_template(s, sub) end

---check if a given string contains another (without garbage)
---@param haystack string
---@param needle string
---@return boolean
function string.contains(haystack, needle) end

---check if a given string starts with another (without garbage).
---using loops is actually faster than string.find!
---@param s string
---@param prefix string
---@return boolean
function string.starts_with(s, prefix) end

---check if a given string ends with another (without garbage)
---@param s string
---@param suffix string
---@return boolean
function string.ends_with(s, suffix) end

---split elements by delimiter and trim the results, discarding empties.
---useful for hand-entered "permissive" data.
---eg. `"a,b,  c, "` -> `{"a", "b", "c"}`
---@param s string
---@param delim string
---@return string[]
function string.split_and_trim(s, delim) end

---titlize a string.
---eg. `"quick brown fox"` becomes `"Quick Brown Fox"`
---@param s string
---@return string
function string.title_case(s) end

string.pretty = pretty.string

---@class table

---return the front element of a table
---@param t table
---@return any
function table.front(t) end

---return the back element of a table
---@param t table
---@return any
function table.back(t) end

---remove the back element of a table and return it
---@param t table
---@return any
function table.pop(t) end

---insert to the back of a table, returning the table for possible chaining
---@param t table
---@param v any
---@return table
function table.push(t, v) end

---remove the front element of a table and return it
---@param t table
---@return any
function table.shift(t) end

---insert to the front of a table, returning the table for possible chaining
---@param t table
---@param v any
---@return table
function table.unshift(t, v) end

---swap two indices of a table
---(easier to read and generally less typing than the common idiom)
---@param t table
---@param i number
---@param j number
function table.swap(t, i, j) end

---swap the element at i to the back of the table, and remove it.
---avoids linear cost of removal at the expense of messing with the order of the table
---@param t table
---@param i number
---@return any
function table.swap_and_pop(t, i) end

---rotate the elements of a table by amount slots.
---eg. amount 1: `{1, 2, 3, 4}` -> `{2, 3, 4, 1}`
---eg. amount -1: `{1, 2, 3, 4}` -> `{4, 1, 2, 3}`
---@param t table
---@param amount number
---@return table
function table.rotate(t, amount) end

---check if a table is sorted based on a "less" or "comes before" ordering comparison.
---if any item is "less" than the item before it, we are not sorted
---@param t table
---@param less? fun(a: any, b: any): boolean
---@return boolean
function table.is_sorted(t, less) end

---insert to the first position before the first larger element in the table
--- ({1, 2, 2, 3}, 2) -> {1, 2, 2, 2 (inserted here), 3}
---if this is used on an already sorted table, the table will remain sorted and not need re-sorting
---(you can sort beforehand if you don't know)
---return the table for possible chaining
---@param t table
---@param v any
---@param less? fun(a: any, b: any): boolean
---@return table
function table.insert_sorted(t, v, less) end

---find the index in a sequential table that a resides at
---or nil if nothing was found
---@param t table
---@param a any
---@return number|nil
function table.index_of(t, a) end

---find the key in a keyed table that a resides at
---or nil if nothing was found
---@param t table
---@param a any
---@return any|nil
function table.key_of(t, a) end

---remove the first instance of value from a table (linear search)
---returns true if the value was removed, else false
---@param t table
---@param a any
---@return boolean
function table.remove_value(t, a) end

---add a value to a table if it doesn't already exist (linear search)
---returns true if the value was added, else false
---@param t table
---@param a any
---@return boolean
function table.add_value(t, a) end

--get the next element in a sequential table
--	wraps around such that the next element to the last in sequence is the first
--	exists because builtin next may not behave as expected for mixed array/hash tables
--	if the element passed is not present or is nil, will also get the first element
--		but this should not be used to iterate the whole table; just use ipairs for that
---@param t table
---@param v any
---@return any
function table.next_element(t, v) end

---@param t table
---@param v any
---@return any
function table.previous_element(t, v) end

---pick a random value from a table (or nil if it's empty)
---@param t table
---@param r? function
---@return number
function table.random_index(t, r) end

---pick a random value from a table (or nil if it's empty)
---@param t table
---@param r? function
---@return any
function table.pick_random(t, r) end

---take a random value from a table (or nil if it's empty)
---@param t table
---@param r? function
---@return any
function table.take_random(t, r) end

---return a random value from table t based on weights w provided (or nil empty)
---	w should be the same length as t
--- todo:
---	provide normalisation outside of this function, require normalised weights
---@param t table
---@param w table
---@param r? function
---@return any
function table.pick_weighted_random(t, w, r) end

---shuffle the order of a table
---@param t table
---@param r? function
---@return table
function table.shuffle(t, r) end

---reverse the order of a table
---@param t table
---@return table
function table.reverse(t) end

---trim a table to a certain maximum length
---@param t table
---@param l number
---@return table
function table.trim(t, l) end

---collect all keys of a table into a sequential table.
---(useful if you need to iterate non-changing keys often and want an nyi tradeoff;
---this call will be slow but then following iterations can use ipairs)
---@param t table
---@return table
function table.keys(t) end

---collect all values of a keyed table into a sequential table.
---(shallow copy if it's already sequential)
---@param t table
---@return table
function table.values(t) end

---collect all values over a range into a new sequential table.
---useful where a range may have been modified to contain nils.
---range can be a number, where it is used as a numeric limit (ie `[1-range]`).
---range can be a table, where the sequential values are used as keys
---@param t table
---@param range? number|table
---@return table
function table.compact(t, range) end

---append sequence t2 into t1, modifying t1
---@param t1 table
---@param ... table
---@return table
function table.append_inplace(t1, ...) end

---return a new sequence with the elements of both t1 and t2
---@param t1 table
---@param ... table
---@return table
function table.append(t1, ...) end

---return a copy of a sequence with all duplicates removed
---	causes a little "extra" gc churn of one table to track the duplicates internally
---@param t table
---@return table
function table.dedupe(t) end

---remove all values from a table
---useful when multiple references are being held
---so you cannot just create a new table
---@param t table
function table.clear(t) end

---Copy a table
---See shallow_overlay to shallow copy into an existing table to avoid garbage.
---@param t table
---@return table
function table.shallow_copy(t) end

table.copy = table.shallow_copy

---Recursively copy values of a table.
---Retains the same keys as original table -- they're not cloned.
---@param t table
---@return table
function table.deep_copy(t) end

-- Overlay tables directly onto one another, merging them together.
-- Doesn't merge tables within.
-- Takes as many tables as required,
-- overlays them in passed order onto the first,
-- and returns the first table.
---@param dest table
---@param ... table
---@return table
function table.shallow_overlay(dest, ...) end

table.overlay = table.shallow_overlay

--- Overlay tables directly onto one another, merging them together into something like a union.
--- Also overlays nested tables, but doesn't clone them (so a nested table may be added to dest).
--- Takes as many tables as required,
--- overlays them in passed order onto the first,
--- and returns the first table.
---@param dest table
---@param ... table
---@return table
function table.deep_overlay(dest, ...) end

---collapse the first level of a table into a new table of reduced dimensionality
---will collapse {{1, 2}, 3, {4, 5, 6}} into {1, 2, 3, 4, 5, 6}
---useful when collating multiple result sets, or when you got 2d data when you wanted 1d data.
---in the former case you may just want to append_inplace though :)
---note that non-tabular elements in the base level are preserved,
---	but _all_ tables are collapsed; this includes any table-based types (eg a batteries.vec2),
---	so they can't exist in the base level
---	(... or at least, their non-ipairs members won't survive the collapse)
---@param t table
---@return table
function table.collapse(t) end

table.flatten = table.collapse

---extract values of a table into nested tables of a set length
---	extract({1, 2, 3, 4}, 2) -> {{1, 2}, {3, 4}}
---	useful for working with "inlined" data in a more structured way
---	can use collapse (or functional.stitch) to reverse the process once you're done if needed
---	todo: support an ordered list of keys passed and extract them to names
---@param t table
---@param n number
---@return table
function table.extract(t, n) end

---check if two tables have equal contents at the first level.
---slow, as it needs two loops
---@param a table
---@param b table
---@return boolean
function table.shallow_equal(a, b) end

---check if two tables have equal contents all the way down.
---slow, as it needs two potentially recursive loops
---@param a table
---@param b table
---@return boolean
function table.deep_equal(a, b) end

---faster unpacking for known-length tables up to 8 elements, gets around nyi in luajit.
---note: you can use a larger unpack than you need as the rest can be discarded
---@param t table
---@return any, any
function table.unpack2(t) end

---@param t table
---@return any, any, any
function table.unpack3(t) end

---@param t table
---@return any, any, any, any
function table.unpack4(t) end

---@param t table
---@return any, any, any, any, any
function table.unpack5(t) end

---@param t table
---@return any, any, any, any, any, any
function table.unpack6(t) end

---@param t table
---@return any, any, any, any, any, any, any
function table.unpack7(t) end

---@param t table
---@return any, any, any, any, any, any, any, any
function table.unpack8(t) end

---like ipairs, but in reverse
---@generic T
---@param t T[]
---@return fun(table: T[], i?: integer): integer, T
function ripairs(t) end

---works like pairs, but returns sorted table
---	generates a fair bit of garbage but very nice for more stable output
---	less function gets keys the of the table as its argument; if you want to sort on the values they map to then
---		you'll likely need a closure
---@param t table
---@param less? fun(a: any, b: any): boolean
---@return fun(): any, any
function table.spairs(t, less) end

---@class math
---@field tau number superior constant handy for expressing things in turns

---wrap v around range [lo, hi)
---@param v number
---@param lo number
---@param hi number
---@return number
function math.wrap(v, lo, hi) end

---wrap i around the indices of t
---@param i number
---@param t table
---@return number
function math.wrap_index(i, t) end

---clamp v to range [lo, hi]
---@param v number
---@param lo number
---@param hi number
---@return number
function math.clamp(v, lo, hi) end

---clamp v to range [0, 1]
---@param v number
---@return number
function math.clamp01(v) end

---round v to nearest whole, away from zero
---@param v number
---@return number
function math.round(v) end

---round v to one-in x.
---eg. x = 2 rounds v to increments of 0.5
---@param v number
---@param x number
---@return number
function math.to_one_in(v, x) end

---round v to a given decimal precision
---@param v number
---@param decimal_points number
---@return number
function math.to_precision(v, decimal_points) end

---0, 1, or -1 sign of a scalar
---@param v number
---@return number
function math.sign(v) end

---linear interpolation between a and b
---@param a number
---@param b number
---@param t number
---@return number
function math.lerp(a, b, t) end

---linear interpolation with a minimum "final step" distance.
---useful for making sure dynamic lerps do actually reach their final destination
---@param a number
---@param b number
---@param t number
---@param eps number
---@return number
function math.lerp_eps(a, b, t, eps) end

---bilinear interpolation between 4 samples
---@param a number
---@param b number
---@param c number
---@param d number
---@param u number
---@param v number
---@return number
function math.bilerp(a, b, c, d, u, v) end

---get the lerp factor on a range.
---eg. `inverse_lerp(6, 0, 10) == 0.6`
---@param v number
---@param min number
---@param max number
---@return number
function math.inverse_lerp(v, min, max) end

---remap a value from one range to another
---@param v number
---@param in_min number
---@param in_max number
---@param out_min number
---@param out_max number
---@return number
function math.remap_range(v, in_min, in_max, out_min, out_max) end

---remap a value from one range to another, staying within that range
---@param v number
---@param in_min number
---@param in_max number
---@param out_min number
---@param out_max number
---@return number
function math.remap_range_clamped(v, in_min, in_max, out_min, out_max) end

---no curve - can be used as a default to avoid needing a branch
---@param f number
---@return number
function math.identity(f) end

---classic smoothstep
---@param f number
---@return number
function math.smoothstep(f) end

---classic smootherstep; zero 2nd order derivatives at 0 and 1
---@param f number
---@return number
function math.smootherstep(f) end

---pingpong from 0 to 1 and back again
---@param f number
---@return number
function math.pingpong(f) end

---quadratic ease in
---@param f number
---@return number
function math.ease_in(f) end

---quadratic ease out
---@param f number
---@return number
function math.ease_out(f) end

---quadratic ease in and out (a lot like smoothstep)
---@param f number
---@return number
function math.ease_inout(f) end

---branchless but imperfect quartic in/out.
---either smooth or smootherstep are usually a better alternative
---@param f number
---@return number
function math.ease_inout_branchless(f) end

---return a random sign
---@param rng? function
---@return number
function math.random_sign(rng) end

---return a random value between two numbers (continuous)
---@param min number
---@param max number
---@param rng? function
---@return number
function math.random_lerp(min, max, rng) end

---nan checking
---@param v number
---@return boolean
function math.isnan(v) end

---normalise angle onto the interval [-math.pi, math.pi),
---so each angle only has a single value representing it
---@param a number
---@return number
function math.normalise_angle(a) end

math.normalize_angle = math.normalise_angle

---get the normalised difference between two angles
---@param a number
---@param b number
---@return number
function math.angle_difference(a, b) end

---lerp equivalent for angles
---@param a number
---@param b number
---@param t number
---@return number
function math.lerp_angle(a, b, t) end

---lerp_eps equivalent for angles
---@param a number
---@param b number
---@param t number
---@param eps number
---@return number
function math.lerp_angle_eps(a, b, t, eps) end

---rotate a point around the origin by an angle
---@param x number
---@param y number
---@param r number
---@return number, number
function math.rotate(x, y, r) end

---get the length of a vector from the origin
---@param x number
---@param y number
---@return number
function math.length(x, y) end

---get the distance between two points
---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@return number
function math.distance(x1, y1, x2, y2) end

---@class functional
functional = {}

---simple sequential iteration, f is called for all elements of t.
---f can return non-nil to break the loop (and return the value),
---otherwise returns t for chaining
---@param t table
---@param f fun(v: any, i?: number): any
---@return table|any
function functional.foreach(t, f) end

---performs a left to right reduction of t using f, with seed as the initial value.
---eg. `reduce({1, 2, 3}, 0, f)` -> `f(f(f(0, 1), 2), 3)`
---@param t table
---@param seed any
---@param f fun(acc: any, v: any): any
---@return any
function functional.reduce(t, seed, f) end

---maps a sequence `{a, b, c}` -> `{f(a), f(b), f(c)}`.
---automatically drops any nils to keep a sequence,
---so can be used to simultaneously map and filter
---@param t table
---@param f fun(v: any): any
---@return table
function functional.map(t, f) end

---maps a sequence inplace, modifying it `{a, b, c}` -> `{f(a), f(b), f(c)}`.
---automatically drops any nils, which can be used to simultaneously map and filter
---@param t table
---@param f fun(v: any): any
---@return table
function functional.map_inplace(t, f) end

functional.remap = functional.map_inplace

---maps a sequence `{a, b, c}` -> `{a[k], b[k], c[k]}`.
---automatically drops any nils to keep a sequence
---@param t table
---@param k any
---@return table
function functional.map_field(t, k) end

---maps a sequence by a method call.
---if m is a string method name, `{a, b}` -> `{a:m(...), b:m(...)}`,
---if m is a function reference, `{a, b}` -> `{m(a, ...), m(b, ...)}`,
---automatically drops any nils to keep a sequence
---@param t table
---@param m string
---@param ... any
---@return table
function functional.map_call(t, m, ...) end

---maps a sequence into a new index space.
---the function may return an index where the value will be stored in the result;
---if no index (or a nil index) is provided, it will insert as normal
---@param t table
---@param f fun(v: any): any, any
---@return table
function functional.splat(t, f) end

---filters a sequence.
---returns a table containing items where `f(v, i)` returns truthy
---@param t table
---@param f fun(v: any): boolean
---@return table
function functional.filter(t, f) end

---filters a sequence in place, modifying it
---@param t table
---@param f fun(v: any): boolean
---@return table
function functional.filter_inplace(t, f) end

---complement of filter.
---returns a table containing items where `f(v)` returns falsey.
---nil results are included so this is an exact complement of filter;
---consider using partition if you need both!
---@param t table
---@param f fun(v: any): boolean
---@return table
function functional.remove_if(t, f) end

---partitions a sequence into two, based on filter criteria.
---simultaneous filter and remove_if
---@param t table
---@param f fun(v: any): boolean
---@return table, table
function functional.partition(t, f) end

---returns a table where the elements in t are grouped into sequential tables
---by the result of f on each element.
---more general than partition, but requires you to know your groups ahead of time
---@param t table
---@param f fun(v: any): any
---@return table
function functional.group_by(t, f) end

---combines two same-length sequences through a function f.
---f receives arguments `(t1[i], t2[i], i)`.
---iteration limited by `min(#t1, #t2)`, ignores nil results
---@param t1 table
---@param t2 table
---@param f fun(a: any, b: any): any
---@return table
function functional.combine(t1, t2, f) end

---zips two sequences together into a new table, alternating from t1 and t2.
---eg. `zip({1, 2}, {3, 4})` -> `{1, 3, 2, 4}`.
---iteration limited by `min(#t1, #t2)`
---@param t1 table
---@param t2 table
---@return table
function functional.zip(t1, t2) end

---unzips a table into two new tables, alternating elements into each result.
---eg. `{1, 2, 3, 4}` -> `{1, 3}, {2, 4}`.
---gets an extra result in the first result for odd-length tables
---@param t table
---@return table, table
function functional.unzip(t) end

---maps a sequence `{a, b, c}` -> `collapse { f(a), f(b), f(c) }`.
---results from the function should generally be sequences,
---which are appended onto each other into one big sequence.
---automatically drops any nils, same as map
---@param t table
---@param f fun(v: any): table
---@return table
function functional.stitch(t, f) end

functional.map_stitch = functional.stitch

---maps a sequence `{a, b, c}` -> `{ f(a, b), f(b, c), f(c, a) }`.
---useful for inter-dependent data.
---automatically drops any nils, same as map
---@param t table
---@param f fun(a: any, b: any): any
---@return table
function functional.cycle(t, f) end

functional.map_cycle = functional.cycle

---maps a sequence `{a, b, c}` -> `{ f(a, b), f(b, c) }`.
---useful for inter-dependent data.
---automatically drops any nils, same as map
---@param t table
---@param f fun(a: any, b: any): any
---@return table
function functional.chain(t, f) end

functional.map_chain = functional.chain

---maps a sequence `{a, b, c, d}` -> `{ f(a,b), f(a,c), f(a,d), f(b,c), f(b,d), f(c,d) }`.
---all distinct pairs are mapped, useful for any N² dataset (eg finding neighbours)
---@param t table
---@param f fun(a: any, b: any): any
---@return table
function functional.map_pairs(t, f) end

---generate data into a table.
---basically a map on numeric values from 1 to count.
---nil values are omitted in the result, as for map
---@param count number
---@param f fun(i: number): any
---@return table
function functional.generate(count, f) end

---2d version of generate.
---note: ends up with a 1d table;
---if you need a 2d table, you should nest 1d generate calls
---@param width number
---@param height number
---@param f fun(x: number, y: number): any
---@return table
function functional.generate_2d(width, height, f) end

---true if any element of the table matches f
---@param t table
---@param f fun(v: any): boolean
---@return boolean
function functional.any(t, f) end

---true if no element of the table matches f
---@param t table
---@param f fun(v: any): boolean
---@return boolean
function functional.none(t, f) end

---true if all elements of the table match f
---@param t table
---@param f fun(v: any): boolean
---@return boolean
function functional.all(t, f) end

---counts the elements of t that match f
---@param t table
---@param f fun(v: any): boolean
---@return number
function functional.count(t, f) end

---counts the elements of t equal to v
---@param t table
---@param v any
---@return number
function functional.count_value(t, v) end

---true if the table contains element e
---@param t table
---@param e any
---@return boolean
function functional.contains(t, e) end

---return the numeric sum of all elements of t
---@param t table
---@return number
function functional.sum(t) end

---return the numeric mean of all elements of t
---@param t table
---@return number
function functional.mean(t) end

---return the minimum and maximum of t in one pass,
---or zero for both if t is empty
---@param t table
---@return number, number
function functional.minmax(t) end

---return the maximum element of t, or zero if t is empty
---@param t table
---@return number
function functional.max(t) end

---return the minimum element of t, or zero if t is empty
---@param t table
---@return number
function functional.min(t) end

---return the element of the table that results in the lowest numeric value.
---(function receives element and index respectively)
---@param t table
---@param f fun(v: any): number
---@return any
function functional.find_min(t, f) end

---return the element of the table that results in the greatest numeric value.
---(function receives element and index respectively)
---@param t table
---@param f fun(v: any): number
---@return any
function functional.find_max(t, f) end

functional.find_best = functional.find_max

---return the element of the table that results in the value nearest to the passed target
---@param t table
---@param f fun(v: any): number
---@param target number
---@return any
function functional.find_nearest(t, f, target) end

---return the first element of the table that results in a true filter
---@param t table
---@param f fun(v: any): boolean
---@return any|nil
function functional.find_match(t, f) end

---@class sequence
---@overload fun(t?: table): sequence
sequence = {}

---upgrade a table into a sequence, or create a new sequence
---@param t? table
---@return sequence
function sequence:new(t) end

---@return fun(): number, any
function sequence:ipairs() end

---@return fun(): number, any
function sequence:iterate() end

---@return sequence
function sequence:keys() end

---@return sequence
function sequence:values() end

---@return sequence
function sequence:dedupe() end

---@return sequence
function sequence:collapse() end

---@param ... table
---@return sequence
function sequence:append(...) end

---@return sequence
function sequence:copy() end

---@return sequence
function sequence:deep_copy() end

---@param f fun(v: any): any
---@return sequence
function sequence:map(f) end

---@param k any
---@return sequence
function sequence:map_field(k) end

---@param m string
---@param ... any
---@return sequence
function sequence:map_call(m, ...) end

---@param f fun(v: any): boolean
---@return sequence
function sequence:filter(f) end

---@param f fun(v: any): boolean
---@return sequence
function sequence:remove_if(f) end

---@param other table
---@return sequence
function sequence:zip(other) end

---@param other table
---@param f fun(a: any, b: any): any
---@return sequence
function sequence:combine(other, f) end

---@param f fun(v: any): table
---@return sequence
function sequence:stitch(f) end

---@param f fun(a: any, b: any): any
---@return sequence
function sequence:cycle(f) end

---@param f fun(a: any, b: any): any
---@return sequence
function sequence:chain(f) end

---@param f fun(a: any, b: any): any
---@return sequence
function sequence:map_pairs(f) end

---@param f fun(v: any): boolean
---@return sequence, sequence
function sequence:partition(f) end

---@return sequence, sequence
function sequence:unzip() end

---@param less? fun(a: any, b: any): boolean
---@return sequence
function sequence:sort(less) end

---@param f fun(v: any, i?: number): any
---@return sequence|any
function sequence:foreach(f) end

---@param seed any
---@param f fun(acc: any, v: any): any
---@return any
function sequence:reduce(seed, f) end

---@param f fun(v: any): boolean
---@return boolean
function sequence:any(f) end

---@param f fun(v: any): boolean
---@return boolean
function sequence:none(f) end

---@param f fun(v: any): boolean
---@return boolean
function sequence:all(f) end

---@param f fun(v: any): boolean
---@return number
function sequence:count(f) end

---@param e any
---@return boolean
function sequence:contains(e) end

---@return number
function sequence:sum() end

---@return number
function sequence:mean() end

---@return number, number
function sequence:minmax() end

---@return number
function sequence:max() end

---@return number
function sequence:min() end

---@param f fun(v: any): number
---@return any
function sequence:find_min(f) end

---@param f fun(v: any): number
---@return any
function sequence:find_max(f) end

---@param f fun(v: any): number
---@param target number
---@return any
function sequence:find_nearest(f, target) end

---@param f fun(v: any): boolean
---@return any|nil
function sequence:find_match(f) end

---@class set
---@overload fun(elements?: table): set
set = {}

---construct a new set.
---elements is an optional ordered table of elements to be added to the set
---@param elements? table
---@return set
function set:new(elements) end

---check if an element is present in the set
---@param v any
---@return boolean
function set:has(v) end

---add a value to the set, if it's not already present
---@param v any
---@return set
function set:add(v) end

---remove a value from the set, if it's present
---@param v any
---@return set
function set:remove(v) end

---remove all elements from the set
function set:clear() end

---get the number of distinct values in the set
---@return number
function set:size() end

---return a value from the set.
---index must be between 1 and size() inclusive.
---adding/removing invalidates indices
---@param index number
---@return any
function set:get(index) end

---iterate the values in the set, along with their index
---@return fun(): number, any
function set:ipairs() end

---get a copy of the values in the set, as a simple table
---@return table
function set:values() end

---get a direct reference to the internal list of values in the set.
---do NOT modify the result, or you'll break the set!
---for read-only access it avoids a needless table copy
---(eg. this is sensible to pass to functional apis)
---@return table
function set:values_readonly() end

---convert to an ordered table, destroying set-like properties
---and deliberately disabling the initial set object
---@return table
function set:to_table() end

---add all the elements present in the other set
---@param other set
---@return set
function set:add_set(other) end

---remove all the elements present in the other set
---@param other set
---@return set
function set:subtract_set(other) end

---copy a set
---@return set
function set:copy() end

---create a new set containing the complement of the other set contained in this one.
---the elements present in this set but not present in the other set will remain in the result
---@param other set
---@return set
function set:complement(other) end

set.difference = set.complement

---create a new set containing the union of this set with another.
---an element present in either set will be present in the result
---@param other set
---@return set
function set:union(other) end

---create a new set containing the intersection of this set with another.
---only the elements present in both sets will remain in the result
---@param other set
---@return set
function set:intersection(other) end

---create a new set containing the symmetric difference of this set with another.
---only the elements not present in both sets will remain in the result.
---similar to a logical XOR operation
---@param other set
---@return set
function set:symmetric_difference(other) end

set.xor = set.symmetric_difference

---@class vec3
---@field x number
---@field y number
---@field z number
---@overload fun(x?: number, y?: number, z?: number): vec3
---@overload fun(other: vec3): vec3
---@overload fun(t: number[]): vec3
---@overload fun(t: {x: number, y: number, z: number}): vec3
---@operator add(vec3): vec3
---@operator sub(vec3): vec3
---@operator mul(number|vec3): vec3
---@operator div(number|vec3): vec3
vec3 = {}

---@return vec3
function vec3:copy() end

---@param x number
---@param y number
---@param z number
---@return vec3
function vec3:xyz(x, y, z) end

---@param x number
---@param y number
---@param z number
---@return vec3
function vec3:filled(x, y, z) end

---@return vec3
function vec3:zero() end

---@param x? number
---@param y? number
---@param z? number
---@return vec3
function vec3:pooled(x, y, z) end

---@return vec3
function vec3:pooled_copy() end

function vec3:release() end

---@return number, number, number
function vec3:unpack() end

---@return table
function vec3:pack() end

---@param x number
---@param y? number
---@param z? number
---@return vec3
function vec3:sset(x, y, z) end

---@param v vec3
---@return vec3
function vec3:vset(v) end

---@param v vec3
---@return vec3
function vec3:swap(v) end

---@param v vec3
---@return vec3
function vec3:vaddi(v) end

---@param v vec3
---@return vec3
function vec3:vsubi(v) end

---@param v vec3
---@return vec3
function vec3:vmuli(v) end

---@param v vec3
---@return vec3
function vec3:vdivi(v) end

---@param x number
---@param y? number
---@param z? number
---@return vec3
function vec3:saddi(x, y, z) end

---@param x number
---@param y? number
---@param z? number
---@return vec3
function vec3:ssubi(x, y, z) end

---@param x number
---@param y? number
---@param z? number
---@return vec3
function vec3:smuli(x, y, z) end

---@param x number
---@param y? number
---@param z? number
---@return vec3
function vec3:sdivi(x, y, z) end

---@param v vec3
---@param t number
---@return vec3
function vec3:fmai(v, t) end

---@param v vec3
---@return vec3
function vec3:vadd(v) end

---@param v vec3
---@return vec3
function vec3:vsub(v) end

---@param v vec3
---@return vec3
function vec3:vmul(v) end

---@param v vec3
---@return vec3
function vec3:vdiv(v) end

---@param x number
---@param y? number
---@param z? number
---@return vec3
function vec3:sadd(x, y, z) end

---@param x number
---@param y? number
---@param z? number
---@return vec3
function vec3:ssub(x, y, z) end

---@param x number
---@param y? number
---@param z? number
---@return vec3
function vec3:smul(x, y, z) end

---@param x number
---@param y? number
---@param z? number
---@return vec3
function vec3:sdiv(x, y, z) end

---@param v vec3
---@param t number
---@return vec3
function vec3:fma(v, t) end

---@return number
function vec3:length_squared() end

---@return number
function vec3:length() end

---@param other vec3
---@return number
function vec3:distance_squared(other) end

---@param other vec3
---@return number
function vec3:distance(other) end

---@return vec3
function vec3:normalisei() end

---@return number
function vec3:normalisei_len() end

---@return vec3, number
function vec3:normalisei_both() end

---@return vec3
function vec3:normalised() end

---@return vec3, number
function vec3:normalised_len() end

---@return vec3
function vec3:inversei() end

---@return vec3
function vec3:inverse() end

---@param swizzle string "x", "y", or "z"
---@return number
function vec3:extract_single(swizzle) end

---@param swizzle string
---@param v number
---@return vec3
function vec3:infuse_single(swizzle, v) end

---@param swizzle string e.g. "xy", "xz", "yz"
---@param into? vec2
---@return vec2
function vec3:extract_vec2(swizzle, into) end

---@param swizzle string
---@param v vec2
---@return vec3
function vec3:infuse_vec2(swizzle, v) end

---@param swizzle string e.g. "xy", "xz", "yz"
---@param angle number
---@return vec3
function vec3:rotatei(swizzle, angle) end

---@param swizzle string
---@param angle number
---@return vec3
function vec3:rotate(swizzle, angle) end

---@param x_angle number
---@param y_angle number
---@param z_angle number
---@return vec3
function vec3:rotate_euleri(x_angle, y_angle, z_angle) end

---@param x_angle number
---@param y_angle number
---@param z_angle number
---@return vec3
function vec3:rotate_euler(x_angle, y_angle, z_angle) end

---@return vec3
function vec3:rot180i() end

---@return vec3
function vec3:rot180() end

---@param swizzle string
---@param angle number
---@param pivot vec3
---@return vec3
function vec3:rotate_aroundi(swizzle, angle, pivot) end

---@param swizzle string
---@param angle number
---@param pivot vec3
---@return vec3
function vec3:rotate_around(swizzle, angle, pivot) end

---@param v vec3
---@return vec3
function vec3:mini(v) end

---@param v vec3
---@return vec3
function vec3:min(v) end

---@param v vec3
---@return vec3
function vec3:maxi(v) end

---@param v vec3
---@return vec3
function vec3:max(v) end

---@param min vec3
---@param max vec3
---@return vec3
function vec3:clampi(min, max) end

---@param min vec3
---@param max vec3
---@return vec3
function vec3:clamp(min, max) end

---@return vec3
function vec3:absi() end

---@return vec3
function vec3:abs() end

---@return vec3
function vec3:floori() end

---@return vec3
function vec3:floor() end

---@return vec3
function vec3:ceili() end

---@return vec3
function vec3:ceil() end

---@return vec3
function vec3:roundi() end

---@return vec3
function vec3:round() end

---@param other vec3
---@param amount number
---@return vec3
function vec3:lerpi(other, amount) end

---@param other vec3
---@param amount number
---@return vec3
function vec3:lerp(other, amount) end

---@param other vec3
---@param amount number
---@param eps number
---@return vec3
function vec3:lerp_epsi(other, amount, eps) end

---@param other vec3
---@param amount number
---@param eps number
---@return vec3
function vec3:lerp_eps(other, amount, eps) end

---@param a vec3
---@param b vec3
---@return number
function vec3.dot(a, b) end

---@param a vec3
---@param b vec3
---@return vec3
function vec3.crossi(a, b) end

---@param a vec3
---@param b vec3
---@param into? vec3
---@return vec3
function vec3.cross(a, b, into) end

---@param a vec3
---@param b vec3
---@return number
function vec3.sproj(a, b) end

---@param a vec3
---@param b vec3
---@return vec3
function vec3.vproji(a, b) end

---@param a vec3
---@param b vec3
---@return vec3
function vec3.vproj(a, b) end

---@param a vec3
---@param b vec3
---@return vec3
function vec3.vreji(a, b) end

---@param a vec3
---@param b vec3
---@return vec3
function vec3.vrej(a, b) end

---@param mu number
---@param dt number
---@return vec3
function vec3:apply_friction(mu, dt) end

---@param mu_x number
---@param mu_y number
---@param dt number
---@return vec3
function vec3:apply_friction_xy(mu_x, mu_y, dt) end

---@param a vec3
---@param b vec3
---@return boolean
function vec3.equals(a, b) end

---@param a vec3
---@param b vec3
---@return boolean
function vec3.nequals(a, b) end

---@class intersect
intersect = {}

---@param pos vec2
---@param rad number
---@param v vec2
---@return boolean
function intersect.circle_point_overlap(pos, rad, v) end

---@param a_pos vec2
---@param a_rad number
---@param b_pos vec2
---@param b_rad number
---@return boolean
function intersect.circle_circle_overlap(a_pos, a_rad, b_pos, b_rad) end

---@param pos vec2
---@param hs vec2
---@param v vec2
---@return boolean
function intersect.aabb_point_overlap(pos, hs, v) end

---return true on overlap, false otherwise
---@param a_pos vec2
---@param a_hs vec2
---@param b_pos vec2
---@param b_hs vec2
---@return boolean
function intersect.aabb_aabb_overlap(a_pos, a_hs, b_pos, b_hs) end

---return true on overlap, false otherwise
---@param a_pos vec2
---@param a_hs vec2
---@param b_pos vec2
---@param b_rad number
---@return boolean
function intersect.aabb_circle_overlap(a_pos, a_hs, b_pos, b_rad) end

---overlap a line segment with a circle
---@param a_start vec2
---@param a_end vec2
---@param a_rad number
---@param b_pos vec2
---@param b_rad number
---@return boolean
function intersect.line_circle_overlap(a_start, a_end, a_rad, b_pos, b_rad) end

---@param a_pos vec2
---@param a_rad number
---@param b vec2
---@param into? vec2
---@return vec2|boolean
function intersect.circle_point_collide(a_pos, a_rad, b, into) end

---@param a_pos vec2
---@param a_rad number
---@param b_pos vec2
---@param b_rad number
---@param into? vec2
---@return vec2|boolean
function intersect.circle_circle_collide(a_pos, a_rad, b_pos, b_rad, into) end

---discrete displacement: return msv to push point to closest edge of aabb
---@param pos vec2
---@param hs vec2
---@param v vec2
---@param into? vec2
---@return vec2|boolean
function intersect.aabb_point_collide(pos, hs, v, into) end

---discrete displacement: return msv on collision, false otherwise
---@param a_pos vec2
---@param a_hs vec2
---@param b_pos vec2
---@param b_hs vec2
---@param into? vec2
---@return vec2|boolean
function intersect.aabb_aabb_collide(a_pos, a_hs, b_pos, b_hs, into) end

---return msv on collision, false otherwise
---@param a_pos vec2
---@param a_hs vec2
---@param b_pos vec2
---@param b_rad number
---@param into? vec2
---@return vec2|boolean
function intersect.aabb_circle_collide(a_pos, a_hs, b_pos, b_rad, into) end

---collide a line segment with a circle
---@param a_start vec2
---@param a_end vec2
---@param a_rad number
---@param b_pos vec2
---@param b_rad number
---@param into? vec2
---@return vec2|boolean
function intersect.line_circle_collide(a_start, a_end, a_rad, b_pos, b_rad, into) end

---collide 2 line segments
---@param a_start vec2
---@param a_end vec2
---@param a_rad number
---@param b_start vec2
---@param b_end vec2
---@param b_rad number
---@param into? vec2
---@return vec2|boolean
function intersect.line_line_collide(a_start, a_end, a_rad, b_start, b_end, b_rad, into) end

---@param a vec2
---@param b_pos vec2
---@param b_rad number
---@return boolean
function intersect.point_circle_overlap(a, b_pos, b_rad) end

---@param a vec2
---@param b_pos vec2
---@param b_rad number
---@param into? vec2
---@return vec2|boolean
function intersect.point_circle_collide(a, b_pos, b_rad, into) end

---@param a vec2
---@param b_pos vec2
---@param b_hs vec2
---@return boolean
function intersect.point_aabb_overlap(a, b_pos, b_hs) end

---@param a vec2
---@param b_pos vec2
---@param b_hs vec2
---@param into? vec2
---@return vec2|boolean
function intersect.point_aabb_collide(a, b_pos, b_hs, into) end

---@param a vec2
---@param a_rad number
---@param b_pos vec2
---@param b_hs vec2
---@return boolean
function intersect.circle_aabb_overlap(a, a_rad, b_pos, b_hs) end

---@param a vec2
---@param a_rad number
---@param b_pos vec2
---@param b_hs vec2
---@param into? vec2
---@return vec2|boolean
function intersect.circle_aabb_collide(a, a_rad, b_pos, b_hs, into) end

---@param a vec2
---@param a_rad number
---@param b_start vec2
---@param b_end vec2
---@param b_rad number
---@param into? vec2
---@return vec2|boolean
function intersect.circle_line_collide(a, a_rad, b_start, b_end, b_rad, into) end

---get the nearest point on the line segment a from point b
---@param a_start vec2
---@param a_end vec2
---@param b_pos vec2
---@param into? vec2
---@return vec2
function intersect.nearest_point_on_line(a_start, a_end, b_pos, into) end

---clamp point v to the bounds of the aabb
---@param pos vec2
---@param hs vec2
---@param v vec2
---@param into? vec2
---@return vec2
function intersect.aabb_point_clamp(pos, hs, v, into) end

---convert raw x, y, w, h rectangle components to aabb vectors
---@param x number
---@param y number
---@param w number
---@param h number
---@return vec2, vec2
function intersect.rect_raw_to_aabb(x, y, w, h) end

---convert (x, y), (w, h) rectangle vectors to aabb vectors
---@param pos vec2
---@param size vec2
---@return vec2, vec2
function intersect.rect_to_aabb(pos, size) end

---check if a point is in a polygon.
---based on winding number, so re-intersecting areas are counted as solid rather than inverting
---@param point vec2
---@param poly vec2[]
---@return boolean
function intersect.point_in_poly(point, poly) end

---resolve a collision between two bodies, given a minimum separating vector from a's frame of reference.
---balance should be 0-1; 1 = only a_pos moves, 0 = only b_pos moves, 0.5 = balanced (default)
---@param a_pos vec2
---@param b_pos vec2
---@param msv vec2
---@param balance? number
function intersect.resolve_msv(a_pos, b_pos, msv, balance) end

---gets a normalised balance factor from two mass inputs,
---treating <=0, infinite, or nil masses as static bodies.
---returns false if colliding two static bodies (invalid)
---@param a_mass number
---@param b_mass number
---@return number|boolean
function intersect.balance_from_mass(a_mass, b_mass) end

---bounce a velocity off of a normal (modifying velocity).
---essentially flips the part of the velocity in the direction of the normal
---@param velocity vec2
---@param normal vec2
---@param conservation? number
---@return vec2
function intersect.bounce_off(velocity, normal, conservation) end

---mutual bounce; two similar bodies bounce off each other, transferring energy
---@param velocity_a vec2
---@param velocity_b vec2
---@param normal vec2
---@param conservation? number
function intersect.mutual_bounce(velocity_a, velocity_b, normal, conservation) end

---@param result vec2|boolean
---@return vec2|boolean
function intersect.reverse_msv(result) end

---@class timer
---@overload fun(time: number, on_progress?: fun(progress: number, timer: timer), on_finish?: fun(progress: number, timer: timer)): timer
timer = {}

---create a timer, with optional callbacks.
---callbacks receive as arguments:
---the current progress as a number from 0 to 1 (so can be used for lerps),
---and the timer object (so it can be reset if needed)
---@param time number
---@param on_progress? fun(progress: number, timer: timer)
---@param on_finish? fun(progress: number, timer: timer)
---@return timer
function timer:new(time, on_progress, on_finish) end

---update this timer, calling the relevant callback if it exists
---@param dt number
function timer:update(dt) end

---check if the timer has expired
---@return boolean
function timer:expired() end

---get the timer's progress from 0 to 1
---@return number
function timer:progress() end

---reset the timer; optionally change the time.
---will resume calling the same callbacks, so can be used for intervals
---@param time? number
---@return timer
function timer:reset(time) end

---@class pubsub
---@overload fun(): pubsub
pubsub = {}

---create a new pubsub bus
---@return pubsub
function pubsub:new() end

---publish an event, with optional arguments.
---notifies both the direct subscribers, and those subscribed to "everything"
---@param event string
---@param ... any
function pubsub:publish(event, ...) end

---subscribe to an event.
---can be a specifically named event, or "everything" to get notified for any event.
---for "everything", the callback will receive the event name as the first argument
---@param event string
---@param callback function
function pubsub:subscribe(event, callback) end

---subscribe to an event, automatically unsubscribing once called.
---returns the wrapper function that can be used to unsubscribe early if needed
---@param event string
---@param callback function
---@return function
function pubsub:subscribe_once(event, callback) end

---unsubscribe from an event
---@param event string
---@param callback function
function pubsub:unsubscribe(event, callback) end

---check if there is a subscriber for a given event
---@param event string
---@return boolean
function pubsub:has_subscriber(event) end

---@class state_machine
---@overload fun(states?: table, start_in_state?: string): state_machine
state_machine = {}

---@param states? table
---@param start_in_state? string
---@return state_machine
function state_machine:new(states, start_in_state) end

---get the current state table (or nil if it doesn't exist)
---@return table|nil
function state_machine:current_state() end

---@param name string
---@return boolean
function state_machine:in_state(name) end

---@param name string
---@return boolean
function state_machine:has_state(name) end

---add a state
---@param name string
---@param state table|function
---@return state_machine
function state_machine:add_state(name, state) end

---remove a state
---@param name string
---@return state_machine
function state_machine:remove_state(name) end

---hard-replace a state table.
---if replacing the current state, exit is called on the old state and enter on the new.
---mask_transitions can be used to prevent this if needed
---@param name string
---@param state table|function
---@param mask_transitions? boolean
---@return state_machine
function state_machine:replace_state(name, state, mask_transitions) end

---ensure a state doesn't exist; transition out of it if we're currently in it
---@param name string
---@return state_machine
function state_machine:clear_state(name) end

---set the current state.
---if the enter callback of the target state returns a valid state name,
---it is transitioned to in turn, and so on until the machine is at rest
---@param name string
---@param reset? boolean
---@return state_machine
function state_machine:set_state(name, reset) end

---reset the machine state to whatever state was specified at creation
function state_machine:reset() end

---perform an update, passing optional delta time as an arg to the state functions.
---if the state update returns a valid state name, that state is set and nil is returned;
---otherwise the result is returned
---@param dt? number
---@return any
function state_machine:update(dt) end

function state_machine:draw() end

---@class async_class
---@overload fun(): async_class
async_class = {}

---@return async_class
function async_class:new() end

---add a task to the kernel
---@param f function
---@param args? table
---@param callback? function
---@param error_callback? function
---@return table
function async_class:call(f, args, callback, error_callback) end

---add an already-existing coroutine to the kernel
---@param co thread
---@param args? table
---@param callback? function
---@param error_callback? function
---@return table
function async_class:add(co, args, callback, error_callback) end

---remove a running task based on the reference we got earlier
---@param task table
---@return boolean
function async_class:remove(task) end

---update some task in the kernel
---@return boolean
function async_class:update() end

---update tasks for some amount of time
---@param t number
---@param early_out_stalls? boolean
function async_class:update_for_time(t, early_out_stalls) end

---await the result of a function or set of functions.
---returns the results
---@param to_call function|table
---@param args? table
---@return any
function async_class:await(to_call, args) end

---add a function to run after a certain delay (in seconds)
---@param f function
---@param delay number
function async_class:add_timeout(f, delay) end

---add a function to run repeatedly every delay (in seconds)
---@param f function
---@param delay number
function async_class:add_interval(f, delay) end

---@class async
async = {}

---@param ... any
---@return any
function async.yield(...) end

---stall the current coroutine until the rest of the queue has been processed
function async.stall() end

---make the current coroutine wait for a given time
---@param time number
function async.wait(time) end

---repeatedly calls the provided function until it returns something,
---stalling each time it doesn't, returning the result in the end
---@param f function
---@return any
function async.value(f) end

---make an iterator or search function asynchronous, stalling every n (or 1) iterations.
---can be useful with functional queries when done in a coroutine
---@param f function
---@param stall? boolean
---@param n? number
---@return function
function async.wrap_iterator(f, stall, n) end

---@class colour
colour = {}

---@param r number
---@param g number
---@param b number
---@return number
function colour.pack_rgb(r, g, b) end

---@param rgb number
---@return number, number, number
function colour.unpack_rgb(rgb) end

---@param r number
---@param g number
---@param b number
---@param a number
---@return number
function colour.pack_argb(r, g, b, a) end

---@param argb number
---@return number, number, number, number
function colour.unpack_argb(argb) end

---@param r number
---@param g number
---@param b number
---@param a number
---@return number
function colour.pack_rgba(r, g, b, a) end

---@param rgba number
---@return number, number, number, number
function colour.unpack_rgba(rgba) end

---convert hsl to rgb.
---all components are 0-1, hue is fraction of a turn rather than degrees or radians
---@param h number
---@param s number
---@param l number
---@return number, number, number
function colour.hsl_to_rgb(h, s, l) end

---convert rgb to hsl
---@param r number
---@param g number
---@param b number
---@return number, number, number
function colour.rgb_to_hsl(r, g, b) end

---convert hsv to rgb.
---all components are 0-1, hue is fraction of a turn rather than degrees or radians
---@param h number
---@param s number
---@param v number
---@return number, number, number
function colour.hsv_to_rgb(h, s, v) end

---convert rgb to hsv
---@param r number
---@param g number
---@param b number
---@return number, number, number
function colour.rgb_to_hsv(r, g, b) end

---convert between hsl and hsv colour spaces
---@param h number
---@param s number
---@param l number
---@return number, number, number
function colour.hsl_to_hsv(h, s, l) end

---@param h number
---@param s number
---@param v number
---@return number, number, number
function colour.hsv_to_hsl(h, s, v) end

---convert from Oklab colour space to RGB.
---see https://bottosson.github.io/posts/oklab/
---@param l number
---@param a number
---@param b number
---@return number, number, number
function colour.oklab_to_rgb(l, a, b) end

---@param r number
---@param g number
---@param b number
---@return number, number, number
function colour.rgb_to_oklab(r, g, b) end

---distance of one colour to another (linear space).
---can be used for finding nearest colours for palette mapping, for example
---@param ar number
---@param ag number
---@param ab number
---@param br number
---@param bg number
---@param bb number
---@return number
function colour.distance_rgb(ar, ag, ab, br, bg, bb) end

---@param a number
---@param b number
---@return number
function colour.distance_packed_rgb(a, b) end

---@class measure
measure = {}

---measure the mean, minimum, and maximum time taken in seconds to run test_function
---over several runs (default 1000).
---warmup_runs can be provided to give the JIT or cache some time to warm up
---@param test_function function
---@param runs? number
---@param warmup_runs? number
---@return number mean, number min, number max
function measure.time_taken(test_function, runs, warmup_runs) end

---measure the mean, minimum, and maximum memory increase in kilobytes for a run of test_function.
---doesn't modify the gc state each run, to emulate normal running conditions
---@param test_function function
---@param runs? number
---@param warmup_runs? number
---@return number mean, number min, number max
function measure.memory_taken(test_function, runs, warmup_runs) end

---measure the mean, minimum, and maximum memory increase in kilobytes for a run of test_function.
---performs a full collection each run and then stops the gc,
---so the amount reported is as close as possible to the total amount allocated each run
---@param test_function function
---@param runs? number
---@param warmup_runs? number
---@return number mean, number min, number max
function measure.memory_taken_strict(test_function, runs, warmup_runs) end

---@class sort
sort = {}

---@param array table
---@param less? fun(a: any, b: any): boolean
---@return table
function sort.stable_sort(array, less) end

---@param array table
---@param less? fun(a: any, b: any): boolean
---@return table
function sort.insertion_sort(array, less) end

---@param array table
---@param less? fun(a: any, b: any): boolean
---@return table
function sort.unstable_sort(array, less) end

---@param a any
---@param b any
---@return boolean
function sort.default_less(a, b) end

---export sort core to the global table module
function sort.export() end

---@class Class
---@field __type string the name of the class
---@field __id integer unique id for the class
---@field __super Class? parent class if any
---@field __is table<Class, boolean> table of class membership
---@field __index Class prototype chain
local Class = {}

---perform a (partial) super construction for an instance
---for any nested super calls, it'll call the relevant one in the
---heirarchy, assuming no super calls have been missed
---@param ... any arguments to pass to the superclass constructor
function Class:super(...) end

---checking class membership for probably-too-dynamic code
---returns true for both extended classes and implemented interfaces
---(implemented with a hashset for fast lookups)
---@param t Class the class to check against
---@return boolean
function Class:is(t) end

---return the name of the class
---@return string
function Class:type() end

---build a new class
---@param ... any constructor arguments
function Class:new(...) end

---Create a new class
---@generic T: Class
---@param config? {name?: string, extends?: Class, implements?: Class[], default_tostring?: boolean}
---@return T
function class(config) end

---@class vec2
---@field x number
---@field y number
---@overload fun(x?: number, y?: number): vec2
---@overload fun(other: vec2): vec2
---@overload fun(t: number[]): vec2
---@overload fun(t: {x: number, y: number}): vec2
---@operator add(vec2): vec2
---@operator sub(vec2): vec2
---@operator mul(number|vec2): vec2
---@operator div(number|vec2): vec2
vec2 = {}

---@return vec2
function vec2:copy() end

---@param x number
---@param y number
---@return vec2
function vec2:xy(x, y) end

---@param length number
---@param angle number
---@return vec2
function vec2:polar(length, angle) end

---@param v number
---@return vec2
function vec2:filled(v) end

---@return vec2
function vec2:zero() end

---@param x? number
---@param y? number
---@return vec2
function vec2:pooled(x, y) end

---get a pooled copy of an existing vector
---@return vec2
function vec2:pooled_copy() end

function vec2:release() end

---unpack for multi-args
---@return number x, number y
function vec2:unpack() end

---pack when a sequence is needed
---@return number[]
function vec2:pack() end

---@param x number
---@param y? number
---@return vec2 self
function vec2:scalar_set(x, y) end

---@param v vec2
---@return vec2 self
function vec2:vector_set(v) end

---@param v vec2
---@return vec2 self
function vec2:set(v) end

---@param v vec2
---@return vec2 self
function vec2:swap(v) end

---@param v vec2
---@return vec2 self
function vec2:vector_add_inplace(v) end

---@param v vec2
---@return vec2 self
function vec2:vector_sub_inplace(v) end

---@param v vec2
---@return vec2 self
function vec2:vector_mul_inplace(v) end

---@param v vec2
---@return vec2 self
function vec2:vector_div_inplace(v) end

---@param x number
---@param y? number
---@return vec2 self
function vec2:scalar_add_inplace(x, y) end

---@param x number
---@param y? number
---@return vec2 self
function vec2:scalar_sub_inplace(x, y) end

---@param x number
---@param y? number
---@return vec2 self
function vec2:scalar_mul_inplace(x, y) end

---@param x number
---@param y? number
---@return vec2 self
function vec2:scalar_div_inplace(x, y) end

---(a + (b * t)) in-place. useful for integrating physics and adding directional offsets
---@param v vec2
---@param t number
---@return vec2 self
function vec2:fused_multiply_add_inplace(v, t) end

---@return vec2 self
function vec2:normalise_inplace() end

---@return vec2 self, number length
function vec2:normalise_both_inplace() end

---@return number length
function vec2:normalise_len_inplace() end

---@return vec2 self
function vec2:inverse_inplace() end

---@param angle number
---@return vec2 self
function vec2:rotate_inplace(angle) end

---@param angle number
---@param pivot vec2
---@return vec2 self
function vec2:rotate_around_inplace(angle, pivot) end

---rotate 90 degrees clockwise in-place (fast quarter rotation)
---@return vec2 self
function vec2:rot90r_inplace() end

---rotate 90 degrees counter-clockwise in-place (fast quarter rotation)
---@return vec2 self
function vec2:rot90l_inplace() end

---@return vec2 self
function vec2:rot180_inplace() end

---lerp towards the direction of a provided vector in-place (length unchanged)
---@param v vec2
---@param t number
---@return vec2 self
function vec2:lerp_direction_inplace(v, t) end

---@param v vec2
---@return vec2 self
function vec2:min_inplace(v) end

---@param v vec2
---@return vec2 self
function vec2:max_inplace(v) end

---@param min vec2
---@param max vec2
---@return vec2 self
function vec2:clamp_inplace(min, max) end

---@return vec2 self
function vec2:abs_inplace() end

---@return vec2 self
function vec2:sign_inplace() end

---@return vec2 self
function vec2:floor_inplace() end

---@return vec2 self
function vec2:ceil_inplace() end

---@return vec2 self
function vec2:round_inplace() end

---@param other vec2
---@param amount number
---@return vec2 self
function vec2:lerp_inplace(other, amount) end

---@param other vec2
---@param amount number
---@param eps number
---@return vec2 self
function vec2:lerp_eps_inplace(other, amount, eps) end

---@param other vec2
---@return vec2 self
function vec2:vector_projection_inplace(other) end

---@param other vec2
---@return vec2 self
function vec2:vector_rejection_inplace(other) end

---apply "physical" friction in-place
---@param mu number coefficient of friction
---@param dt number delta time
---@return vec2 self
function vec2:apply_friction_inplace(mu, dt) end

---apply "gamey" friction independently in both dimensions in-place
---@param mu_x number x-axis friction coefficient
---@param mu_y number y-axis friction coefficient
---@param dt number delta time
---@return vec2 self
function vec2:apply_friction_xy_inplace(mu_x, mu_y, dt) end

---mask out the min component in-place, with preference to keep x
---@return vec2 self
function vec2:major_inplace() end

---mask out the max component in-place, with preference to keep x
---@return vec2 self
function vec2:minor_inplace() end

---@return number
function vec2:length_squared() end

---@return number
function vec2:length() end

---@param other vec2
---@return number
function vec2:distance_squared(other) end

---@param other vec2
---@return number
function vec2:distance(other) end

---get the angle of this vector relative to (1, 0)
---@return number
function vec2:angle() end

---get the normalised difference in angle between two vectors
---@param v vec2
---@return number
function vec2:angle_difference(v) end

---@param other vec2
---@return number
function vec2:dot(other) end

---"fake" cross product (wedge product) - useful despite not being a true 3D cross product
---@param other vec2
---@return number
function vec2:cross(other) end

---@param other vec2
---@return number
function vec2:scalar_projection(other) end

---return the minimum component value
---@return number
function vec2:mincomp() end

---return the maximum component value
---@return number
function vec2:maxcomp() end

---true if a and b are functionally equivalent
---@param a vec2
---@param b vec2
---@return boolean
function vec2.equals(a, b) end

---true if a and b are not functionally equivalent.
---very slightly faster than `not vec2.equals(a, b)`
---@param a vec2
---@param b vec2
---@return boolean
function vec2.nequals(a, b) end

vec2.not_equals = vec2.nequals

---get the winding side of p, relative to the line a-b.
---based on the signed area of the triangle a-b-p.
---returns >0 when p left of line, =0 when p on line, <0 when p right of line
---@param a vec2
---@param b vec2
---@param p vec2
---@return number
function vec2.winding_side(a, b, p) end

---return whether a is nearer to v than b
---@param v vec2
---@param a vec2
---@param b vec2
---@return boolean
function vec2.nearer(v, a, b) end

---@param v vec2
---@return vec2
function vec2:vector_add(v) end

---@param v vec2
---@return vec2
function vec2:vector_sub(v) end

---@param v vec2
---@return vec2
function vec2:vector_mul(v) end

---@param v vec2
---@return vec2
function vec2:vector_div(v) end

---@param x number
---@param y? number
---@return vec2
function vec2:scalar_add(x, y) end

---@param x number
---@param y? number
---@return vec2
function vec2:scalar_sub(x, y) end

---@param x number
---@param y? number
---@return vec2
function vec2:scalar_mul(x, y) end

---@param x number
---@param y? number
---@return vec2
function vec2:scalar_div(x, y) end

---(a + (b * t)). useful for integrating physics and adding directional offsets. returns new vec2
---@param v vec2
---@param t number
---@return vec2
function vec2:fused_multiply_add(v, t) end

---@return vec2
function vec2:normalise() end

---@return vec2, number length
function vec2:normalise_both() end

---@return number length
function vec2:normalise_len() end

---@return vec2
function vec2:inverse() end

---@param angle number
---@return vec2
function vec2:rotate(angle) end

---@param angle number
---@param pivot vec2
---@return vec2
function vec2:rotate_around(angle, pivot) end

---@return vec2
function vec2:rot90r() end

---@return vec2
function vec2:rot90l() end

---@return vec2
function vec2:rot180() end

---lerp towards the direction of a provided vector (length unchanged). returns new vec2
---@param v vec2
---@param t number
---@return vec2
function vec2:lerp_direction(v, t) end

---@param v vec2
---@return vec2
function vec2:min(v) end

---@param v vec2
---@return vec2
function vec2:max(v) end

---@param min vec2
---@param max vec2
---@return vec2
function vec2:clamp(min, max) end

---@return vec2
function vec2:abs() end

---@return vec2
function vec2:sign() end

---@return vec2
function vec2:floor() end

---@return vec2
function vec2:ceil() end

---@return vec2
function vec2:round() end

---@param other vec2
---@param amount number
---@return vec2
function vec2:lerp(other, amount) end

---@param other vec2
---@param amount number
---@param eps number
---@return vec2
function vec2:lerp_eps(other, amount, eps) end

---@param other vec2
---@return vec2
function vec2:vector_projection(other) end

---@param other vec2
---@return vec2
function vec2:vector_rejection(other) end

---apply "physical" friction. returns new vec2
---@param mu number
---@param dt number
---@return vec2
function vec2:apply_friction(mu, dt) end

---apply "gamey" friction independently in both dimensions. returns new vec2
---@param mu_x number
---@param mu_y number
---@param dt number
---@return vec2
function vec2:apply_friction_xy(mu_x, mu_y, dt) end

---mask out the min component, with preference to keep x. returns new vec2
---@return vec2
function vec2:major() end

---mask out the max component, with preference to keep x. returns new vec2
---@return vec2
function vec2:minor() end

---@return vec2 self
function vec2:normalize_inplace() end

---@return vec2
function vec2:normalize() end

---@return vec2 self, number length
function vec2:normalize_both_inplace() end

---@return vec2, number length
function vec2:normalize_both() end

---@return number length
function vec2:normalize_len_inplace() end

---@return number length
function vec2:normalize_len() end

---@class batteries
---@field class fun(config?: {name?: string, extends?: table, implements?: table[], default_tostring?: boolean}): table
---@field assert assert
---@field mathx math
---@field math math
---@field tablex table
---@field table table
---@field stringx string
---@field string string
---@field sort sort
---@field stable_sort sort
---@field functional functional
---@field sequence sequence
---@field set set
---@field vec2 vec2
---@field vec3 vec3
---@field intersect intersect
---@field timer timer
---@field pubsub pubsub
---@field state_machine state_machine
---@field async async_class
---@field manual_gc fun(time_budget?: number, memory_ceiling?: number, disable_otherwise?: boolean)
---@field colour colour
---@field color colour
---@field pretty pretty
---@field measure measure
---@field make_pooled fun(class: table, limit?: integer)
---@field pathfind fun(args: table): any[]|false
local batteries = {}

---@return batteries self for chaining
function batteries:export() end

---@return batteries self for chaining
function batteries:camelCase() end

return batteries