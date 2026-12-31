-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75730490, "Ariane the Labrynth Servant", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 Normal Trap from your hand or that's Set on your field to the GY; Special Summon 1 Level 4 or lower Fiend monster from your Deck in Defense Position, except \"Ariane the Labrynth Servant\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Fiend", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If another monster(s) leaves the field by your Normal Trap effect (except during the Damage Step): You can draw 1 card, then you can apply this effect.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "From your hand, either Special Summon 1 Fiend monster, or Set 1 Spell/Trap." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Fiend", kind = "spelltrap" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
