-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67489919, "Mecha Phantom Beast Blue Impala", function(c)
  c:continuous{
    range = { "monster" },
    description = "While you control a Token, this card cannot be destroyed by battle or card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
  }
  c:ignition{
    range = { "grave" },
    description = "If your opponent controls a monster and you control no monsters: You can banish this card from your Graveyard; Special Summon 1 \"Mecha Phantom Beast Token\" (Machine-Type/WIND/Level 3/ATK 0/DEF 0).",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Mecha Phantom Beast", atk = 0, def = 0, level = 3, attribute = "WIND" })
    end,
  }
end)
