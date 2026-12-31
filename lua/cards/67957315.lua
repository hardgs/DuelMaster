-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67957315, "Spirit Ryu", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "During your Battle Step, if this card battles (Quick Effect): You can discard 1 Dragon monster to the GY; this card gains 1000 ATK/DEF until the end of the Battle Phase.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { race = "Dragon", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
