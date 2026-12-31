-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89770167, "Prominence, Molten Swordsman", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish 1 \"Laval\" monster from your Graveyard; this card gains 300 ATK until the End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "laval" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
end)
