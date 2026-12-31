-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61705417, "Graverobber", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 Spell Card from your opponent's Graveyard. You can use it as your hand until the end of the turn. If you use it, you take 2000 points of damage.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 2000, who = "me" })
    end,
  }
end)
