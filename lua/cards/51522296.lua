-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51522296, "Dogmatika Alba Zoa", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can make your opponent choose and apply 1 of these effects ('you' in these effects means that opponent).",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "For every 2 cards in your Extra Deck, send 1 card from your hand or Extra Deck t", "Return all Fusion, Synchro, Xyz, and Link Monsters you control to the Extra Deck" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "extra", "deck", "hand" }, filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
