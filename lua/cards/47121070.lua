-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47121070, "Crystal Pair", function(c)
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "battle_destroyed",
    mandatory = true,
    description = "When a \"Crystal Beast\" monster you control is destroyed by battle and sent to the Graveyard: Place 1 \"Crystal Beast\" monster from your Deck face-up in your Spell & Trap Card Zone as a Continuous Spell Card, then you take no Battle Damage for the rest of this turn.",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ names = { "crystal beast" }, race = "Beast", kind = "monster" }, g.event.card, g)) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
