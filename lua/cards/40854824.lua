-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40854824, "Rainbow Refraction", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If a monster(s) you control whose original name is \"Rainbow Dragon\" or \"Rainbow Dark Dragon\" activated its effect this turn: Special Summon any number of \"Crystal Beast\" monsters with different names from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "crystal beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
