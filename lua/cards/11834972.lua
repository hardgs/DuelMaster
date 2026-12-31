-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11834972, "Laval Blaster", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned, if you have a \"Laval\" monster in your Graveyard other than \"Laval Blaster\": You can choose a number from 1 to 5, then send that many cards from the top of your Deck to the Graveyard; this card gains 200 ATK for each \"Laval\" monster sent to the Graveyard to activate",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
    end,
  }
end)
