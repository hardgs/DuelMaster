-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12822541, "D/D Lilith", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can activate 1 of these effects.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 \"D/D\" monster in your Graveyard; add it to your hand.", "Add 1 face-up \"D/D\" Pendulum Monster from your Extra Deck to your hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "cards", n = { min = 1, max = 99, all = true }, where = "grave", who = "me", filter = { names = { "d/d" }, kind = "monster" } } })
      end
      if opt == 2 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { names = { "d/d" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
