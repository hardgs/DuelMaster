-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12958919, "Phantom Skyblaster", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card is Normal or Flip Summoned: You can Special Summon any number of \"Skyblaster Tokens\" (Fiend/DARK/Level 4/ATK 500/DEF 500), up to the number of monsters you control.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "skyblaster tokens" }, race = "Fiend", attribute = "DARK", kind = "monster", level = 4, isToken = true }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Standby Phase: You can inflict 300 damage to your opponent for each \"Skyblaster\" monster you control.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
