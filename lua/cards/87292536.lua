-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87292536, "XX-Saber Ragigura", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is Normal or Special Summoned, you can add 1 \"X-Saber\" monster from your Graveyard to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "x-saber" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
