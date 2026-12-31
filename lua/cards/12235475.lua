-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12235475, "Fabled Ashenveil", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "Once per battle, if this card battles, during damage calculation (Quick Effect): You can send 1 card from your hand to the GY; this card gains 600 ATK during that damage calculation only.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 600, dur = "end_turn" })
    end,
  }
end)
