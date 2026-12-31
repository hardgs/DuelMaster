-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95026693, "Soul of Fire", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Your opponent draws 1 card. Select 1 Pyro-Type monster from your Deck and remove it from play. Inflict damage to your opponent equal to half the ATK of the removed monster. If you activate this card, you cannot declare an attack this turn.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "opponent" })
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
