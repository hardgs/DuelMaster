-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94256039, "Tower of Babel", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time a Spell Card is activated, place 1 Spell Counter on this card when that Spell Card resolves. If the 4th Spell Counter is placed on this card: Destroy this card, and if you do, the player who activated the Spell Card at that time takes 3000 damage.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
