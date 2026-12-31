-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16943770, "Mecha Phantom Beast Aerosguin", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can banish 1 \"Mecha Phantom Beast\" monster from your Graveyard, except \"Mecha Phantom Beast Aerosguin\"; Special Summon 1 \"Mecha Phantom Beast Token\" (Machine-Type/WIND/Level 3/ATK 0/DEF 0).",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "mecha phantom beast" }, race = "Beast", kind = "monster" } }) == false then return false end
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
