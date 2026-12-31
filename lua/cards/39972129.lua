-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39972129, "Number 64: Ronin Raccoon Sandayu", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 Xyz Material from this card; Special Summon 1 \"Kagemusha Raccoon Token\" (Beast-Type/EARTH/Level 1/ATK ?/DEF 0).",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Kagemusha Raccoon", atk = 0, def = 0, level = 1, attribute = "EARTH" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Your choice, if tied.) While you control another Beast-Type monster, this card cannot be destroyed by battle or card effects.",
    props = { "indestructible_battle", "indestructible_effect" },
  }
end)
