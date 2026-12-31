-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92080692, "Showdown of the Secret Sense Scroll Techniques", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When your opponent activates a Spell/Trap Card, or monster effect, with the same name as a card in their GY: Negate the activation, and if you do, destroy that card.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
