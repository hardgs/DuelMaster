-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79210531, "Tellarknight Lyran", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Constellar\" card.)\nIf a \"tellarknight\" or \"Constellar\" monster is Normal Summoned to your field, except \"Tellarknight Lyran\" (except during the Damage Step): You can Special Summon this card from your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Summoned: You can add 1 \"tellarknight\" Spell from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "tellarknight" }, kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
