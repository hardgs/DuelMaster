-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76442616, "HERO's Bond", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If there is a face-up \"HERO\" monster on the field: Special Summon 2 Level 4 or lower \"Elemental HERO\" monsters from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "elemental hero" }, kind = "monster", levelMax = 4 }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
