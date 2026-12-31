-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57782164, "Gagagawind", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Special Summon 1 \"Gagaga\" monster from your hand as a Level 4 monster.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "gagaga" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
