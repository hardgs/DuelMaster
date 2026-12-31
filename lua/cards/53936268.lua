-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53936268, "Personal Spoofing", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can shuffle 1 \"Altergeist\" card from your hand or face-up from your field into the Main Deck; add 1 \"Altergeist\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "altergeist" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
