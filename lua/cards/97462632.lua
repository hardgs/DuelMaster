-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97462632, "Griffoh", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard this card, then activate 1 of these effects; \u{25cf} The next battle or effect damage you take this turn will become 0.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Set 1 Quick-Play Spell or Trap that mentions \"Light and Darkness Ritual\" from yo" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "light and darkness ritual" }, kind = "spell", isRitual = true, isQuickPlay = true }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
