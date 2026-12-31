-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40945356, "Twilight Ninja Nichirin, the Chunin", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard 1 \"Ninja\" monster, then activate 1 of these effects; \u{25cf} This turn, \"Ninja\" monsters and \"Ninjitsu Art\" cards you control cannot be destroyed by battle or card effects.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "ninja" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "1 \"Ninja\" monster you control gains 1000 ATK until the end of this turn." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "ninja" }, kind = "monster" }, n = { min = 1, max = 1 } }, atk = 1000, dur = "end_turn" })
      end
    end,
  }
end)
