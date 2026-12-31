-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65285459, "Sunavalon Dryanome", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be targeted for attacks, but does not prevent your opponent from attacking you directly.",
    props = { "cannot_be_targeted" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when a monster this card points to is targeted for an attack: You can negate the attack, and if you do, move that monster you control to another of your Main Monster Zones.",
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
    end,
  }
end)
