-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11876803, "Lunalight Scarlet Tiger", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you activate a \"Lunalight\" monster's effect (except during the Damage Step): You can Special Summon this card from your hand, then if you activated this effect during the turn your opponent activated a card or effect, you can add 1 \"Polymerization\" from your Deck or GY to your hand.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "polymerization" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY by card effect: You can Special Summon 1 \"Lunalight\" monster from your face-up Extra Deck or GY, except a Level 5 monster, but it cannot activate its effects.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck", "grave" }, filter = { names = { "lunalight" }, kind = "monster", level = 5, faceUp = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
