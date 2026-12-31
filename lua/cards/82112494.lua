-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82112494, "Superheavy Samurai Prodigy Wakaushi", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have no Spells/Traps in your GY: You can place 1 \"Superheavy Samurai\" Pendulum Monster from your Deck, except \"Superheavy Samurai Prodigy Wakaushi\", in your other Pendulum Zone, then Special Summon this card.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have no Spells/Traps in your GY: You can discard 1 monster; Special Summon 1 \"Superheavy Samurai\" monster from your hand or Deck in Defense Position, also you cannot Special Summon monsters for the rest of this turn, except \"Superheavy Samurai\" monsters.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "superheavy samurai" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
