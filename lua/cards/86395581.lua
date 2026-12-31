-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86395581, "Wynn the Wind Channeler", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Charmer\" card.)\nYou can discard this card and 1 other WIND monster; add 1 WIND monster with 1500 or less DEF from your Deck to your hand, except \"Wynn the Wind Channeler\", also you cannot activate monster effects for the rest of this turn, except WIND monsters.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "WIND", kind = "monster", defMax = 1500 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a WIND monster you control is destroyed by battle while this card is in your hand: You can Special Summon this card.",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ attribute = "WIND", kind = "monster" }, g.event.card, g)) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
