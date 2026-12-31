-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28240337, "Red-Eyes Zombie Necro Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When another Zombie monster is destroyed by battle: You can Special Summon 1 Zombie monster from either GY to your field.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { race = "Zombie", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
