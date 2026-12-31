-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36730805, "Speedlift", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If you control exactly 1 Tuner and no other monsters: Special Summon 1 Level 4 or lower \"Speedroid\" monster from your Deck. Neither player can activate cards or effects when that monster is Special Summoned.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "speedroid" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
    end,
  }
end)
