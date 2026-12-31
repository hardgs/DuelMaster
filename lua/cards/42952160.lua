-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42952160, "Split Mirror of the Underworld", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    description = "When you take damage from your opponent's card effect or their monster's attack: Apply the appropriate effect based on the type of damage.\n\u{25cf} Battle: Special Summon 1 monster from your GY, with ATK less than or equal to the damage, and if you do, end the Battle Phase after the Damage Step.\n\u{25cf} Effect: ",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
