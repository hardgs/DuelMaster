-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60823690, "Shinobaron Shade Peacock", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute this Ritual Summoned card; add 1 Spirit monster and 1 Ritual Spell from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spell", isRitual = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
