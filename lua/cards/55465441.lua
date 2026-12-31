-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55465441, "Give and Take", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Special Summon 1 monster from your Graveyard to your opponent's side of the field in Defense Position, and increase the Level of 1 monster you control by the Level of the Special Summoned monster, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
