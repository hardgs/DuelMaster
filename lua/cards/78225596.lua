-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78225596, "Appliancer Celtopus", function(c)
  c:continuous{
    range = { "monster" },
    description = "This linked card cannot be targeted by your opponent's card effects, or their monsters' attacks.",
    props = { "cannot_be_targeted" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if an \"Appliancer\" Link Monster(s) you control that is not co-linked to this card is destroyed by battle or card effect: You can draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
