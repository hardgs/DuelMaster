-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2047519, "Hidden Soldiers", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "When your opponent Normal or Flip Summons a monster: Special Summon 1 Level 4 or lower DARK monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { attribute = "DARK", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
