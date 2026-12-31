-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86396750, "Spiritual Beast Apelio", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish 1 \"Ritual Beast\" card from your Graveyard; for the rest of this turn, all \"Ritual Beast\" monsters you control will gain 500 ATK and DEF.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "ritual beast" }, race = "Beast", isRitual = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "ritual beast" }, race = "Beast", kind = "monster", isRitual = true }, n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
