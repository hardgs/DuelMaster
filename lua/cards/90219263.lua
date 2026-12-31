-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90219263, "Elegant Egotist", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If \"Harpie Lady\" is on the field: Special Summon 1 \"Harpie Lady\" or \"Harpie Lady Sisters\" from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "harpie lady", "harpie lady sisters" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
