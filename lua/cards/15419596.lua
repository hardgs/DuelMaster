-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15419596, "Ghost Bird of Bewitchment", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card gains an effect based on your Main Monster Zone it is in.\n\u{25cf} Leftmost: Gains 1000 ATK/DEF.\n\u{25cf} Rightmost: Can make up to 2 attacks on monsters during each Battle Phase.\n\u{25cf} Center: Your opponent cannot target this card with card effects, also it cannot be destroyed by your opponent's card effec",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
