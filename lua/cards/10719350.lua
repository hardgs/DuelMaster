-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10719350, "Fire Formation - Tensu", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    description = "During your Main Phase, you can Normal Summon 1 Beast-Warrior monster in addition to your Normal Summon/Set. (You can only gain this effect once per turn.) All Beast-Warrior monsters you control gain 100 ATK.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Beast-Warrior", kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 100, dur = "end_turn" })
    end,
  }
end)
