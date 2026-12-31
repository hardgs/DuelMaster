-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87607094, "Borrel Reboot", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 3,
    description = "When your opponent activates a Spell/Trap Card, while you control a \"Rokket\" or \"Borrel\" monster: Negate the activation, and if you do, Set that card face-down on your opponent's field, but it cannot be activated this turn. You can activate this card from your hand by paying half your LP.",
    operation = function(g)
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
