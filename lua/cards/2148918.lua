-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2148918, "Armor Ninjitsu Art of Rust Mist", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "special_summoned",
    mandatory = true,
    description = "When a monster(s) is Special Summoned to your opponent's field, if you control a \"Ninja\" monster: Halve the current ATK of that Special Summoned monster(s).",
    condition = function(g) return true end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
