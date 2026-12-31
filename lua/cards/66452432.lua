-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66452432, "Borrelshroud Dragon", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the Main Phase (Quick Effect): You can target 1 \"Rokket\" monster you control; negate the effects of 1 face-up card your opponent controls, then destroy the targeted monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "rokket" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "opponent", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "Once while face-up on the field, at the start of the Battle Phase: You can Special Summon 1 Link-4 or lower \"Borrel\" Link Monster from your Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "borrel" }, kind = "monster", isLink = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
