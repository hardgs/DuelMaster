-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22888900, "Grisaille Prison", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you control a face-up monster that was Tribute, Ritual, or Fusion Summoned: Until the end of your opponent's next turn, neither player can Synchro or Xyz Summon, Synchro and Xyz Monsters cannot attack, also their effects are negated.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { kind = "monster" } }, g) > 0 end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
