-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64659851, "Law of the Cosmos", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Your opponent can Set 1 Trap directly from their hand or Deck. Then, if they did, Special Summon 1 \"Jinzo\" from your Deck. If they did not, add 1 \"Jinzo\", or 1 monster that specifically lists that card in its text, from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "jinzo" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "jinzo" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
