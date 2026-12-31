-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58990362, "Zefraniu, Secret of the Yang Zing", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "pendulum_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Pendulum Summoned, or when this card is destroyed by battle or card effect while in your Monster Zone: You can add 1 \"Yang Zing\" or \"Zefra\" Spell/Trap from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "yang zing", "zefra" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
