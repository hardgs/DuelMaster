-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58769832, "Royal Archfiend", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute this card from your hand or face-up field; add 1 \"Archfiend\" card from your Deck to your hand, except \"Royal Archfiend\", also you cannot Special Summon from the Extra Deck for the rest of this turn, except \"Archfiend\" monsters, but you can Normal Summon 1 Fiend monster during your Ma",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "archfiend" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your Ritual Monster is destroyed by battle while this card is in your GY: You can Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
