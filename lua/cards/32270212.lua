-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32270212, "Ties That Bind", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control \"Shining Sarcophagus\" and a monster that mentions it: Special Summon up to 2 Level 4 or lower monsters with different names that mention \"Shining Sarcophagus\" from your hand and/or Deck, also, for the rest of this turn after this card resolves, you cannot Special Summon from the Extra",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "shining sarcophagus" }, kind = "monster", levelMax = 4 }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
