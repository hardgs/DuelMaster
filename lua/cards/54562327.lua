-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54562327, "Stake your Soul!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Reveal 1 monster in your hand; Special Summon 1 \"Vanquish Soul\" monster with the same Attribute, but a different name, from your Deck, but return it to the hand during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "vanquish soul" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
