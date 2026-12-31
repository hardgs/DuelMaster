-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57496978, "Clashing Souls", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "During damage calculation, if your Attack Position monster battles an opponent's Attack Position monster with higher ATK: The controller of the battling monster with lower ATK can pay 500 LP for that monster to gain 500 ATK during damage calculation only, then keep repeating this effect until a play",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
