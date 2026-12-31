-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91284003, "Argostars - Swift Capane", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "While this card is face-up in the Spell & Trap Zone, Warrior monsters you control cannot be destroyed by battle.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Warrior", kind = "spelltrap", faceUp = true }, t, g) end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a Continuous Trap is in a Monster Zone: You can Special Summon this card as an Effect Monster (Warrior/LIGHT/Level 4/ATK 1800/DEF 1800) with the following effect (this card is also still a Trap), then if you have a banished \"Argostars\" monster, you gain 500 LP.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
end)
