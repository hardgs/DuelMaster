-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29216967, "Gimmick Puppet Scissor Arms", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can send 1 \"Gimmick Puppet\" monster from your Deck to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "gimmick puppet" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
