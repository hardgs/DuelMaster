-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31562086, "Runick Tip", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects, but skip your next Battle Phase after activation; \u{25cf} Add 1 \"Runick\" card from your Deck to your hand, except \"Runick Tip\", then banish the top card of your opponent's Deck.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 \"Runick\" monster from your Extra Deck to the Extra Monster Zone" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "runick" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
