-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41927278, "Double-Edged Sword", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can only control 1 \"Double-Edged Sword\". The equipped monster gains 2000 ATK, also both players take any battle damage from attacks involving the equipped monster. If you take 2000 or more battle damage: Send this card to the GY.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 2000, dur = "end_turn" })
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
