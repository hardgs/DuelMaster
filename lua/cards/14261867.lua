-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14261867, "8-Claws Scorpion", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card attacks an opponent's face-down Defense Position monster, this card's ATK becomes 2400 during damage calculation only.",
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", value = 2400 })
    end,
  }
end)
