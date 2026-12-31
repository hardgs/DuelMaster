-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27970830, "Gateway of the Six", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a \"Six Samurai\" monster(s) is Normal or Special Summoned, place 2 Bushido Counters on this card. You can remove Bushido Counters from your field to activate these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "2 Counters: Target 1 \"Six Samurai\" or \"Shien\" Effect Monster; that target gains ", "4 Counters: Add 1 \"Six Samurai\" monster from your Deck or GY to your hand.", "6 Counters: Target 1 \"Shien\" Effect Monster in your GY; Special Summon that targ" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "six samurai" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 3 then
        kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      end
    end,
  }
end)
