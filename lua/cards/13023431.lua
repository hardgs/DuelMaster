-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13023431, "Chevreuil, Hunting Scout of the Deep Forest", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by your opponent's activated effects, during the Main Phase only.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When another EARTH Warrior monster you control destroys an opponent's monster by battle: You can Special Summon 1 EARTH Warrior monster from your GY or banishment.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "banished" }, filter = { race = "Warrior", attribute = "EARTH", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
