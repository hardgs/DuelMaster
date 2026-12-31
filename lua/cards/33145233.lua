-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33145233, "Djinn Demolisher of Rituals", function(c)
  c:ignition{
    range = { "grave" },
    description = "When you Ritual Summon a monster, you can banish this card from your Graveyard as 1 of the monsters required for the Ritual Summon.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If a player Ritual Summons using this card, that Ritual Summoned monster cannot be targeted by the card effects of the other player.",
    props = { "cannot_be_targeted" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
end)
