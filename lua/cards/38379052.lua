-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38379052, "Argostars - Slayer Eteo", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "While this card is face-up in the Spell & Trap Zone, Warrior monsters you control cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Warrior", kind = "spelltrap", faceUp = true }, t, g) end,
  }
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent activates a card or effect: You can Special Summon this card as an Effect Monster (Warrior/LIGHT/Level 4/ATK 800/DEF 800) with the following effect (this card is also still a Trap), then if you have a banished \"Argostars\" monster, you can return 1 card on the field to the hand.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
