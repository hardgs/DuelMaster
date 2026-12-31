-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86038337, "Faisan, Hunting Scout of the Deep Forest", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by your opponent's activated effects, during the Main Phase only.",
    props = { "indestructible_effect" },
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Battle Phase (Quick Effect): You can Tribute this Fusion Summoned card; Special Summon 2 EARTH Warrior monsters from your GY, except \"Faisan, Hunting Scout of the Deep Forest\", and if you do, your EARTH Warrior monsters cannot be destroyed by battle for the rest of this turn.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "faisan, hunting scout of the deep forest" }, race = "Warrior", attribute = "EARTH", kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
