-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15335853, "Mecha Phantom Beast Sabre Hawk", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot attack your opponent directly.",
    props = { "cannot_attack" },
  }
  c:continuous{
    range = { "monster" },
    description = "If you have a monster in your Graveyard that is not a \"Mecha Phantom Beast\" monster, this card cannot attack.",
    props = { "cannot_attack" },
  }
  c:continuous{
    range = { "monster" },
    description = "While you control a Token, this card cannot be destroyed by battle or card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Tribute 1 Token, then target 1 card in either player's Graveyard; banish that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
