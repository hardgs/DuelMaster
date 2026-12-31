-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78625592, "Spiritual Swords of Revealing Light", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "Once per attack, when an opponent's monster declares an attack: You can pay 1000 LP; negate that attack. During your opponent's turn: You can banish this card from your Graveyard; this turn, your opponent's monsters cannot attack directly.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
