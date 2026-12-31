-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6320631, "Koa'ki Meiru Boulder", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle and sent to the Graveyard, you can add 1 \"Iron Core of Koa'ki Meiru\" or 1 Level 4 or lower \"Koa'ki Meiru\" monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "iron core of koa'ki meiru", "koa'ki meiru" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
