-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20201255, "Gladiator Beast's Comeback", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Special Summon 1 \"Gladiator Beast\" monster from your hand or GY, with a different Type from the monsters you control. It cannot be destroyed by battle.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "gladiator beast" }, race = "Beast", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
