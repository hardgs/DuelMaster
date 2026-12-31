-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60534585, "Battle Instinct", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only when your opponent declares a direct attack and you control no monsters. Special Summon 1 Level 4 or lower Beast-Type monster from your hand, in face-up Attack Position.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Beast", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
