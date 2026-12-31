-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48016074, "Charmers of the Grand Circle", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "fusion_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Fusion Summoned: You can activate this effect; for each different original Attribute used for its Fusion Summon (max. 4), you can apply 1 effect from this list.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "This card gains 800 ATK.", "Add 1 \"Possessed\" Spell/Trap from your Deck to your hand.", "Return 1 card on the field to the hand.", "Special Summon 1 Spellcaster monster from your GY." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "possessed" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 3 then
        kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      end
      if opt == 4 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { race = "Spellcaster", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
