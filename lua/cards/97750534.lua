-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97750534, "The Agent of Entropy - Uranus", function(c)
  c:ignition{
    range = { "hand" },
    description = "If \"The Sanctuary in the Sky\" is on the field, you can Special Summon this card (from your hand).",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send 1 \"The Agent\" monster from your Deck to the Graveyard, and if you do, this card's Level becomes the Level of the monster sent to the Graveyard by this effect.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "the agent" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
