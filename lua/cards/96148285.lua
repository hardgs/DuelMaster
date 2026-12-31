-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96148285, "Triggered Summon", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a monster is Special Summoned to your opponent's side of the field. Each player can Special Summon 1 Level 4 or lower monster from their hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
