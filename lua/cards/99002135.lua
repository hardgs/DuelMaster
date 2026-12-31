-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99002135, "Urgent Synthesis", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Return 1 \"Iron Core of Koa'ki Meiru\" from your Graveyard to the Deck. Special Summon 1 Level 4 or lower \"Koa'ki Meiru\" monster from your hand or your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = { names = { "iron core of koa'ki meiru" } }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "koa'ki meiru" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
