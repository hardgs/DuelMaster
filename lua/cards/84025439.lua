-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84025439, "Super Quantal Mech King Great Magnus", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the GY: You can Special Summon 3 \"Super Quantal Mech Beast\" Xyz Monsters with different names from your GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "super quantal mech beast" }, race = "Beast", kind = "monster", isXyz = true }, n = { min = 3, max = 3 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "This card gains these effects, based on the number of materials with different names attached to it.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "2+: Once per turn, during the Main Phase (Quick Effect): You can detach 1 materi", "4+: It is unaffected by card effects, except \"Super Quant\" cards.", "6+: Your opponent cannot add cards from the Deck to the hand by card effects." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
      end
    end,
  }
end)
