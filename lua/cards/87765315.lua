-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87765315, "Forge of the True Dracos", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If a \"Dracoslayer\" monster, that is not a Pendulum Monster, and a \"Dracoverlord\" monster are on the field: Shuffle as many cards on the field as possible into the Deck, then you can Special Summon 1 \"Dracoslayer\" or \"Dracoverlord\" monster from your Deck, ignoring its Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dracoslayer", "dracoverlord" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
