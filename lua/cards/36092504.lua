-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36092504, "Bayonet Punisher", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Apply these effects, in sequence, depending on the type(s) of \"Borrel\" monsters you control and in your GY. If you control a monster with 3000 or more ATK, your opponent cannot activate cards or effects in response to this card's activation.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Fusion: Banish 1 monster your opponent controls.", "Synchro: Banish 3 random face-down cards from your opponent's Extra Deck, face-u", "Xyz: Banish 1 Spell/Trap your opponent controls.", "Link: Banish up to 3 cards from your opponent's GY." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = { "extra", "deck" }, filter = { faceUp = false }, n = { min = 3, max = 3 } }, faceDown = true })
      end
      if opt == 3 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      end
      if opt == 4 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = {}, n = { min = 1, max = 3 } } })
      end
    end,
  }
end)
