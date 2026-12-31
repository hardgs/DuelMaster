-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68811206, "Tyler the Great Warrior", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When this card destroys a monster as a result of battle and sends it to the Graveyard, inflict damage to your opponent's Life Points equal to the ATK of the destroyed monster.",
    condition = function(g) return kit.self_ok(g, "by") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
