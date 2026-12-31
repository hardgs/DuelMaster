-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4904633, "Shaddoll Core", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Special Summon this card as an Effect Monster (Spellcaster/DARK/Level 9/ATK 1450/DEF 1950). (This card is also still a Trap.) If Summoned this way, you can substitute this monster for 1 Fusion Material that lists an Attribute, on a \"Shaddoll\" Fusion Monster Card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "sent_to_grave",
    description = "If this card is sent to the GY by a card effect: You can target 1 \"Shaddoll\" Spell/Trap in your GY, except \"Shaddoll Core\"; add it to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "shaddoll", "shaddoll core" }, kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
