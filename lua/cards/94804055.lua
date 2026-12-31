-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94804055, "Firewall", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When your opponent declares a direct attack, you can negate that monster's attack by removing from play 1 Pyro-Type monster in your Graveyard. Pay 500 Life Points during each of your Standby Phases. If you do not, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
