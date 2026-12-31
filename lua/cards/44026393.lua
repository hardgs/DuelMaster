-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44026393, "Mecha Phantom Beast Raiten", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can discard 1 card; Special Summon 1 \"Mecha Phantom Beast Token\" (Machine/WIND/Level 3/ATK 0/DEF 0), also you can only use \"Mecha Phantom Beast\" monsters as Fusion, Synchro, Xyz, or Link Material for a Summon, for the rest of this turn.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Mecha Phantom Beast", atk = 0, def = 0, level = 3, attribute = "WIND" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While you control a Token, this card cannot be destroyed by battle or card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
  }
end)
