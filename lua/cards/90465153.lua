-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90465153, "Mannadium Prime-Heart", function(c)
  c:ignition{
    range = { "grave", "banished" },
    description = "If this face-up Synchro Summoned card in its owner's control leaves the field because of an opponent's card: You can Special Summon 1 of your monsters with 1500 ATK/2100 DEF, or your \"Visas Starfrost\", that is banished or in your GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "banished" }, filter = { names = { "visas starfrost" }, kind = "monster", atk = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
