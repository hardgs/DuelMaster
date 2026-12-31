-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95209656, "Drytron Meteonis Quadrantids", function(c)
  c:continuous{
    range = { "monster" },
    description = "Your opponent cannot target this card with Spell/Trap Cards or effects.",
    props = { "cannot_be_targeted" },
  }
  c:ignition{
    range = { "monster" },
    description = "If the total Levels of monsters used for this card's Ritual Summon were 2 or less: You can destroy all Spells and Traps your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If this Ritual Summoned card is destroyed: You can Special Summon \"Drytron\" monsters from your GY, except \"Drytron Meteonis Quadrantids\", whose combined ATK equals exactly 4000.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "drytron" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
