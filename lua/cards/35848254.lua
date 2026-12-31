-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35848254, "Photon Lead", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Special Summon 1 Level 4 or lower LIGHT monster from your hand in face-up Attack Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { attribute = "LIGHT", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
