-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11925569, "Hunting Instinct", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "special_summoned",
    mandatory = true,
    description = "When a monster(s) is Special Summoned to your opponent's field (except during the Damage Step): Special Summon 1 Dinosaur monster from your hand.",
    condition = function(g) return true end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Dinosaur", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
